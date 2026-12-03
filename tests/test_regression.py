#!/usr/bin/env python3
"""Safe fixtures and local smoke tests; does not execute privileged/network probes."""
from pathlib import Path
import os, shutil, subprocess, unittest, tempfile, shlex
R = Path(__file__).resolve().parents[1]
LIB = (R/'lib/common.sh').read_text()
ENV = {**os.environ,'PATH':'/usr/bin:/bin'}
class Regression(unittest.TestCase):
    def run_body(self, body, data=''):
        return subprocess.run(['/bin/bash','-c',LIB+'\n'+body],input=data,text=True,capture_output=True,env=ENV,timeout=12)
    def test_sbin_path(self):
        p=self.run_body('cfk_need sysctl swapon; command -v sysctl; command -v swapon')
        self.assertEqual(p.returncode,0,p.stderr)
        self.assertIn('sbin/sysctl',p.stdout)
        self.assertIn('sbin/swapon',p.stdout)
    def test_missing_dependency(self):
        p=self.run_body('cfk_need cfk_test_missing_executable_94b6')
        self.assertEqual(p.returncode,69)
        self.assertIn('[SKIP]',p.stderr)
    def test_nonzero_pipeline(self):
        p=self.run_body('false | cfk_redact')
        self.assertEqual(p.returncode,1)
    def test_no_match(self):
        p=self.run_body("printf 'foo\\n' | cfk_grep bar")
        self.assertEqual(p.returncode,0)
        self.assertIn('No matching lines',p.stderr)
    def test_timeout(self):
        p=self.run_body('timeout 0.1s sleep 1')
        self.assertEqual(p.returncode,124)
        self.assertIn('[TIMEOUT]',p.stderr)
    def test_redaction(self):
        secrets=['hskey-SYNTHETIC_123','tskey-auth-SYNTHETIC_456','ghp_SYNTHETIC_789','github_pat_SYNTHETIC_999','abcDEF123','eyJfake.abc.def','test:fakepass','SYNTHETIC_PRIVATE_KEY']
        data='\n'.join(secrets[:4])+ '\nAuthorization: Bearer '+secrets[4]+'\n'+secrets[5]+'\nhttps://'+secrets[6]+'@example.invalid\n-----BEGIN OPENSSH PRIVATE KEY-----\n'+secrets[7]+'\n-----END OPENSSH PRIVATE KEY-----\n'
        p=self.run_body('cfk_redact',data)
        self.assertEqual(p.returncode,0,p.stderr)
        for secret in secrets: self.assertNotIn(secret,p.stdout)
    def test_invalid_inputs(self):
        names=['network-10-route-target.sh','network-11-dns-query.sh','network-12-ping.sh','packages-04-version.sh','services-01-unit-state.sh','services-03-logs.sh','services-06-unit.sh','services-09-tls.sh','headscale-04-health.sh','incident-09-file-hash.sh','incident-14-authorized-keys.sh','tailscale-06-ping.sh']
        for name in names:
            # Missing optional dependency may block before validation; classify as SKIP, never success.
            for shell in ('bash','dash','zsh'):
                if not shutil.which(shell): continue
                with self.subTest(name=name,shell=shell):
                    p=subprocess.run([shell,str(R/'snippets'/name)],input='!invalid!\n',text=True,capture_output=True,env=ENV,timeout=12)
                    self.assertIn(p.returncode,(64,69),p.stderr)
    def test_wrapper_smoke(self):
        names=['system-13-swap.sh','security-16-kernel.sh','system-09-os.sh','incident-02-process-tree.sh']
        for name in names:
            for shell in ('bash','dash','zsh'):
                if not shutil.which(shell): continue
                with self.subTest(name=name,shell=shell):
                    p=subprocess.run([shell,str(R/'snippets'/name)],text=True,capture_output=True,env=ENV,timeout=12)
                    self.assertEqual(p.returncode,0,p.stderr)
    def kernel_fixture(self, keys, failing=None):
        body='\n'.join((R/'src/security/security-16-kernel.sh').read_text().splitlines()[2:])
        with tempfile.TemporaryDirectory() as tmp:
            for key in keys:
                path=Path(tmp)/key.replace('.', '/')
                path.parent.mkdir(parents=True,exist_ok=True)
                path.touch()
            fixture='sysctl() { '
            if failing:
                fixture+=f'if [[ "$1" == {shlex.quote(failing)} ]]; then echo "simulated read failure" >&2; return 1; fi; '
            fixture+='printf "%s = 0\\n" "$1"; }'
            body=body.replace('kernel_inventory /proc/sys', 'kernel_inventory '+shlex.quote(tmp))
            return self.run_body(fixture+'\n'+body)
    def test_kernel_without_ipv6(self):
        keys=['kernel.randomize_va_space','kernel.kptr_restrict','kernel.dmesg_restrict','net.ipv4.ip_forward','net.ipv4.conf.all.accept_redirects','net.ipv4.conf.all.send_redirects']
        p=self.kernel_fixture(keys)
        self.assertEqual(p.returncode,0,p.stderr)
        self.assertIn('[UNKNOWN] net.ipv6.conf.all.forwarding',p.stdout)
        for key in keys: self.assertIn(key+' = 0',p.stdout)
        self.assertNotIn('[ERROR]',p.stderr)
    def test_kernel_read_failure(self):
        p=self.kernel_fixture(['kernel.kptr_restrict','net.ipv4.conf.all.send_redirects'], 'kernel.kptr_restrict')
        self.assertEqual(p.returncode,1,p.stderr)
        self.assertIn('[UNKNOWN] kernel.kptr_restrict: sysctl read failed',p.stderr)
        self.assertIn('net.ipv4.conf.all.send_redirects = 0',p.stdout)
    def test_kernel_no_readable_keys(self):
        p=self.kernel_fixture([])
        self.assertEqual(p.returncode,69,p.stderr)
        self.assertIn('[UNKNOWN]',p.stdout)
        self.assertIn('[SKIP]',p.stderr)
    def test_docker_health_fixture(self):
        body='\n'.join((R/'src/docker/docker-07-health.sh').read_text().splitlines()[2:])
        fixture = r'''docker() {
    case "$1" in
        ps) printf 'c1\nc2\n' ;;
        inspect) case "${@: -1}" in
            c1) printf '/web running healthy false false 0\n' ;;
            c2) printf '/worker restarting unhealthy true true 4\n' ;;
            *) return 1 ;;
        esac ;;
        *) return 1 ;;
    esac
}'''
        p=self.run_body(fixture+'\n'+body)
        self.assertEqual(p.returncode,0,p.stderr)
        self.assertIn('Containers=2 Running=1 Unhealthy=1 Privileged=1 OOM=1 Restarting=1',p.stdout)
        self.assertIn('[WARN]',p.stdout)
    def test_docker_listing_failure(self):
        body='\n'.join((R/'src/docker/docker-07-health.sh').read_text().splitlines()[2:])
        p=self.run_body('docker() { return 1; }\n'+body)
        self.assertEqual(p.returncode,1,p.stderr)
        self.assertNotIn('No containers found',p.stdout)
    def test_cancel(self):
        p=self.run_body('cfk_read "input: " target')
        self.assertEqual(p.returncode,64)
if __name__=='__main__': unittest.main(verbosity=2)
