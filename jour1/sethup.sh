#!/bin/bash

echo "La partie A commence "

echo " Le chemin absolue du dossier actuelle est : " 
pwd

echo " Son contenu detaillé est : "
ls -l

echo " Creation du dossier ama_piscine mais avant on doit verifier si ca existe deja ou pas "

if [ -d  "ama_piscine"] ; then
	echo " le dossier existe deja"
else 
	mkdir ama_piscine
	echo " creation reussi"
fi
echo " entrer dans ama_piscine"
cd ama_piscine
echo " position actuelle "
pwd 

echo  " creation des sous dossiers "
mkdir jour1 jour2 jour3
echo " creation reussie"

echo "entrer dans jour1 "
cd jour1
echo "creation des fichiers"
touch script.sh notes.txt donnees.csv rapport.md
echo " creation reussie"

echo " le contenu de jour1  detaillé est donc : "
ls -l

echo " Partie B Manipulation de contenu "


echo "ecriture dans notes.txt"
echo " AMA - Piscine Cohorte 2 - Jour 1 " > notes.txt

echo " Premiere ecriture reussie "

echo " Ajout de texte "

echo " Etudiant : ZATTA Calixte " >> notes.txt 
echo " Date : 01/06/2026" >> notes.txt
echo " Statut : En cours " >> notes.txt

echo " Ajout reussie"

echo " Contenu complet de notes.txt :"
cat notes.txt
echo " Premiere ligne de notes.txt"
head -n 1 notes.txt
echo " Derniere ligne de notes.txt "
tail -n 1 notes.txt

echo " le nombre de ligne de notes.txt est : "
wc -l notes.txt

echo " recherche de Statut dans notes.txt et affichage de la ligne correspondante "

grep "Statut" notes.txt

echo " Partie C Copie deplacement  et suppression "

echo " copie de notes.txt dans jour2 et dans jour3 "

cp notes.txt ../jour2/
cp notes.txt ../jour3/
echo "copie reussie"

echo " Retour dans ama_piscine "
cd ..

echo " L'oborescence complet de tous les dossiers et fichiers est  "

ls -R

echo " renomme donnees.csv en resultats_jour1.csv"

mv jour1/donnees.csv jour1/resultats_jour1.csv
echo " operation reussie"

echo " deplace rapport dans jour2 "
mv jour1/rapport.md jour2/

echo " suppression de script.sh "
rm script.sh 
echo " fichier supprimé "
echo " le contenu final de chaque dossier se presente comme suit :"
ls -R

echo " Partie D Recherche et informations systeme "

echo " Recherche de tous les fichiers .txt present "
echo " Tous les fichier .txt sont : "
find . -name "*.txt"

echo " tous les fichiers contenant notes. sont : "
find . -name "*notes*"

eco " Verifions d'abord si pythn est installe"
if command -v python &> /dev/null ; then
	echo " python est bien installé"
	python --version
else 
	echo "python n'est pas installé sur la machine "
	exit 1 # pour pourvoir continuer sans probleme
fi

echo " le chemin complet de l'executable python est : "
which python

echo " Affichage de  la liste de toutes les librairies python installé "
python  -m pip list
echo " creation et redirection dans librairies.txt dans jour1"
touch jour1/librairies.txt
python -m pip list > jour1/librairies.txt

echo " On veut verifier si les librairies existe"

python -c "import numpy" 2>/dev/null && echo "[OK numpy est installé] || echo " [ numpy est MANQUANT]
python -c "import scipy" 2>/dev/null && echo "[OK scipy est installé] || echo " [ scipy est MANQUANT]
python -c "import sympy" 2>/dev/null && echo "[OK simpy est installé] || echo " [ sympy est MANQUANT]

echo "    "
echo " Recapitulatif "

echo " Aborescence "
ls -R
echo " Contenu de  notes.txt "

cat jour1/notes.txt

python -c "import numpy" 2>/dev/null && echo "[OK numpy est install]" || echo " [ numpy est MANQUANT]"
python -c "import scipy" 2>/dev/null && echo "[OK scipy est install]" || echo " [ scipy est MANQUANT]"
python -c "import sympy" 2>/dev/null && echo "[OK simpy est install]" || echo " [ sympy est MANQUANT]"


echo " Verification terminé "
