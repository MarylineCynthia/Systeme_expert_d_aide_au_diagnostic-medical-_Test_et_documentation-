:- encoding(utf8).
% Tests du Groupe 10 : 30 cas cliniques fictifs + 6 cas ambigus.
% Copier ce fichier dans le dossier tests/ du projet intégré (groupe 9)
% sous le nom executer_tests_g10.pl (le groupe 9 a déjà un executer_tests.pl).
% Lancer depuis la racine :  swipl tests/executer_tests_g10.pl
% Code de sortie : 0 si le moteur se comporte comme prévu, 1 sinon.
% Un comportement "conforme à la prévision" n'est PAS forcément correct :
% la colonne verdict compare au résultat clinique attendu.
:- use_module('../main').
:- initialization(main, main).

% cas(Id, Faits, AttenduClinique, HypothesesPrevues, GravitePrevue)
cas('CT-01', [fievre,fievre_elevee,frissons,douleurs_musculaires,cephalees],
    maladie(paludisme), [fievre_jaune], indetermine).
cas('CT-02', [fievre,fievre_elevee,debut_brutal,douleurs_retro_orbitaires,douleurs_articulaires,eruption_cutanee],
    maladie(dengue), [], indetermine).
cas('CT-03', [fievre,fievre_prolongee,faiblesse_intense,confusion],
    maladie(fievre_typhoide), [], indetermine).
cas('CT-04', [fievre,sueurs_nocturnes,fatigue_intense],
    hors_base, [], indetermine).
cas('CT-05', [fievre,fievre_elevee,debut_brutal,douleurs_articulaires],
    hors_base, [], indetermine).
cas('CT-06', [fievre,douleurs_abdominales],
    hors_base, [], indetermine).
cas('CT-07', [fievre,fievre_prolongee,fatigue],
    hors_base, [], indetermine).
cas('CT-08', [fievre,fievre_elevee,frissons,douleurs_dorsales],
    maladie(pyelonephrite_aigue), [], indetermine).
cas('CT-09', [fievre,fievre_elevee,cephalees],
    hors_base, [], indetermine).
cas('CT-10', [fievre,debut_brutal,douleurs_musculaires,jaunisse],
    hors_base, [grippe], indetermine).
cas('CT-11', [douleur_thoracique,debut_brutal,fievre,fievre_elevee,toux,expectoration],
    maladie(pneumonie), [pneumonie,bronchite_aigue], indetermine).
cas('CT-12', [toux_persistante,crachats_sanglants,perte_poids],
    maladie(tuberculose_pulmonaire), [tuberculose_pulmonaire], indetermine).
cas('CT-13', [ecoulement_nasal,difficulte_respiratoire,sifflements],
    hors_base, [asthme], indetermine).
cas('CT-14', [debut_brutal,difficulte_respiratoire,expectoration],
    maladie(bpco_exacerbation), [bpco_exacerbation], indetermine).
cas('CT-15', [fievre,fievre_prolongee,douleur_thoracique],
    hors_base, [], indetermine).
cas('CT-16', [fievre,fievre_elevee,expectoration],
    hors_base, [], indetermine).
cas('CT-17', [toux,vomissements],
    hors_base, [], indetermine).
cas('CT-18', [difficulte_respiratoire,sifflements,oppression_thoracique],
    maladie(asthme), [asthme], indetermine).
cas('CT-19', [debut_brutal,douleur_thoracique,essoufflement],
    hors_base, [], indetermine).
cas('CT-20', [debut_brutal,difficulte_respiratoire,douleur_thoracique],
    hors_base, [], indetermine).
cas('CT-21', [vomissements,diarrhee],
    base_vide, [], indetermine).
cas('CT-22', [fievre,fievre_elevee,diarrhee,saignements,douleurs_abdominales],
    base_vide, [], indetermine).
cas('CT-23', [douleurs_abdominales],
    base_vide, [], indetermine).
cas('CT-24', [perte_appetit,nausees,fatigue,jaunisse,urines_foncees],
    base_vide, [], indetermine).
cas('CT-25', [douleurs_abdominales,fievre,nausees],
    base_vide, [], indetermine).
cas('CT-26', [douleurs_abdominales_intenses,vomissements,constipation],
    base_vide, [], indetermine).
cas('CT-27', [douleurs_abdominales_intenses,douleurs_dorsales,vomissements],
    base_vide, [], indetermine).
cas('CT-28', [saignements,vomissements],
    base_vide, [], indetermine).
cas('CT-29', [douleurs_abdominales,fievre],
    base_vide, [], indetermine).
cas('CT-30', [douleurs_abdominales,perte_appetit],
    base_vide, [], indetermine).
cas('CA-01', [fievre,toux,douleurs_abdominales],
    ambigu([]), [], indetermine).
cas('CA-02', [fievre,frissons,cephalees,sueurs,douleurs_musculaires,fatigue_intense,nausees],
    ambigu([paludisme]), [paludisme,fievre_jaune], indetermine).
cas('CA-03', [toux,expectoration,oppression_thoracique,fievre],
    ambigu([bronchite_aigue]), [bronchite_aigue], indetermine).
cas('CA-04', [fievre,toux,difficulte_respiratoire,sifflements,expectoration],
    ambigu([pneumonie,asthme]), [pneumonie,bpco_exacerbation,asthme,bronchite_aigue], indetermine).
cas('CA-05', [fievre,jaunisse,urines_foncees,douleurs_abdominales],
    ambigu([fievre_jaune]), [fievre_jaune], critique).
cas('CA-06', [debut_brutal,fievre,douleurs_musculaires,frissons,cephalees,toux_seche,fatigue],
    ambigu([grippe]), [grippe,fievre_jaune], indetermine).

verdict(maladie(M), [M|_], conforme) :- !.
verdict(maladie(_), _, echec).
verdict(base_vide, _, bloque_base_g4_vide).
verdict(hors_base, [], hors_base_sans_hypothese) :- !.
verdict(hors_base, _, fausse_hypothese).
verdict(ambigu([]), H, V) :- !, ( H == [] -> V = conforme ; V = echec ).
verdict(ambigu(L), H, V) :- ( subset(L, H) -> V = conforme ; V = echec ).

executer(Id, Accord) :-
    cas(Id, Faits, Attendu, Prevu, GravitePrevue),
    analyser(Faits, R),
    findall(M, (member(D, R.hypotheses), M = D.maladie), Obtenu),
    Niveau = R.gravite.niveau,
    verdict(Attendu, Obtenu, V),
    ( Obtenu == Prevu, Niveau == GravitePrevue -> Accord = oui ; Accord = non ),
    format("~w | obtenu ~w | gravite ~w | verdict ~w | prevision ~w~n",
           [Id, Obtenu, Niveau, V, Accord]).

main :-
    findall(A, executer(_, A), As),
    length(As, N),
    aggregate_all(count, member(non, As), Ecarts),
    format("~n~w cas executes, ~w ecart(s) avec la prevision.~n", [N, Ecarts]),
    ( N =:= 36, Ecarts =:= 0 -> halt(0) ; halt(1) ).
