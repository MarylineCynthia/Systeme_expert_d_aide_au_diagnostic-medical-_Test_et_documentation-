# Cas de test 1 à 15

> Résultats **prévus par simulation** de la logique du moteur (SWI-Prolog non disponible lors de la rédaction). À confirmer avec `tests/executer_tests.pl`.

### CT-01 – Paludisme simple à Plasmodium falciparum

Un écolier de 9 ans à Yaoundé (quartier Essos) consulte pour une fièvre à 39,2 °C depuis 48 heures, accompagnée de frissons, de courbatures et de céphalées, sans signes de gravité.

- Faits saisis : `fievre, fievre_elevee, frissons, douleurs_musculaires, cephalees`
- Attendu : paludisme
- Prévu : fievre_jaune (0.60) ; gravité : indetermine
- Verdict : **Échec**

### CT-02 – Dengue classique

Une commerçante de 35 ans à Douala (New Bell) présente une fièvre brutale à 40 °C, des douleurs rétro-orbitaires intenses, des arthralgies (« fièvre casse-os ») et une éruption cutanée morbilliforme.

- Faits saisis : `fievre, fievre_elevee, debut_brutal, douleurs_retro_orbitaires, douleurs_articulaires, eruption_cutanee`
- Attendu : dengue
- Prévu : aucune ; gravité : indetermine
- Verdict : **Échec**

### CT-03 – Fièvre typhoïde compliquée d'encéphalite (Tuphos)

Un jeune homme de 24 ans à Maroua est amené pour une fièvre persistante depuis deux semaines, une prostration extrême, un délire calme et une dissociation pouls-température.

- Faits saisis : `fievre, fievre_prolongee, faiblesse_intense, confusion`
- Attendu : fievre_typhoide
- Prévu : aucune ; gravité : indetermine
- Verdict : **Échec** ; **Urgence manquée**

### CT-04 – Brucellose aiguë

Un éleveur de bovins de 44 ans à Ngaoundéré consulte pour une fièvre ondulante sudoro-algique, des sueurs nocturnes malodorantes et une fatigue intense après avoir consommé du lait cru non pasteurisé.

- Faits saisis : `fievre, sueurs_nocturnes, fatigue_intense`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : aucune ; gravité : indetermine
- Verdict : **Hors base, sans hypothèse**

### CT-05 – Chikungunya

Une enseignante de 38 ans à Kribi présente une fièvre élevée d'apparition soudaine associée à des polyarthralgies invalidantes touchant les poignets et les chevilles.

- Faits saisis : `fievre, fievre_elevee, debut_brutal, douleurs_articulaires`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : aucune ; gravité : indetermine
- Verdict : **Hors base, sans hypothèse**

### CT-06 – Abcès du psoas à pyogènes

Un cultivateur de 29 ans à Bafoussam consulte pour une fièvre hectique, une douleur de la fosse iliaque droite et un psoïtis (flexion antalgique de la cuisse).

- Faits saisis : `fievre, douleurs_abdominales`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : aucune ; gravité : indetermine
- Verdict : **Hors base, sans hypothèse**

### CT-07 – Endocardite infectieuse subaiguë

Un homme de 41 ans à Bamenda, porteur d'une valvulopathie rhumatismale non suivie, présente une fièvre prolongée inexpliquée, une asthénie et l'apparition d'un souffle cardiaque.

- Faits saisis : `fievre, fievre_prolongee, fatigue`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : aucune ; gravité : indetermine
- Verdict : **Hors base, sans hypothèse**

### CT-08 – Pyélonéphrite aiguë obstructive

Une femme de 32 ans à Garoua est admise aux urgences pour une fièvre à 39,8 °C avec frissons solennels, des brûlures mictionnelles et une douleur lombaire droite irradiant vers l'aine.

- Faits saisis : `fievre, fievre_elevee, frissons, douleurs_dorsales`
- Attendu : pyelonephrite_aigue
- Prévu : aucune ; gravité : indetermine
- Verdict : **Échec** ; **Urgence manquée**

### CT-09 – Rickettsiose (Fièvre boutonneuse)

Un garde forestier de 36 ans à Yokadouma consulte pour une fièvre élevée, des céphalées et une escarre noirâtre (« tache noire ») au mollet suite à une piqûre de tique.

- Faits saisis : `fievre, fievre_elevee, cephalees`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : aucune ; gravité : indetermine
- Verdict : **Hors base, sans hypothèse**

### CT-10 – Leptospirose ictéro-hémorragique

Un docker de 47 ans au port de Douala présente une fièvre brutale, une injection conjonctivale, des myalgies intenses et un ictère flamboyant.

- Faits saisis : `fievre, debut_brutal, douleurs_musculaires, jaunisse`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : grippe (0.75) ; gravité : indetermine
- Verdict : **Fausse hypothèse** ; **Urgence manquée**

### CT-11 – Pneumonie franche lobaire aiguë (PFLA)

Un maçon de 33 ans à Yaoundé (Nsam) présente un point de côté thoracique droit brutal, une fièvre à 40 °C et une toux ramenant des crachats rouillés.

- Faits saisis : `douleur_thoracique, debut_brutal, fievre, fievre_elevee, toux, expectoration`
- Attendu : pneumonie
- Prévu : pneumonie (0.80), bronchite_aigue (0.50) ; gravité : indetermine
- Verdict : **Conforme** ; **Urgence manquée**

### CT-12 – Tuberculose pulmonaire bacillifère

Un vigile de 49 ans à Douala (Bonabéri) consulte pour une toux chronique évoluant depuis plus de trois semaines, des hémoptysies de faible abondance et une perte de poids.

- Faits saisis : `toux_persistante, crachats_sanglants, perte_poids`
- Attendu : tuberculose_pulmonaire
- Prévu : tuberculose_pulmonaire (0.50) ; gravité : indetermine
- Verdict : **Conforme**

### CT-13 – Bronchiolite aiguë du nourrisson

Un nourrisson de 5 mois à Dschang est amené en saison froide pour une rhinite suivie d'une polypnée, d'un tirage intercostal et de sibilants diffus à l'auscultation.

- Faits saisis : `ecoulement_nasal, difficulte_respiratoire, sifflements`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : asthme (0.60) ; gravité : indetermine
- Verdict : **Fausse hypothèse** ; **Urgence manquée**

### CT-14 – Exacerbation sévère de BPCO

Un ancien chauffeur de camion de 64 ans à Édéa, tabagique chronique, est admis pour une aggravation brutale de sa dyspnée avec expectorations purulentes et cyanose des extrémités.

- Faits saisis : `debut_brutal, difficulte_respiratoire, expectoration`
- Attendu : bpco_exacerbation
- Prévu : bpco_exacerbation (0.75) ; gravité : indetermine
- Verdict : **Conforme** ; **Urgence manquée**

### CT-15 – Pleurésie purulente (Empyème)

Un adolescent de 17 ans à Bertoua consulte pour une fièvre persistante, une douleur basithoracique gauche et une matité franche à la percussion après une pneumopathie mal traitée.

- Faits saisis : `fievre, fievre_prolongee, douleur_thoracique`
- Attendu : hors base : pas de fausse hypothèse
- Prévu : aucune ; gravité : indetermine
- Verdict : **Hors base, sans hypothèse**
