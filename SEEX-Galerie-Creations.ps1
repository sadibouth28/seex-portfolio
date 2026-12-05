Set-Location "$HOME\Documents\seex-portfolio-refonte"

$backup = ".\backup-seex-galerie-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
New-Item -ItemType Directory -Path $backup -Force | Out-Null
Copy-Item .\src\App.jsx $backup
Copy-Item .\src\sections\Projects.jsx $backup
Copy-Item .\src\styles\global.css $backup

# Retirer SEEX Agent de la sélection publique
@'
import { ArrowUpRight, BriefcaseBusiness, Layers3 } from "lucide-react";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

const projects = [
  {
    number: "01",
    type: "PROJET PROFESSIONNEL",
    title: "Pass’Koncours.AI",
    category: "Marketing digital · EdTech",
    description: "Contribution au développement commercial et à la visibilité digitale d’une plateforme sénégalaise de préparation aux concours, avec une approche centrée sur l’acquisition, l’engagement et la conversion.",
    tags: ["Stratégie marketing", "Community management", "Influence", "Suivi des performances"],
    tone: "project-blue"
  },
  {
    number: "02",
    type: "PROJET ENTREPRENEURIAL",
    title: "La Petite Côte Tour",
    category: "Tourisme · Expérience client",
    description: "Développement d’un concept de boutique-tourisme valorisant les expériences et les destinations de la Petite Côte au Sénégal.",
    tags: ["Positionnement", "Expérience touristique", "Communication", "Développement"],
    tone: "project-lime"
  },
  {
    number: "03",
    type: "PROJET PERSONNEL",
    title: "SHEIN Suivi",
    category: "Application web · E-commerce",
    description: "Conception d’un outil de suivi de commandes visant à simplifier le parcours entre la validation du panier, le paiement, le suivi et la réception.",
    tags: ["React", "FastAPI", "Suivi de commande", "Expérience utilisateur"],
    tone: "project-violet"
  },
  {
    number: "04",
    type: "PROJET PERSONNEL",
    title: "SimuGest",
    category: "Application web · Simulation de gestion",
    description: "Projet de simulation de gestion permettant de travailler sur les décisions et les mécanismes de pilotage d’une entreprise dans un environnement simulé.",
    tags: ["React", "FastAPI", "Gestion", "Simulation"],
    tone: "project-dark"
  }
];

export default function Projects() {
  return (
    <section className="section-wrap section-block projects-section" id="projects">
      <SectionHeading
        number="03"
        eyebrow="SÉLECTION DE RÉALISATIONS"
        title="Des idées mises en mouvement."
        intro="Projets professionnels, initiatives entrepreneuriales et expérimentations personnelles : des terrains concrets pour apprendre, concevoir et construire."
      />
      <div className="projects-grid">
        {projects.map((project, index) => (
          <Reveal key={project.number} delay={index * 0.06} className={`project-card ${project.tone}`}>
            <div className="project-top">
              <span className="project-type">{project.type}</span>
              <span className="project-number">{project.number}</span>
            </div>
            <div className="project-symbol">
              {index < 2 ? <BriefcaseBusiness size={23} /> : <Layers3 size={23} />}
            </div>
            <p className="project-category">{project.category}</p>
            <h3>{project.title}</h3>
            <p className="project-description">{project.description}</p>
            <div className="project-tags">
              {project.tags.map(tag => <span key={tag}>{tag}</span>)}
            </div>
            <span className="project-arrow" aria-hidden="true"><ArrowUpRight size={20} /></span>
          </Reveal>
        ))}
      </div>
      <p className="projects-note">Sélection de projets et d’initiatives. Certains sont en cours de conception ou de développement.</p>
    </section>
  );
}
'@ | Set-Content .\src\sections\Projects.jsx -Encoding utf8

# Nouvelle galerie de créations visuelles
@'
import { ImagePlus } from "lucide-react";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

const creations = [
  { title: "Identité visuelle", category: "Branding", image: "/creations/visuel-01.jpg" },
  { title: "Communication digitale", category: "Social media", image: "/creations/visuel-02.jpg" },
  { title: "Affiche & campagne", category: "Design graphique", image: "/creations/visuel-03.jpg" },
  { title: "Création publicitaire", category: "Direction artistique", image: "/creations/visuel-04.jpg" },
  { title: "Contenu éditorial", category: "Réseaux sociaux", image: "/creations/visuel-05.jpg" },
  { title: "Autres réalisations", category: "Explorations créatives", image: "/creations/visuel-06.jpg" }
];

function CreationCard({ item, index }) {
  return (
    <Reveal delay={index * 0.05} className="creation-card">
      <div className="creation-image">
        <div className="creation-placeholder">
          <ImagePlus size={27} />
          <span>Ajouter un visuel</span>
          <small>{item.image}</small>
        </div>
        <img
          src={item.image}
          alt={`${item.title} — création de Cheikh Sadibou Thiam`}
          onError={(event) => { event.currentTarget.style.display = "none"; }}
        />
        <span className="creation-index">0{index + 1}</span>
      </div>
      <div className="creation-caption">
        <div>
          <h3>{item.title}</h3>
          <p>{item.category}</p>
        </div>
      </div>
    </Reveal>
  );
}

export default function Visuals() {
  return (
    <section className="section-wrap section-block visuals-section" id="creations">
      <SectionHeading
        number="04"
        eyebrow="GALERIE — DESIGN & COMMUNICATION"
        title="Des idées qui prennent forme."
        intro="Une sélection de créations graphiques : identités visuelles, affiches, contenus pour les réseaux sociaux et supports de communication."
      />
      <div className="creations-grid">
        {creations.map((item, index) => (
          <CreationCard key={item.image} item={item} index={index} />
        ))}
      </div>
      <p className="projects-note">Les emplacements sont prévus pour recevoir tes propres créations. Remplace les fichiers exemples par tes visuels pour les afficher.</p>
    </section>
  );
}
'@ | Set-Content .\src\sections\Visuals.jsx -Encoding utf8

# Insérer la galerie dans l'application
@'
import Navbar from "./components/Navbar";
import Footer from "./components/Footer";
import Hero from "./sections/Hero";
import About from "./sections/About";
import Experience from "./sections/Experience";
import Projects from "./sections/Projects";
import Visuals from "./sections/Visuals";
import Skills from "./sections/Skills";
import Education from "./sections/Education";
import Commitments from "./sections/Commitments";
import Contact from "./sections/Contact";

export default function App() {
  return (
    <div className="site-shell">
      <Navbar />
      <main>
        <Hero />
        <About />
        <Experience />
        <Projects />
        <Visuals />
        <Skills />
        <Education />
        <Commitments />
        <Contact />
      </main>
      <Footer />
    </div>
  );
}
'@ | Set-Content .\src\App.jsx -Encoding utf8

# Ajouter l'accès à la galerie dans la navigation
$navPath = ".\src\components\Navbar.jsx"
$nav = Get-Content $navPath -Raw
$nav = $nav.Replace('["Projets", "projects"],', '["Projets", "projects"],' + "`r`n  [""Créations"", ""creations""],")
Set-Content $navPath $nav -Encoding utf8

# Styles de la galerie
@'

/* Galerie de créations visuelles */
.creations-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 18px; }
.creation-card { min-width: 0; }
.creation-image {
  position: relative; aspect-ratio: 4 / 3; overflow: hidden; border: 1px solid var(--line);
  border-radius: 9px; background: linear-gradient(135deg,#182947,#101827);
}
.creation-image img {
  position: absolute; inset: 0; z-index: 1; width: 100%; height: 100%;
  object-fit: cover; transition: transform .5s ease;
}
.creation-card:hover .creation-image img { transform: scale(1.045); }
.creation-placeholder {
  position: absolute; inset: 0; display: flex; flex-direction: column;
  align-items: center; justify-content: center; gap: 10px; color: #b6c5dc;
  background:
    radial-gradient(circle at 80% 15%,rgba(163,230,53,.13),transparent 32%),
    linear-gradient(135deg,#1c3155,#111a2d);
}
.creation-placeholder svg { color: var(--lime); }
.creation-placeholder span { font: 700 12px "Manrope",sans-serif; }
.creation-placeholder small { color: #8798b2; font-size: 9px; }
.creation-index {
  position: absolute; z-index: 2; top: 13px; left: 13px; padding: 6px 8px;
  color: #101828; background: var(--lime); border-radius: 4px;
  font: 800 9px "Manrope",sans-serif;
}
.creation-caption { display: flex; justify-content: space-between; align-items: center; padding: 13px 2px 4px; }
.creation-caption h3 { margin: 0; color: var(--text); font: 700 13px "Manrope",sans-serif; }
.creation-caption p { margin: 5px 0 0; color: var(--muted); font-size: 10px; }

@media (max-width: 760px) {
  .creations-grid { grid-template-columns: repeat(2,1fr); gap: 13px; }
}
@media (max-width: 430px) {
  .creations-grid { grid-template-columns: 1fr; }
}
'@ | Add-Content .\src\styles\global.css -Encoding utf8

New-Item -ItemType Directory -Path .\public\creations -Force | Out-Null

Write-Host "`nMise à jour terminée : SEEX Agent retiré, galerie créée." -ForegroundColor Green
Write-Host "Dossier des créations : public\creations" -ForegroundColor Cyan
Write-Host "Sauvegarde : $backup" -ForegroundColor Yellow
Write-Host "Lance ou actualise le site avec : npm run dev" -ForegroundColor Cyan
