# Guide français — v1.2.0-rc.2

Candidat de consolidation, non qualifié pour la production. 117 diagnostics, 10 modules. Ne pas remplacer le Gist personnel ni publier une release stable.

Depuis le dossier extrait :

```bash
python3 scripts/build.py
sha256sum -c SHA256SUMS
python3 scripts/validate.py
python3 tests/test_regression.py
```

Pour le contrôle obligatoire ShellCheck : `python3 scripts/validate.py --require-shellcheck`.

Git ne versionne que les sources ; le ZIP de distribution inclut également les fichiers générés.

Les sources sont dans `src/`, les scripts autonomes dans `dist/linux/` et les commandes WebSSH dans `snippets/`. Les wrappers imposent Bash et rétablissent le PATH standard. Ne pas coller les sources non générées. Tester d'abord un seul Snippet WebSSH sur un système autorisé de test.

`DONE` signifie fin de commande sans erreur remontée, non conformité. `SKIP` et `UNKNOWN` ne signifient jamais qu'une protection est absente. La redaction partielle n'anonymise pas les sorties. Aucun log brut ne doit être publié. Les tests réseau restent soumis à autorisation. Ne pas modifier l'isolation d'un système offline.

Voir [les contrôles de validation](VALIDATION.md) et [les conditions de qualification](QUALIFICATION.md).
