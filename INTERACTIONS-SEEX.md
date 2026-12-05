# SEEX — Interactions ajoutées

Cette version ajoute les interactions suivantes au portfolio :

- Préloader SEEX : nom centré dans un cercle animé, avec disparition à la fin du chargement et délai de secours.
- Navigation : soulignement animé et détection de la section active au défilement.
- Projets : cartes cliquables et fenêtre de présentation détaillée, fermeture avec Échap ou clic à l'extérieur.
- Galerie : visionneuse avec navigation précédent/suivant, touches fléchées et Échap.
- Hero : rotation animée des mots-clés stratégie, marketing, branding et performance.
- Progression : barre de lecture en haut de page.
- Curseur : cercle personnalisé sur les appareils à pointeur précis, masqué sur mobile et avec préférence de réduction des animations.

Les accents utilisent les variables de thème déjà présentes dans le projet (`--accent`) : vert en mode sombre et corail en mode clair, sous réserve des variables définies dans le CSS existant.

## Installation

Remplacer les fichiers du projet par ceux de cette archive, puis lancer :

```powershell
npm install
npm run dev
```

La compilation de cette archive n'a pas pu être vérifiée dans l'environnement de préparation, car l'installation des dépendances n'a pas abouti.
