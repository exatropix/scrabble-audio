#!/bin/sh
# Compile Scrabble audio pour Windows avec Mono (mcs).
# IMPORTANT : on compile contre les assemblys de référence de .NET Framework 4.8 (dossier 4.8-api),
# et non contre la bibliothèque de Mono : sinon le programme utilise des fonctions qui n'existent pas
# sous Windows (String.Split(char, ...), Stack<T> placé dans mscorlib) et plante au démarrage.
set -e
A=/usr/lib/mono/4.8-api
R="-nostdlib -noconfig -r:$A/mscorlib.dll -r:$A/System.dll -r:$A/System.Core.dll"
mkdir -p build
mcs -nologo -optimize -target:winexe $R -r:$A/System.Drawing.dll -r:$A/System.Windows.Forms.dll -out:build/ScrabbleAudio.exe source/Core/*.cs source/App/*.cs
mcs -nologo -optimize $R -out:build/Tests.exe source/Core/*.cs source/Tests/Tests.cs
echo "Compilé : build/ScrabbleAudio.exe et build/Tests.exe"
