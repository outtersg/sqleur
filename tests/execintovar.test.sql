-- prepro SqleurPreproDef SqleurPreproExec

#if 0
#exec > var :LIGNES sh -c 'echo une ; echo encore'
#for :LIGNE in :LIGNES
:LIGNE
#done
#endif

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
