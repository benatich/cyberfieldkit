# Catalogue v1.1.1 — Community Edition

112 Snippets ; version communautaire dérivée de la v1.1.0.

| Snippet | Fichier | Tag | sudo | Interaction | Trafic de test | Description |
|---|---|---|---|---|---|---|
| DOCKER — Conteneurs | docker-01-containers.sh | DOCKER | Non | Non | Non | État des conteneurs, ports et noms |
| DOCKER — Ressources | docker-02-resources.sh | DOCKER | Non | Non | Non | CPU, RAM et I/O à un instant donné |
| DOCKER — Stockage Docker | docker-03-storage.sh | DOCKER | Non | Non | Non | Occupation disque, sans nettoyage |
| DOCKER — Réseaux Docker | docker-04-networks.sh | DOCKER | Non | Non | Non | Liste des réseaux Docker |
| DOCKER — Volumes Docker | docker-05-volumes.sh | DOCKER | Non | Non | Non | Liste des volumes persistants |
| DOCKER — Privilèges conteneurs | docker-06-privileges.sh | DOCKER | Non | Non | Non | Utilisateur, mode privilégié, réseau et rootfs (sans variables d’environnement) |
| DOCKER — Santé conteneurs | docker-07-health.sh | DOCKER | Non | Non | Non | État et healthcheck sans logs ni variables |
| DOCKER — Inventaire images | docker-08-images.sh | DOCKER | Non | Non | Non | Tags, tailles et identifiants images |
| DOCKER — Montages conteneurs | docker-09-mounts.sh | DOCKER | Non | Non | Non | Sources, destinations et droits des montages |
| DOCKER — Sécurité moteur | docker-10-security.sh | DOCKER | Non | Non | Non | Options AppArmor, seccomp et rootless du moteur |
| DOCKER — Capabilities et sécurité | docker-11-caps.sh | DOCKER | Non | Non | Non | CapAdd, CapDrop et SecurityOpt des conteneurs actifs |
| DOCKER — Redémarrages et OOM | docker-12-restarts.sh | DOCKER | Non | Non | Non | État des conteneurs et compteurs de restart |
| DOCKER — Projets Compose | docker-13-compose.sh | DOCKER | Non | Non | Non | Liste des projets Compose sans afficher les variables |
| DOCKER — Chaîne DOCKER-USER | docker-14-firewall.sh | DOCKER | Oui | Non | Non | Consultation de la chaîne si backend iptables |
| DOCKER — Limites CPU mémoire | docker-15-reslimits.sh | DOCKER | Non | Non | Non | Limites configurées des conteneurs en cours |
| DOCKER — Permissions socket Docker | docker-16-socket.sh | DOCKER | Non | Non | Non | Contrôle du socket standard sans connexion |
| HEADSCALE — Nœuds VPN | headscale-01-nodes.sh | HEADSCALE | Oui | Non | Non | Équipements, statut et expiration des clés |
| HEADSCALE — Utilisateurs VPN | headscale-02-users.sh | HEADSCALE | Oui | Non | Non | Liste des utilisateurs Headscale |
| HEADSCALE — Grants actifs | headscale-03-policy.sh | HEADSCALE | Oui | Non | Non | Politique de contrôle d’accès effective |
| HEADSCALE — Santé locale | headscale-04-health.sh | HEADSCALE | Non | Non | Non | Contrôle HTTP local du backend sur le port 8080 |
| HEADSCALE — Logs VPN | headscale-05-logs.sh | HEADSCALE | Oui | Non | Non | 50 lignes Headscale, masquage des jetons hskey connus |
| HEADSCALE — Version Headscale | headscale-06-version.sh | HEADSCALE | Non | Non | Non | Version installée |
| HEADSCALE — Permissions Headscale | headscale-07-perms.sh | HEADSCALE | Oui | Non | Non | Droits de la configuration et des données sans lecture des secrets |
| HEADSCALE — Service Headscale | headscale-08-unit.sh | HEADSCALE | Non | Non | Non | Propriétés systemd ciblées et consommation |
| HEADSCALE — Erreurs Headscale | headscale-09-errors.sh | HEADSCALE | Oui | Non | Non | 50 erreurs récentes avec masquage partiel des clés |
| INCIDENT — Contexte incident | incident-01-timeline.sh | LINUX | Non | Non | Non | Heure UTC, uptime et sessions actuelles |
| INCIDENT — Arbre processus | incident-02-process-tree.sh | LINUX | Non | Non | Non | Processus et parents sans arguments potentiellement secrets |
| INCIDENT — Exécutables supprimés | incident-03-deleted-exe.sh | LINUX | Oui | Non | Non | Liens proc vers exécutables supprimés; indicateur non conclusif |
| INCIDENT — Persistance systemd | incident-04-unit-files.sh | LINUX | Non | Non | Non | Services activés et fichiers locaux récents |
| INCIDENT — Persistance cron | incident-05-cron.sh | LINUX | Oui | Non | Non | Métadonnées des tâches cron sans lire leurs commandes |
| INCIDENT — Modifications comptes | incident-06-account-changes.sh | LINUX | Oui | Non | Non | Dates des bases de comptes et clés système, sans contenu |
| INCIDENT — Modules chargés | incident-07-kernel-modules.sh | LINUX | Non | Non | Non | Inventaire des modules noyau |
| INCIDENT — Événements audit | incident-08-audit-events.sh | LINUX | Oui | Non | Non | Échecs authentification et login depuis aujourd’hui si audités |
| INCIDENT — Empreinte fichier | incident-09-file-hash.sh | LINUX | Non | Oui | Non | SHA256 d'un fichier régulier local choisi, limité en taille |
| INCIDENT — Historique échecs login | incident-10-logins.sh | LINUX | Oui | Non | Non | Dernières entrées btmp si disponibles |
| NETWORK — Interfaces et routes | network-01-interfaces.sh | LINUX | Non | Non | Non | IPv4, IPv6 et routes principales |
| NETWORK — Connexions actives | network-02-connections.sh | LINUX | Oui | Non | Non | Sockets TCP/UDP, connexions et processus |
| NETWORK — DNS local | network-03-dns.sh | LINUX | Non | Non | Non | Configuration systemd-resolved ou resolv.conf |
| NETWORK — Compteurs réseau | network-04-counters.sh | LINUX | Non | Non | Non | Erreurs et compteurs des interfaces |
| NETWORK — Résumé sockets | network-05-sockets.sh | LINUX | Non | Non | Non | Compteurs TCP UDP et sockets |
| NETWORK — Voisinage ARP/NDP | network-06-neighbors.sh | LINUX | Non | Non | Non | Tables de voisins locales sans scan |
| NETWORK — Routage avancé | network-07-policy-routing.sh | LINUX | Non | Non | Non | Règles et tables de routage IPv4 IPv6 |
| NETWORK — Statistiques TCP | network-08-tcp.sh | LINUX | Non | Non | Non | Compteurs retransmissions et erreurs, sans remise à zéro |
| NETWORK — État liens et MTU | network-09-link.sh | LINUX | Non | Non | Non | Inventaire interfaces et MTU |
| NETWORK — Route vers une cible | network-10-route-target.sh | LINUX | Non | Oui | Non | Saisie d'une IPv4 ou IPv6; consultation locale sans trafic |
| NETWORK — Résolution DNS | network-11-dns-query.sh | LINUX | Non | Oui | Oui | Résolution d'un nom saisi; génère une requête DNS |
| NETWORK — Test connectivité | network-12-ping.sh | LINUX | Non | Oui | Oui | 4 paquets vers une cible autorisée saisie manuellement |
| PACKAGES — Historique APT | packages-01-apt-history.sh | LINUX | Non | Non | Non | Dernières opérations APT locales |
| PACKAGES — Historique dpkg | packages-02-dpkg-history.sh | LINUX | Non | Non | Non | Dernières installations et mises à jour dpkg |
| PACKAGES — Historique RPM | packages-03-rpm-history.sh | LINUX | Non | Non | Non | 30 derniers paquets installés selon la base RPM locale |
| PACKAGES — Version paquet | packages-04-version.sh | LINUX | Non | Oui | Non | Interroger la base locale dpkg ou RPM |
| SECURITY — Sessions | security-01-sessions.sh | LINUX | Non | Non | Non | Sessions et dernières connexions |
| SECURITY — Ports en écoute | security-02-ports.sh | LINUX | Oui | Non | Non | Sockets TCP/UDP et processus (sudo) |
| SECURITY — Logs SSH | security-03-ssh-logs.sh | LINUX | Oui | Non | Non | 50 derniers événements OpenSSH |
| SECURITY — Échecs SSH | security-04-ssh-failures.sh | LINUX | Oui | Non | Non | Tentatives échouées sur 24h, maximum 50 lignes |
| SECURITY — Firewall UFW | security-05-ufw.sh | LINUX | Oui | Non | Non | État du pare-feu Ubuntu |
| SECURITY — Fail2ban | security-06-fail2ban.sh | LINUX | Oui | Non | Non | État des jails si installé |
| SECURITY — Configuration SSH | security-07-sshd.sh | LINUX | Oui | Non | Non | Paramètres globaux effectifs (hors Match spécifiques) |
| SECURITY — AppArmor | security-08-apparmor.sh | LINUX | Oui | Non | Non | Résumé du confinement si installé |
| SECURITY — Auditd | security-09-auditd.sh | LINUX | Oui | Non | Non | État du service et compteurs audit si installé |
| SECURITY — Comptes privilégiés | security-10-sudo.sh | LINUX | Oui | Non | Non | Groupes locaux sudo, wheel et docker |
| SECURITY — Empreintes SSH utilisateur | security-11-authkeys.sh | LINUX | Non | Non | Non | Empreintes publiques autorisées du compte courant |
| SECURITY — Permissions SSH | security-12-ssh-perms.sh | LINUX | Non | Non | Non | Droits du dossier et fichiers SSH, sans lire les clés |
| SECURITY — Règles nftables | security-13-firewall.sh | LINUX | Oui | Non | Non | Liste locale des règles et chaînes netfilter |
| SECURITY — Filtrage IPv4 IPv6 | security-14-iptables.sh | LINUX | Oui | Non | Non | Politiques et chaînes INPUT/FORWARD sans modification |
| SECURITY — Règles Auditd | security-15-audit-rules.sh | LINUX | Oui | Non | Non | Règles d'audit chargées, si disponible |
| SECURITY — Protections noyau | security-16-kernel.sh | LINUX | Non | Non | Non | ASLR, pointeurs noyau, redirects et forwarding |
| SECURITY — SSH réussis | security-17-ssh-success.sh | LINUX | Oui | Non | Non | Derniers logins SSH acceptés sur 24h |
| SECURITY — Patching automatique | security-18-auto-updates.sh | LINUX | Non | Non | Non | État des services et timers APT |
| SECURITY — SELinux | security-19-selinux.sh | LINUX | Non | Non | Non | État SELinux sur distributions compatibles |
| SERVICES — VPN & web services | services-01-vps.sh | HEADSCALE | Non | Non | Non | État individuel de Headscale, Caddy, SSH et Fail2ban |
| SERVICES — Docker & VPN client | services-02-rb.sh | DOCKER | Non | Non | Non | État individuel de SSH, Docker et Tailscale |
| SERVICES — Logs service au choix | services-03-logs.sh | LINUX | Oui | Oui | Non | Saisie interactive, liste de services autorisés, 50 lignes |
| SERVICES — Timers systemd | services-04-timers.sh | LINUX | Non | Non | Non | Tâches planifiées systemd |
| SERVICES — Jobs systemd | services-05-jobs.sh | LINUX | Non | Non | Non | Opérations systemd en attente |
| SERVICES — État service au choix | services-06-unit.sh | LINUX | Non | Oui | Non | Propriétés ciblées sans afficher environnement ou secrets |
| SERVICES — Historique démarrages | services-07-boots.sh | LINUX | Non | Non | Non | Démarrages connus de journald |
| SERVICES — Syntaxe Caddyfile | services-08-caddy.sh | HEADSCALE | Oui | Non | Non | Adaptation Caddyfile sans provisionnement complet ni rechargement |
| SERVICES — Certificat HTTPS | services-09-tls.sh | LINUX | Non | Oui | Oui | Sujet, émetteur, dates; connexion à un nom autorisé |
| STORAGE — Occupation inodes | storage-01-inodes.sh | LINUX | Non | Non | Non | Saturation inode des systèmes de fichiers locaux |
| STORAGE — Latence stockage | storage-02-io.sh | LINUX | Non | Non | Non | iostat étendu, échantillons bornés |
| STORAGE — Montages locaux et NFS | storage-03-mounts.sh | LINUX | Non | Non | Non | Inventaire sans parcourir les données |
| STORAGE — Statistiques NFS client | storage-04-nfs.sh | LINUX | Non | Non | Non | Compteurs RPC et montages sans scan de fichiers |
| STORAGE — Volumes LVM | storage-05-lvm.sh | LINUX | Oui | Non | Non | Inventaire PV VG LV sans modification |
| STORAGE — RAID logiciel | storage-06-raid.sh | LINUX | Non | Non | Non | État des ensembles mdadm du noyau |
| STORAGE — Erreurs disque | storage-07-disk-errors.sh | LINUX | Oui | Non | Non | Dernières erreurs I/O détectées par le noyau |
| STORAGE — Taille journaux | storage-08-journal.sh | LINUX | Non | Non | Non | Espace occupé par journald sans nettoyage |
| STORAGE — Fichiers supprimés ouverts | storage-09-open-deleted.sh | LINUX | Oui | Non | Non | Détecter espace retenu par des descripteurs ouverts |
| SYSTEM — Health check | system-01-health.sh | LINUX | Non | Non | Non | Identité, charge, mémoire et espace disque |
| SYSTEM — Top CPU | system-02-cpu.sh | LINUX | Non | Non | Non | Processus classés par utilisation CPU |
| SYSTEM — Top RAM | system-03-memory.sh | LINUX | Non | Non | Non | Processus classés par mémoire |
| SYSTEM — Disques | system-04-storage.sh | LINUX | Non | Non | Non | Systèmes de fichiers et périphériques |
| SYSTEM — Services en échec | system-05-failed.sh | LINUX | Non | Non | Non | Services systemd en échec |
| SYSTEM — Correctifs disponibles | system-06-updates.sh | LINUX | Non | Non | Non | Mises à jour connues du cache APT (sans actualisation) |
| SYSTEM — Reboot marker (APT) | system-07-reboot.sh | LINUX | Non | Non | Non | Marqueur Debian/Ubuntu uniquement ; son absence ne garantit pas qu’un redémarrage est inutile |
| SYSTEM — Erreurs système 24h | system-08-errors.sh | LINUX | Non | Non | Non | 50 dernières erreurs accessibles au compte courant |
| SYSTEM — Inventaire OS | system-09-os.sh | LINUX | Non | Non | Non | Distribution, kernel et architecture |
| SYSTEM — Charge en temps réel | system-10-load.sh | LINUX | Non | Non | Non | Échantillonnage CPU et file d'attente |
| SYSTEM — Pression PSI | system-11-pressure.sh | LINUX | Non | Non | Non | CPU, mémoire et I/O (Linux PSI) |
| SYSTEM — OOM killer | system-12-oom.sh | LINUX | Oui | Non | Non | Événements OOM du noyau depuis 7 jours |
| SYSTEM — Swap et mémoire | system-13-swap.sh | LINUX | Non | Non | Non | État swap et compteurs mémoire |
| SYSTEM — CPU par cœur | system-14-cpu-sample.sh | LINUX | Non | Non | Non | Mesure mpstat sur 5 secondes si sysstat disponible |
| SYSTEM — Activité processus | system-15-pidstat.sh | LINUX | Non | Non | Non | Échantillons CPU mémoire I/O avec pidstat |
| SYSTEM — Erreurs noyau | system-16-kernel.sh | LINUX | Oui | Non | Non | 50 dernières alertes du noyau sur 24h |
| SYSTEM — Horloge et NTP | system-17-time.sh | LINUX | Non | Non | Non | État de synchronisation et fuseau |
| SYSTEM — Processus bloqués | system-18-process.sh | LINUX | Non | Non | Non | Processus en attente non interruptible |
| TAILSCALE — Client VPN | tailscale-01-status.sh | TAILSCALE | Non | Non | Non | État du client et IP VPN |
| TAILSCALE — Diagnostic NAT | tailscale-02-netcheck.sh | TAILSCALE | Non | Non | Oui | Diagnostic réseau et DERP ; génère du trafic sortant |
| TAILSCALE — Version Tailscale | tailscale-03-version.sh | TAILSCALE | Non | Non | Non | Version client |
| TAILSCALE — Interface VPN | tailscale-04-interface.sh | TAILSCALE | Non | Non | Non | Adresses et compteurs de tailscale0 |
| TAILSCALE — Logs client VPN | tailscale-05-logs.sh | TAILSCALE | Oui | Non | Non | Dernières erreurs client avec masquage partiel des clés |
| TAILSCALE — Diagnostic pair VPN | tailscale-06-ping.sh | TAILSCALE | Non | Oui | Oui | Test Tailscale vers une IP VPN autorisée |

Les commandes sudo ou interactives sont à exécuter dans une session terminal, pas en multi-hôtes. Les résultats peuvent contenir des informations sensibles.
