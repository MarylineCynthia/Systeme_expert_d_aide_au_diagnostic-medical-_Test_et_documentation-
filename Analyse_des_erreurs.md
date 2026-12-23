# Analyse des erreurs – Groupe 10

> Résultats **prévus par simulation** de la logique du moteur (SWI-Prolog non disponible lors de la rédaction). À confirmer avec `tests/executer_tests.pl`.

Les anomalies viennent de la simulation et de la lecture du code.

## Synthèse des tests

| Verdict (30 cas cliniques) | Nombre |
|---|---|
| Conforme | 4 |
| Échec (maladie présente dans les bases, non proposée en tête) | 4 |
| Fausse hypothèse (maladie absente des bases) | 2 |
| Hors base, sans hypothèse | 10 |
| Bloqué (base G4 vide) | 10 |

Cas ambigus : 6 conformes sur 6. Urgences attendues mais non signalées : 13 cas (CT-03, CT-08, CT-10, CT-11, CT-13, CT-14, CT-19, CT-20, CT-25, CT-26, CT-27, CT-28, CT-29).

Les attentes d’urgence sont un jugement pédagogique du groupe 10, à faire valider.

## Anomalies

### A01 – G4 (Bloquant)

- Constat : Base digestive vide (aucune règle).
- Effet : CT-21 à CT-30 impossibles à diagnostiquer.
- Correction : Livrer au moins 5 maladies et 20 règles sourcées (préfixe gr4_).

### A02 – G1/G6 (Bloquant)

- Constat : Interface web et `interface_web.pl` absents ; pas de serveur ni de route POST /api/diagnostic.
- Effet : Architecture commune non respectée, pas de démonstration web.
- Correction : Livrer les fichiers web et les routes HTTP.

### A03 – G2 (Majeur)

- Constat : 40 règles sur 60 ont un score 0.0 et des faits composés non saisissables.
- Effet : COVID-19, rougeole, pneumonie communautaire, mononucléose, pyélonéphrite jamais proposées (CT-08).
- Correction : Découper les « OU » en plusieurs règles, faire valider les scores.

### A04 – G2/G3/G5 (Majeur)

- Constat : Tous les antécédents d’une règle sont obligatoires : un seul fait manquant et la règle est muette.
- Effet : Échecs : CT-01, CT-02, CT-03, CT-08.
- Correction : Ajouter des règles à tableau partiel, avec un score plus faible et sourcé.

### A05 – G1/G5 (Majeur)

- Constat : `fievre_elevee` n’implique pas `fievre`.
- Effet : Une fièvre élevée saisie seule ne déclenche aucune règle demandant `fievre`.
- Correction : Voir correction C1.

### A06 – G8/G2/G3 (Critique)

- Constat : La gravité ne dépend que de 8 règles fébriles ; aucun marquage respiratoire ou digestif.
- Effet : Urgences non signalées : CT-03, CT-08, CT-10, CT-11, CT-13, CT-14, CT-19, CT-20, CT-25, CT-26, CT-27, CT-28, CT-29.
- Correction : Définir des signes d’alarme isolés, sourcés (détresse respiratoire, saignement, trouble de conscience). Voir C2.

### A07 – G2/G3 (Critique)

- Constat : Une hypothèse bénigne ou erronée peut masquer une maladie absente des bases.
- Effet : CT-10 (grippe), CT-13 (asthme) ; CT-01 propose la fièvre jaune pour un paludisme.
- Correction : Toujours afficher une invitation à consulter ; ajouter les règles manquantes.

### A08 – G9 (Critique)

- Constat : L’affichage n’invite pas à consulter et ne précise pas que les examens ne sont pas des prescriptions.
- Effet : Non-respect de la consigne 7.
- Correction : Voir C2.

### A09 – G7 (Majeur)

- Constat : Module d’explication réduit à un squelette fourni par G9.
- Effet : Explications minimales.
- Correction : Livrer `expliquer/3`.

### A10 – G9 (Mineur)

- Constat : `tests_g9.pl` n’est pas chargé par `tests/executer_tests.pl`.
- Effet : 5 tests jamais exécutés. Risque d’erreur de permission à leur chargement (à vérifier).
- Correction : L’ajouter au lanceur et vérifier.

### A11 – G10 (Mineur)

- Constat : Notre ancien lanceur cherchait le moteur dans son propre dossier.
- Effet : Chargement impossible depuis `tests/`.
- Correction : Corrigé dans la nouvelle version.

### A12 – G2/G3 (Mineur)

- Constat : `pneumonie` et `pneumonie_communautaire` désignent la même maladie.
- Effet : Doublon potentiel.
- Correction : Choisir un seul identifiant.

### A13 – G2 (Mineur)

- Constat : Certains `examen_exclusion` n’excluent pas la maladie (ex. radiographie pour la COVID-19).
- Effet : Information trompeuse.
- Correction : Les retirer ou les requalifier.

### A14 – G3 (Mineur)

- Constat : 14 règles seulement, 20 exigées (numéro 008 absent).
- Effet : Consigne non atteinte.
- Correction : Compléter la base.

### A15 – G9 (Mineur)

- Constat : Fichiers ajoutés à la racine alors que le document d’architecture l’interdit.
- Effet : Écart avec le contrat de G1.
- Correction : Faire valider par G1 ou fusionner.

## Corrections proposées (non appliquées, à valider puis tester)

### C1 – Fièvre élevée implique fièvre (`main.pl`)
Dans `analyser/3`, remplacer la ligne `maplist(canonique, ...)` par :

```prolog
maplist(canonique, FaitsSaisis, Faits0),
( memberchk(fievre_elevee, Faits0), \+ memberchk(fievre, Faits0)
-> FaitsBruts = [fievre|Faits0] ; FaitsBruts = Faits0 ),
```

### C2 – Message de sécurité (`main.pl`)
Juste avant le `nl.` final de `afficher/1`, ajouter :

```prolog
format("~nConsultez un professionnel de santé. En cas de signe grave, consultez en urgence.~n"),
format("L'absence d'hypothèse ou d'alerte n'exclut pas une maladie grave.~n"),
format("Les examens cités ne sont pas des prescriptions.~n"),
```

C2 ne remplace pas la détection des urgences (A06), qui demande des règles validées.
Après chaque correction, relancer les tests du groupe 9 et ceux du groupe 10, puis mettre à jour les prévisions.
