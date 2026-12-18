## Nouveautés de la version 2.5

- **Correction du plantage au démarrage** sous Windows (« Une exception a été levée par l'initialiseur de type pour ScrabbleAudio.Core.Lettres », « mots.txt introuvable ou illisible », ou fermeture sans message). Le programme était compilé avec des fonctions qui n'existent pas dans .NET Framework sous Windows. Il est maintenant compilé uniquement avec celles de .NET Framework 4.8.

Merci aux testeurs qui ont envoyé leur journal de démarrage, et en particulier à celui qui l'a fait analyser : le diagnostic était juste.

Les dictionnaires n'ont pas changé : il suffit de remplacer les fichiers du jeu par ceux de **ScrabbleAudio.zip**.

---

**Version 2.5.** Fixes the start-up crash on Windows. **Versión 2.5.** Corrige el cierre al arrancar en Windows.
