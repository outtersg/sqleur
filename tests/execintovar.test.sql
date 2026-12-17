-- prepro SqleurPreproDef SqleurPreproExec

#exec > var :LIGNES sh -c 'echo une ; echo encore'
#for :LIGNE in :LIGNES
:LIGNE;
#done

#define :RETOUR 42
#exec > var :LIGNES 2> var :ERREURS ?> var :STATUT \
	sh -c 'echo une ; echo encore ; echo "argh" >&2 ; exit :RETOUR'
sorti en :STATUT;
#for :ERREUR in :ERREURS
ouille: :ERREUR;
#done
#for :LIGNE in :LIGNES
:LIGNE;
#done

-- stderr cumulative?
-- Et on teste au passage la correction "BOGUE: deux #exec […] d'affilée"
#exec > var :LIGNES 2>> var :ERREURS \
	sh -c 'echo une ; echo encore ; echo en fait si >&2'
#for :ERREUR in :ERREURS
ouille: :ERREUR;
#done
#for :LIGNE in :LIGNES
:LIGNE;
#done
