# Guide d’utilisation

> **Outil pédagogique uniquement.** Il ne remplace pas un médecin. Ne saisissez aucune donnée d’un patient réel. En cas de signe grave, consultez en urgence, quel que soit le résultat affiché.

## 1. Installation

1. Installer SWI-Prolog (https://www.swi-prolog.org/download/stable).
2. Récupérer le projet intégré du groupe 9.
3. Ouvrir un terminal à la racine du projet (le dossier qui contient `main.pl`).

## 2. Utilisation

Mode interactif :

```
swipl main.pl
?- demarrer.
```

Saisir les symptômes séparés par des virgules, par exemple `fièvre, frissons, maux de tête, sueurs`. Les accents et les espaces sont convertis automatiquement dans ce mode.

En une seule commande :

```
swipl -q -g cli -t halt main.pl -- fievre frissons cephalees sueurs
```

Depuis Prolog (ici, écrire les faits sans accents) :

```prolog
?- analyser([fievre, frissons, cephalees, sueurs], R), afficher(R).
```

Il n’y a pas encore d’interface web.

## 3. Lire le résultat

| Rubrique | Signification |
|---|---|
| Hypothèses | Maladies compatibles, classées par score. Le score n’est pas une probabilité. |
| Incertitude | « ambigu » : les deux premières hypothèses ont un écart de 0,10 au plus. |
| Gravité | « critique » : une règle d’urgence est déclenchée. « indetermine » ne veut **pas** dire sans danger. |
| Explications | Règles déclenchées, faits utilisés et sources. |
| Examens | Pistes à soumettre à un professionnel, pas des prescriptions. |
| Faits non reconnus | Mots absents des règles actives : vérifier l’orthographe. |

« Aucune hypothèse » signifie qu’aucune règle n’est entièrement satisfaite, pas que la personne va bien.

## 4. Symptômes reconnus

`cephalees`, `cephalees_intenses`, `confusion`, `constipation`, `convulsions`, `crachats_sanglants`, `debut_brutal`, `diarrhee`, `difficulte_respiratoire`, `douleur_thoracique`, `douleurs_abdominales`, `douleurs_abdominales_intenses`, `douleurs_articulaires`, `douleurs_dorsales`, `douleurs_musculaires`, `douleurs_retro_orbitaires`, `ecoulement_nasal`, `eruption_cutanee`, `essoufflement`, `eternuements`, `expectoration`, `faiblesse_intense`, `fatigue`, `fatigue_intense`, `fievre`, `fievre_elevee`, `fievre_prolongee`, `frissons`, `jaunisse`, `leucopenie`, `mal_de_gorge`, `nausees`, `nez_bouche`, `oppression_thoracique`, `paleur`, `perte_appetit`, `perte_poids`, `photophobie`, `raideur_nuque`, `saignements`, `sifflements`, `somnolence`, `sueurs`, `sueurs_nocturnes`, `thrombopenie`, `toux`, `toux_persistante`, `toux_seche`, `troubles_conscience`, `urines_foncees`, `vomissements`, `vomissements_persistants`

## 5. Lancer les tests

- Tests de l’intégration : `swipl tests/executer_tests.pl`
- Tests du groupe 10 : copier notre `tests/executer_tests.pl` dans le dossier `tests/` du projet sous le nom `executer_tests_g10.pl`, puis lancer `swipl tests/executer_tests_g10.pl`.

## 6. Problèmes fréquents

| Problème | Solution |
|---|---|
| `swipl` introuvable | Ajouter SWI-Prolog au PATH. |
| `Base absente` | Lancer depuis le projet complet, avec le dossier `connaissances/`. |
| Accents illisibles sous Windows | Utiliser un terminal en UTF-8. |

## 7. Limites

Aucune maladie digestive n’est couverte. Plusieurs maladies fébriles ne sont jamais proposées. La détection des urgences est très incomplète (voir `Analyse_des_erreurs.md`).
