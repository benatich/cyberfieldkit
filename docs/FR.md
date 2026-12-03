# CyberFieldKit — Guide rapide en français

112 commandes de diagnostic Linux, réparties en 10 catégories. Aucun agent à installer ni changement volontaire de configuration système. L'édition communautaire est indépendante du catalogue personnel.

## Import WebSSH

WebSSH 32.7+ : Snippets → … → Import from Gist… → copier [le Gist communautaire](https://gist.github.com/benatich/e8b58c8356ef37809b417f308d5909b1) → Search → sélectionner uniquement les fichiers `.sh` → Import. Le fichier LICENSE n'est pas une commande. `webssh.json` fournit les noms et icônes. La version gratuite est limitée à trois Snippets. Depuis 33.4, utiliser la sélection multiple pour créer les groupes ; les tags ne sont pas importés.

## Linux

Consulter [le catalogue](../catalogue.md) pour les prérequis, droits sudo, interactions et trafic de test. Depuis la racine du dépôt :

```bash
sha256sum -c SHA256SUMS
python3 scripts/validate.py
cat snippets/system-01-health.sh
bash snippets/system-01-health.sh
```

Ne pas lancer les tests réseau sur un réseau isolé. Ne jamais publier les résultats bruts contenant des comptes, IP, clés ou logs. Les commandes de triage ne remplacent pas une acquisition forensique. Ne pas élargir les privilèges pour exécuter un snippet. Les sorties vides ne prouvent pas l'absence d'incident. Certaines commandes demandent des outils optionnels ; aucune installation automatique. Les délais de timeout ne garantissent pas la fin d'un processus bloqué en I/O noyau.
