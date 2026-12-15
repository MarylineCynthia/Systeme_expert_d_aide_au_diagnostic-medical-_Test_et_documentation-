% executer_tests.pl : rejoue les cas cliniques du groupe 10 sur le moteur du G5.
% A placer dans le meme dossier que moteur_inference.pl (avec connaissances/).
% Lancer : swipl -q -s executer_tests.pl
:- use_module(moteur_inference).
:- initialization(main, main).

cas('CT-01',[fievre,fievre_elevee,frissons,douleurs_musculaires,cephalees]).
cas('CT-02',[fievre,fievre_elevee,debut_brutal,douleurs_retro_orbitaires,douleurs_articulaires,eruption_cutanee]).
cas('CT-03',[fievre,fievre_prolongee,faiblesse_intense,confusion]).
cas('CT-04',[fievre,sueurs_nocturnes,fatigue_intense]).
cas('CT-05',[fievre,fievre_elevee,debut_brutal,douleurs_articulaires]).
cas('CT-06',[fievre,douleurs_abdominales]).
cas('CT-07',[fievre,fievre_prolongee,fatigue]).
cas('CT-08',[fievre,fievre_elevee,frissons,douleurs_dorsales]).
cas('CT-09',[fievre,fievre_elevee,cephalees]).
cas('CT-10',[fievre,debut_brutal,douleurs_musculaires,jaunisse]).
cas('CT-11',[douleur_thoracique,debut_brutal,fievre,fievre_elevee,toux,expectoration]).
cas('CT-12',[toux_persistante,crachats_sanglants,perte_poids]).
cas('CT-13',[ecoulement_nasal,difficulte_respiratoire,sifflements]).
cas('CT-14',[debut_brutal,difficulte_respiratoire,expectoration]).
cas('CT-15',[fievre,fievre_prolongee,douleur_thoracique]).
cas('CT-16',[fievre,fievre_elevee,expectoration]).
cas('CT-17',[toux,vomissements]).
cas('CT-18',[difficulte_respiratoire,sifflements,oppression_thoracique]).
cas('CT-19',[debut_brutal,douleur_thoracique,essoufflement]).
cas('CT-20',[debut_brutal,difficulte_respiratoire,douleur_thoracique]).
cas('CT-21',[vomissements,diarrhee]).
cas('CT-22',[fievre,fievre_elevee,diarrhee,saignements,douleurs_abdominales]).
cas('CT-23',[douleurs_abdominales]).
cas('CT-24',[perte_appetit,nausees,fatigue,jaunisse,urines_foncees]).
cas('CT-25',[douleurs_abdominales,fievre,nausees]).
cas('CT-26',[douleurs_abdominales_intenses,vomissements,constipation]).
cas('CT-27',[douleurs_abdominales_intenses,douleurs_dorsales,vomissements]).
cas('CT-28',[saignements,vomissements]).
cas('CT-29',[douleurs_abdominales,fievre]).
cas('CT-30',[douleurs_abdominales,perte_appetit]).
cas('CA-01',[fievre,toux,douleurs_abdominales]).
cas('CA-02',[fievre,frissons,cephalees,sueurs,douleurs_musculaires,fatigue_intense,nausees]).
cas('CA-03',[toux,expectoration,oppression_thoracique,fievre]).
cas('CA-04',[fievre,toux,difficulte_respiratoire,sifflements,expectoration]).
cas('CA-05',[fievre,jaunisse,urines_foncees,douleurs_abdominales]).
cas('CA-06',[debut_brutal,fievre,douleurs_musculaires,frissons,cephalees,toux_seche,fatigue]).

main :-
    forall(cas(Id, Faits),
           ( diagnostic(Faits, H),
             findall(M-S, (member(D, H), M = D.maladie, S = D.score), Obtenu),
             format("~w ~w -> ~w~n", [Id, Faits, Obtenu]) )).
