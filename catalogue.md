# Catalogue — v1.2.0-rc.2

117 diagnostic entries. Root metadata is advisory. Outputs may contain sensitive data. Some legacy labels remain French. All snippets need remote Bash.

| Module | Snippet | File | Privileges | Summary |
|---|---|---|---|---|
| DOCKER | DOCKER — Conteneurs | `docker-01-containers.sh` | standard (tool permissions may apply) | État des conteneurs, ports et noms |
| DOCKER | DOCKER — Ressources | `docker-02-resources.sh` | standard (tool permissions may apply) | CPU, RAM et I/O à un instant donné |
| DOCKER | DOCKER — Stockage Docker | `docker-03-storage.sh` | standard (tool permissions may apply) | Occupation disque, sans nettoyage |
| DOCKER | DOCKER — Réseaux Docker | `docker-04-networks.sh` | standard (tool permissions may apply) | Liste des réseaux Docker |
| DOCKER | DOCKER — Volumes Docker | `docker-05-volumes.sh` | standard (tool permissions may apply) | Liste des volumes persistants |
| DOCKER | DOCKER — Privilèges conteneurs | `docker-06-privileges.sh` | standard (tool permissions may apply) | Utilisateur, mode privilégié, réseau et rootfs (sans variables d’environnement) |
| DOCKER | DOCKER — Santé conteneurs | `docker-07-health.sh` | standard (tool permissions may apply) | Structured container state, health, privileged mode, OOM and restart counts; no environment variables |
| DOCKER | DOCKER — Inventaire images | `docker-08-images.sh` | standard (tool permissions may apply) | Tags, tailles et identifiants images |
| DOCKER | DOCKER — Montages conteneurs | `docker-09-mounts.sh` | standard (tool permissions may apply) | Sources, destinations et droits des montages |
| DOCKER | DOCKER — Sécurité moteur | `docker-10-security.sh` | standard (tool permissions may apply) | Options AppArmor, seccomp et rootless du moteur |
| DOCKER | DOCKER — Capabilities et sécurité | `docker-11-caps.sh` | standard (tool permissions may apply) | CapAdd, CapDrop et SecurityOpt des conteneurs actifs |
| DOCKER | DOCKER — Redémarrages et OOM | `docker-12-restarts.sh` | standard (tool permissions may apply) | État des conteneurs et compteurs de restart |
| DOCKER | DOCKER — Projets Compose | `docker-13-compose.sh` | standard (tool permissions may apply) | Liste des projets Compose sans afficher les variables |
| DOCKER | DOCKER — Chaîne DOCKER-USER | `docker-14-firewall.sh` | root/sudo | Consultation de la chaîne si backend iptables |
| DOCKER | DOCKER — Limites CPU mémoire | `docker-15-reslimits.sh` | standard (tool permissions may apply) | Limites configurées des conteneurs en cours |
| DOCKER | DOCKER — Permissions socket Docker | `docker-16-socket.sh` | standard (tool permissions may apply) | Contrôle du socket standard sans connexion |
| HEADSCALE | HEADSCALE — Nœuds VPN | `headscale-01-nodes.sh` | root/sudo | Équipements, statut et expiration des clés |
| HEADSCALE | HEADSCALE — Utilisateurs VPN | `headscale-02-users.sh` | root/sudo | Liste des utilisateurs Headscale |
| HEADSCALE | HEADSCALE — Policy CLI | `headscale-03-policy.sh` | root/sudo | Policy retrieval subject to version and storage mode |
| HEADSCALE | HEADSCALE — Health endpoint | `headscale-04-health.sh` | standard (tool permissions may apply) | Operator-selected base URL; sends HTTP(S) request |
| HEADSCALE | HEADSCALE — Logs VPN | `headscale-05-logs.sh` | root/sudo | 50 lignes Headscale, masquage des jetons hskey connus; partial token masking only |
| HEADSCALE | HEADSCALE — Version Headscale | `headscale-06-version.sh` | standard (tool permissions may apply) | Version installée |
| HEADSCALE | HEADSCALE — Permissions Headscale | `headscale-07-perms.sh` | root/sudo | Droits de la configuration et des données sans lecture des secrets |
| HEADSCALE | HEADSCALE — Service Headscale | `headscale-08-unit.sh` | standard (tool permissions may apply) | Propriétés systemd ciblées et consommation |
| HEADSCALE | HEADSCALE — Erreurs Headscale | `headscale-09-errors.sh` | root/sudo | 50 erreurs récentes avec masquage partiel des clés; partial token masking only |
| INCIDENT | INCIDENT — Contexte incident | `incident-01-timeline.sh` | standard (tool permissions may apply) | Heure UTC, uptime et sessions actuelles |
| INCIDENT | INCIDENT — Process tree | `incident-02-process-tree.sh` | standard (tool permissions may apply) | Visible process tree; no arbitrary line cutoff |
| INCIDENT | INCIDENT — Exécutables supprimés | `incident-03-deleted-exe.sh` | root/sudo | Liens proc vers exécutables supprimés; indicateur non conclusif |
| INCIDENT | INCIDENT — Persistance systemd | `incident-04-unit-files.sh` | standard (tool permissions may apply) | Services activés et fichiers locaux récents |
| INCIDENT | INCIDENT — Cron inventory | `incident-05-cron.sh` | root/sudo | Conventional cron directories and metadata; not contents |
| INCIDENT | INCIDENT — Modifications comptes | `incident-06-account-changes.sh` | root/sudo | Dates des bases de comptes et clés système, sans contenu |
| INCIDENT | INCIDENT — Modules chargés | `incident-07-kernel-modules.sh` | standard (tool permissions may apply) | Inventaire des modules noyau |
| INCIDENT | INCIDENT — Événements audit | `incident-08-audit-events.sh` | root/sudo | Échecs authentification et login depuis aujourd’hui si audités |
| INCIDENT | INCIDENT — Empreinte fichier | `incident-09-file-hash.sh` | standard (tool permissions may apply) | SHA256 d'un fichier régulier local choisi, limité en taille |
| INCIDENT | INCIDENT — Historique échecs login | `incident-10-logins.sh` | root/sudo | Dernières entrées btmp si disponibles |
| INCIDENT | INCIDENT — Scheduled jobs and rc.local | `incident-11-at-rc-local.sh` | root/sudo | at queue metadata, conventional rc.local metadata; no job contents |
| INCIDENT | INCIDENT — Shell startup inventory | `incident-12-shell-startup.sh` | standard (tool permissions may apply) | System startup files and profile.d metadata; excludes user homes |
| INCIDENT | INCIDENT — Dynamic loader inventory | `incident-13-loader.sh` | standard (tool permissions may apply) | Metadata for ld.so.preload and conventional loader configuration |
| INCIDENT | INCIDENT — SSH keys for selected local account | `incident-14-authorized-keys.sh` | root/sudo | Explicit account; metadata and fingerprints in its conventional home path; no recursive walk |
| INCIDENT | INCIDENT — SUID/SGID inventory (limited scope) | `incident-15-suid.sh` | standard (tool permissions may apply) | Explicit system directories /usr/bin and /usr/sbin only; no baseline comparison |
| NETWORK | NETWORK — Interfaces et routes | `network-01-interfaces.sh` | standard (tool permissions may apply) | IPv4, IPv6 et routes principales |
| NETWORK | NETWORK — Connexions actives | `network-02-connections.sh` | root/sudo | Sockets TCP/UDP, connexions et processus |
| NETWORK | NETWORK — DNS local | `network-03-dns.sh` | standard (tool permissions may apply) | Configuration systemd-resolved ou resolv.conf |
| NETWORK | NETWORK — Compteurs réseau | `network-04-counters.sh` | standard (tool permissions may apply) | Erreurs et compteurs des interfaces |
| NETWORK | NETWORK — Résumé sockets | `network-05-sockets.sh` | standard (tool permissions may apply) | Compteurs TCP UDP et sockets |
| NETWORK | NETWORK — Voisinage ARP/NDP | `network-06-neighbors.sh` | standard (tool permissions may apply) | Tables de voisins locales sans scan |
| NETWORK | NETWORK — Routage avancé | `network-07-policy-routing.sh` | standard (tool permissions may apply) | Règles et tables de routage IPv4 IPv6 |
| NETWORK | NETWORK — Statistiques TCP | `network-08-tcp.sh` | standard (tool permissions may apply) | Compteurs retransmissions et erreurs, sans remise à zéro |
| NETWORK | NETWORK — État liens et MTU | `network-09-link.sh` | standard (tool permissions may apply) | Inventaire interfaces et MTU |
| NETWORK | NETWORK — Route vers une cible | `network-10-route-target.sh` | standard (tool permissions may apply) | Saisie d'une IPv4 ou IPv6; consultation locale sans trafic |
| NETWORK | NETWORK — Résolution DNS | `network-11-dns-query.sh` | standard (tool permissions may apply) | Résolution d'un nom saisi; génère une requête DNS |
| NETWORK | NETWORK — Test connectivité | `network-12-ping.sh` | standard (tool permissions may apply) | 4 paquets vers une cible autorisée saisie manuellement |
| PACKAGES | PACKAGES — Historique APT | `packages-01-apt-history.sh` | standard (tool permissions may apply) | Dernières opérations APT locales; partial token masking only |
| PACKAGES | PACKAGES — Historique dpkg | `packages-02-dpkg-history.sh` | standard (tool permissions may apply) | Dernières installations et mises à jour dpkg; partial token masking only |
| PACKAGES | PACKAGES — Historique RPM | `packages-03-rpm-history.sh` | standard (tool permissions may apply) | 30 derniers paquets installés selon la base RPM locale |
| PACKAGES | PACKAGES — Version paquet | `packages-04-version.sh` | standard (tool permissions may apply) | Interroger la base locale dpkg ou RPM |
| SECURITY | SECURITY — Sessions | `security-01-sessions.sh` | standard (tool permissions may apply) | Sessions et dernières connexions |
| SECURITY | SECURITY — Ports en écoute | `security-02-ports.sh` | root/sudo | Sockets TCP/UDP et processus (sudo) |
| SECURITY | SECURITY — Logs SSH | `security-03-ssh-logs.sh` | root/sudo | 50 derniers événements OpenSSH; partial token masking only |
| SECURITY | SECURITY — Échecs SSH | `security-04-ssh-failures.sh` | root/sudo | Tentatives échouées sur 24h, maximum 50 lignes; partial token masking only |
| SECURITY | SECURITY — Firewall UFW | `security-05-ufw.sh` | root/sudo | État du pare-feu Ubuntu |
| SECURITY | SECURITY — Fail2ban | `security-06-fail2ban.sh` | root/sudo | État des jails si installé |
| SECURITY | SECURITY — Configuration SSH | `security-07-sshd.sh` | root/sudo | Paramètres globaux effectifs (hors Match spécifiques) |
| SECURITY | SECURITY — AppArmor | `security-08-apparmor.sh` | root/sudo | Résumé du confinement si installé |
| SECURITY | SECURITY — Auditd | `security-09-auditd.sh` | root/sudo | État du service et compteurs audit si installé |
| SECURITY | SECURITY — Comptes privilégiés | `security-10-sudo.sh` | root/sudo | Groupes locaux sudo, wheel et docker |
| SECURITY | SECURITY — Empreintes SSH utilisateur | `security-11-authkeys.sh` | standard (tool permissions may apply) | Empreintes publiques autorisées du compte courant |
| SECURITY | SECURITY — Permissions SSH | `security-12-ssh-perms.sh` | standard (tool permissions may apply) | Droits du dossier et fichiers SSH, sans lire les clés |
| SECURITY | SECURITY — Règles nftables | `security-13-firewall.sh` | root/sudo | Liste locale des règles et chaînes netfilter |
| SECURITY | SECURITY — Filtrage IPv4 IPv6 | `security-14-iptables.sh` | root/sudo | Politiques et chaînes INPUT/FORWARD sans modification |
| SECURITY | SECURITY — Règles Auditd | `security-15-audit-rules.sh` | root/sudo | Règles d'audit chargées, si disponible |
| SECURITY | SECURITY — Protections noyau | `security-16-kernel.sh` | standard (tool permissions may apply) | ASLR, pointeurs noyau, redirects et forwarding ; clés absentes/inaccessibles = UNKNOWN |
| SECURITY | SECURITY — SSH réussis | `security-17-ssh-success.sh` | root/sudo | Derniers logins SSH acceptés sur 24h; partial token masking only |
| SECURITY | SECURITY — Patching automatique | `security-18-auto-updates.sh` | standard (tool permissions may apply) | État des services et timers APT |
| SECURITY | SECURITY — SELinux state | `security-19-selinux.sh` | standard (tool permissions may apply) | Unavailable tools are not proof that SELinux is disabled |
| SERVICES | SERVICES — Unit state | `services-01-unit-state.sh` | standard (tool permissions may apply) | Selected unit; explicit load, active and result states |
| SERVICES | SERVICES — Running services | `services-02-running.sh` | standard (tool permissions may apply) | Running systemd services; no host-specific profile |
| SERVICES | SERVICES — Selected service logs | `services-03-logs.sh` | root/sudo | Last 50 lines; partial token masking, sensitive output |
| SERVICES | SERVICES — Timers systemd | `services-04-timers.sh` | standard (tool permissions may apply) | Tâches planifiées systemd |
| SERVICES | SERVICES — Jobs systemd | `services-05-jobs.sh` | standard (tool permissions may apply) | Opérations systemd en attente |
| SERVICES | SERVICES — État service au choix | `services-06-unit.sh` | standard (tool permissions may apply) | Propriétés ciblées sans afficher environnement ou secrets |
| SERVICES | SERVICES — Historique démarrages | `services-07-boots.sh` | standard (tool permissions may apply) | Démarrages connus de journald |
| SERVICES | SERVICES — Caddyfile syntax | `services-08-caddy.sh` | root/sudo | Adaptation Caddyfile sans provisionnement complet ni rechargement |
| SERVICES | SERVICES — Certificat HTTPS | `services-09-tls.sh` | standard (tool permissions may apply) | Sujet, émetteur, dates; connexion à un nom autorisé |
| STORAGE | STORAGE — Occupation inodes | `storage-01-inodes.sh` | standard (tool permissions may apply) | Saturation inode des systèmes de fichiers locaux |
| STORAGE | STORAGE — Latence stockage | `storage-02-io.sh` | standard (tool permissions may apply) | iostat étendu, échantillons bornés |
| STORAGE | STORAGE — Montages locaux et NFS | `storage-03-mounts.sh` | standard (tool permissions may apply) | Inventaire sans parcourir les données |
| STORAGE | STORAGE — Statistiques NFS client | `storage-04-nfs.sh` | standard (tool permissions may apply) | Compteurs RPC et montages sans scan de fichiers |
| STORAGE | STORAGE — Volumes LVM | `storage-05-lvm.sh` | root/sudo | Inventaire PV VG LV sans modification |
| STORAGE | STORAGE — RAID logiciel | `storage-06-raid.sh` | standard (tool permissions may apply) | État des ensembles mdadm du noyau |
| STORAGE | STORAGE — Erreurs disque | `storage-07-disk-errors.sh` | root/sudo | Dernières erreurs I/O détectées par le noyau; partial token masking only |
| STORAGE | STORAGE — Taille journaux | `storage-08-journal.sh` | standard (tool permissions may apply) | Espace occupé par journald sans nettoyage |
| STORAGE | STORAGE — Fichiers supprimés ouverts | `storage-09-open-deleted.sh` | root/sudo | Détecter espace retenu par des descripteurs ouverts |
| SYSTEM | SYSTEM — Health check | `system-01-health.sh` | standard (tool permissions may apply) | Identité, charge, mémoire et espace disque |
| SYSTEM | SYSTEM — Top CPU | `system-02-cpu.sh` | standard (tool permissions may apply) | Processus classés par utilisation CPU |
| SYSTEM | SYSTEM — Top RAM | `system-03-memory.sh` | standard (tool permissions may apply) | Processus classés par mémoire |
| SYSTEM | SYSTEM — Disques | `system-04-storage.sh` | standard (tool permissions may apply) | Systèmes de fichiers et périphériques |
| SYSTEM | SYSTEM — Services en échec | `system-05-failed.sh` | standard (tool permissions may apply) | Services systemd en échec |
| SYSTEM | SYSTEM — Correctifs disponibles | `system-06-updates.sh` | standard (tool permissions may apply) | Mises à jour connues du cache APT (sans actualisation) |
| SYSTEM | SYSTEM — Reboot marker (APT) | `system-07-reboot.sh` | standard (tool permissions may apply) | Marqueur Debian/Ubuntu, ne garantit pas l’absence de redémarrage nécessaire |
| SYSTEM | SYSTEM — Erreurs système 24h | `system-08-errors.sh` | standard (tool permissions may apply) | 50 dernières erreurs accessibles au compte courant; partial token masking only |
| SYSTEM | SYSTEM — Inventaire OS | `system-09-os.sh` | standard (tool permissions may apply) | Distribution, kernel et architecture |
| SYSTEM | SYSTEM — Charge en temps réel | `system-10-load.sh` | standard (tool permissions may apply) | Échantillonnage CPU et file d'attente |
| SYSTEM | SYSTEM — Pression PSI | `system-11-pressure.sh` | standard (tool permissions may apply) | CPU, mémoire et I/O (Linux PSI) |
| SYSTEM | SYSTEM — OOM killer | `system-12-oom.sh` | root/sudo | Événements OOM du noyau depuis 7 jours; partial token masking only |
| SYSTEM | SYSTEM — Swap et mémoire | `system-13-swap.sh` | standard (tool permissions may apply) | État swap et compteurs mémoire |
| SYSTEM | SYSTEM — CPU par cœur | `system-14-cpu-sample.sh` | standard (tool permissions may apply) | Mesure mpstat sur 5 secondes si sysstat disponible |
| SYSTEM | SYSTEM — Activité processus | `system-15-pidstat.sh` | standard (tool permissions may apply) | Échantillons CPU mémoire I/O avec pidstat |
| SYSTEM | SYSTEM — Erreurs noyau | `system-16-kernel.sh` | root/sudo | 50 dernières alertes du noyau sur 24h; partial token masking only |
| SYSTEM | SYSTEM — Horloge et NTP | `system-17-time.sh` | standard (tool permissions may apply) | État de synchronisation et fuseau |
| SYSTEM | SYSTEM — Processus bloqués | `system-18-process.sh` | standard (tool permissions may apply) | Processus en attente non interruptible |
| TAILSCALE | TAILSCALE — Client VPN | `tailscale-01-status.sh` | standard (tool permissions may apply) | État du client et IP VPN |
| TAILSCALE | TAILSCALE — Diagnostic NAT | `tailscale-02-netcheck.sh` | standard (tool permissions may apply) | Diagnostic réseau et DERP ; génère du trafic sortant |
| TAILSCALE | TAILSCALE — Version Tailscale | `tailscale-03-version.sh` | standard (tool permissions may apply) | Version client |
| TAILSCALE | TAILSCALE — Interface VPN | `tailscale-04-interface.sh` | standard (tool permissions may apply) | Adresses et compteurs de tailscale0 |
| TAILSCALE | TAILSCALE — Logs client VPN | `tailscale-05-logs.sh` | root/sudo | Dernières erreurs client avec masquage partiel des clés; partial token masking only |
| TAILSCALE | TAILSCALE — Diagnostic pair VPN | `tailscale-06-ping.sh` | standard (tool permissions may apply) | Test Tailscale vers une IP VPN autorisée |
