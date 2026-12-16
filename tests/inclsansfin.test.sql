-- prepro SqleurPreproIncl
-- À une époque la dernière ligne du fichier inclus, si elle n'était pas terminée par un LF, sautait. On teste cela:
insert into toto values
(
$$
#include inclsansfin.test.0.xml
$$
);
