Set-Location "$HOME\Documents\seex-portfolio-refonte"

# Sauvegarde des fichiers qui vont être remplacés
$backup = ".\backup-refonte-seex-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
New-Item -ItemType Directory -Path $backup -Force | Out-Null
Copy-Item .\src\styles\global.css $backup
Copy-Item .\src\sections\Hero.jsx $backup
Copy-Item .\src\components\Navbar.jsx $backup
Copy-Item .\src\App.jsx $backup

# 1. HERO
@'
import { motion } from "framer-motion";
import { ArrowDown, ArrowUpRight, Download, MapPin, Sparkles } from "lucide-react";
import heroImage from "../assets/hero.png";

export default function Hero() {
  return (
    <section className="hero section-wrap" id="home">
      <div className="hero-copy">
        <motion.div
          className="hero-content"
          initial={{ opacity: 0, y: 28 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.7 }}
        >
          <span className="eyebrow hero-eyebrow">
            <span className="status-dot" /> PORTFOLIO — 2026
          </span>
          <p className="hero-kicker">STRATÉGIE · MARKETING · MANAGEMENT</p>
          <h1>Cheikh Sadibou <span>Thiam.</span></h1>
          <p className="hero-role">
            Je transforme les idées en <strong>actions</strong>, et les actions en impact.
          </p>
          <p className="hero-description">
            Étudiant en Master 2 Management des Organisations, je m’intéresse
            au marketing, au développement commercial, à la gestion de projet
            et à la coordination des organisations.
          </p>
          <p className="signature">VOIR. <span>COMPRENDRE.</span> IMPACTER.</p>
          <div className="hero-actions">
            <a className="button button-primary" href="#projects">
              Explorer mes projets <ArrowDown size={16} />
            </a>
            <a className="button button-secondary" href="#contact">
              Me contacter <ArrowUpRight size={16} />
            </a>
            <a className="button button-quiet" href="/CV-Cheikh-Sadibou-Thiam.pdf" target="_blank" rel="noreferrer">
              <Download size={16} /> Mon CV
            </a>
          </div>
          <div className="hero-location">
            <MapPin size={14} /> Thiès, Sénégal <span /> Ouvert aux opportunités
          </div>
        </motion.div>
      </div>

      <motion.div
        className="hero-visual"
        initial={{ opacity: 0, scale: 0.94 }}
        animate={{ opacity: 1, scale: 1 }}
        transition={{ duration: 0.85, delay: 0.12 }}
      >
        <div className="hero-visual-label"><Sparkles size={14} /> L’EXPERTISE EN MOUVEMENT</div>
        <div className="portrait-frame">
          <img src={heroImage} alt="Visuel de présentation de Cheikh Sadibou Thiam" />
        </div>
        <div className="floating-card">
          <span className="floating-icon"><Sparkles size={18} /></span>
          <div><strong>SEEX</strong><small>Voir. Comprendre. Impacter.</small></div>
        </div>
        <span className="visual-index">01 / PROFIL</span>
      </motion.div>

      <a href="#about" className="scroll-indicator">
        <span /> DÉFILER POUR EXPLORER <ArrowDown size={13} />
      </a>
    </section>
  );
}
'@ | Set-Content .\src\sections\Hero.jsx -Encoding utf8

# 2. NAVIGATION
@'
import { useState } from "react";
import { ArrowUpRight, Menu, X } from "lucide-react";

const links = [
  ["Profil", "about"],
  ["Expériences", "experience"],
  ["Projets", "projects"],
  ["Compétences", "skills"],
  ["Formation", "education"]
];

export default function Navbar() {
  const [open, setOpen] = useState(false);

  return (
    <header className="navbar">
      <a className="brand" href="#home" aria-label="SEEX — accueil">SEEX<span>®</span></a>
      <nav className={open ? "nav-links is-open" : "nav-links"} aria-label="Navigation principale">
        {links.map(([label, id]) => (
          <a key={id} href={`#${id}`} onClick={() => setOpen(false)}>{label}</a>
        ))}
      </nav>
      <div className="nav-actions">
        <a className="nav-cta" href="#contact">Parlons de votre projet <ArrowUpRight size={15} /></a>
      </div>
      <button
        className="menu-toggle"
        type="button"
        onClick={() => setOpen(!open)}
        aria-label={open ? "Fermer le menu" : "Ouvrir le menu"}
        aria-expanded={open}
      >
        {open ? <X size={21} /> : <Menu size={21} />}
      </button>
    </header>
  );
}
'@ | Set-Content .\src\components\Navbar.jsx -Encoding utf8

# 3. NOUVELLE SECTION PROJETS
@'
import { ArrowUpRight, BriefcaseBusiness, FlaskConical, Layers3 } from "lucide-react";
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
    title: "SEEX Agent",
    category: "Intelligence artificielle · Productivité",
    description: "Conception d’un agent local destiné à assister des tâches de recherche, d’analyse et d’exécution dans un environnement de travail personnel.",
    tags: ["Python", "FastAPI", "React", "IA"],
    tone: "project-cream"
  },
  {
    number: "04",
    type: "PROJET PERSONNEL",
    title: "SHEIN Suivi",
    category: "Application web · E-commerce",
    description: "Conception d’un outil de suivi de commandes visant à simplifier le parcours entre la validation du panier, le paiement, le suivi et la réception.",
    tags: ["React", "FastAPI", "Suivi de commande", "Expérience utilisateur"],
    tone: "project-violet"
  },
  {
    number: "05",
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
              {index < 2 ? <BriefcaseBusiness size={23} /> : index === 2 ? <FlaskConical size={23} /> : <Layers3 size={23} />}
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

# 4. APP : insertion de la section projets
@'
import Navbar from "./components/Navbar";
import Footer from "./components/Footer";
import Hero from "./sections/Hero";
import About from "./sections/About";
import Experience from "./sections/Experience";
import Projects from "./sections/Projects";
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

# 5. IDENTITÉ VISUELLE ET RESPONSIVE
@'
@import url('https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@400;500;600;700;800&display=swap');

:root {
  font-family: "DM Sans", sans-serif;
  color: #f4f6fb;
  background: #0b1020;
  font-synthesis: none;
  text-rendering: optimizeLegibility;
  -webkit-font-smoothing: antialiased;
  --bg: #0b1020;
  --panel: #121a2b;
  --panel-soft: rgba(18, 26, 43, .78);
  --line: rgba(190, 204, 226, .15);
  --text: #f4f6fb;
  --muted: #a4afc2;
  --blue: #2563eb;
  --lime: #a3e635;
  --cream: #f4f1e8;
}
* { box-sizing: border-box; }
html { scroll-behavior: smooth; scroll-padding-top: 100px; }
body { margin: 0; min-width: 320px; background: var(--bg); }
body::before {
  content: ""; position: fixed; inset: 0; z-index: -1; pointer-events: none; opacity: .13;
  background-image: radial-gradient(rgba(148,163,184,.7) .55px, transparent .55px);
  background-size: 25px 25px;
}
a { color: inherit; text-decoration: none; }
button { font: inherit; }
::selection { background: var(--lime); color: #08111f; }
.site-shell { min-height: 100vh; overflow: clip; }
.section-wrap { width: min(1180px, calc(100% - 64px)); margin-inline: auto; }

.navbar {
  position: sticky; top: 0; z-index: 50; min-height: 78px;
  padding: 0 max(32px, calc((100vw - 1180px) / 2));
  display: grid; grid-template-columns: auto 1fr auto; align-items: center; gap: 28px;
  background: rgba(11,16,32,.88); border-bottom: 1px solid var(--line); backdrop-filter: blur(20px);
}
.brand { font: 800 27px "Manrope", sans-serif; letter-spacing: -2px; }
.brand span { color: var(--lime); font: 700 10px "DM Sans",sans-serif; vertical-align: top; margin-left: 3px; }
.nav-links { display: flex; justify-content: center; align-items: center; gap: clamp(13px,1.8vw,25px); }
.nav-links a { color: var(--muted); font-size: 12px; transition: color .2s; white-space: nowrap; }
.nav-links a:hover { color: var(--lime); }
.nav-actions { display: flex; align-items: center; gap: 9px; white-space: nowrap; }
.nav-cta { display: inline-flex; align-items: center; justify-content: center; gap: 8px; padding: 12px 15px; border-radius: 6px; background: var(--lime); color: #101828; font-size: 11px; font-weight: 800; transition: .2s; }
.nav-cta:hover { transform: translateY(-2px); background: #b9f45c; }
.menu-toggle { display: none; color: var(--text); background: none; border: 0; padding: 8px; }

.hero {
  min-height: 700px; display: grid; grid-template-columns: 1.05fr .95fr; align-items: center;
  position: relative; padding-top: 78px; padding-bottom: 105px; gap: 20px;
}
.hero-content { position: relative; z-index: 2; }
.eyebrow { color: var(--muted); font-size: 10px; font-weight: 700; letter-spacing: 1.8px; text-transform: uppercase; }
.hero-eyebrow { display: inline-flex; align-items: center; padding: 9px 12px; border: 1px solid var(--line); border-radius: 99px; background: rgba(255,255,255,.025); }
.status-dot { width: 7px; height: 7px; margin-right: 10px; border-radius: 50%; background: var(--lime); box-shadow: 0 0 13px var(--lime); }
.hero-kicker { margin: 35px 0 13px; color: var(--lime); font-size: 10px; font-weight: 800; letter-spacing: 2px; }
.hero h1 { max-width: 690px; margin: 0 0 20px; font: 800 clamp(55px,7.1vw,94px)/.98 "Manrope",sans-serif; letter-spacing: -.075em; }
.hero h1 span { display: block; color: #6d96ff; }
.hero-role { max-width: 520px; color: #e4eaf4; font: 600 clamp(17px,2vw,22px)/1.5 "Manrope",sans-serif; }
.hero-role strong { color: var(--lime); }
.hero-description { max-width: 510px; margin-top: 20px; color: var(--muted); font-size: 14px; line-height: 1.9; }
.signature { margin-top: 27px; color: var(--lime); font: 800 11px "Manrope",sans-serif; letter-spacing: 2px; }
.signature span { color: var(--text); }
.hero-actions { display: flex; flex-wrap: wrap; gap: 10px; margin-top: 30px; }
.button { min-height: 48px; display: inline-flex; align-items: center; justify-content: center; gap: 10px; padding: 0 17px; border-radius: 6px; font-size: 12px; font-weight: 700; transition: transform .2s, background .2s, border-color .2s; }
.button-primary { background: var(--blue); color: white; }
.button-primary:hover { background: #3976ff; transform: translateY(-3px); }
.button-secondary { border: 1px solid #59677e; color: var(--text); }
.button-secondary:hover,.button-quiet:hover { border-color: var(--lime); color: var(--lime); transform: translateY(-2px); }
.button-quiet { border: 1px solid transparent; color: var(--muted); }
.hero-location { display: flex; align-items: center; gap: 8px; margin-top: 25px; color: var(--muted); font-size: 11px; }
.hero-location svg { color: var(--lime); }
.hero-location span { width: 3px; height: 3px; border-radius: 50%; background: var(--lime); margin-inline: 5px; }
.hero-visual { min-height: 510px; position: relative; display: grid; place-items: center; }
.hero-visual::before { content: ""; position: absolute; width: 390px; height: 390px; border-radius: 50%; background: var(--blue); filter: blur(120px); opacity: .22; }
.hero-visual-label { position: absolute; top: 5px; right: 2px; z-index: 3; display: flex; align-items: center; gap: 8px; color: var(--lime); font-size: 9px; font-weight: 800; letter-spacing: 1.4px; }
.portrait-frame {
  position: relative; z-index: 1; width: min(100%, 390px); height: 480px; overflow: hidden;
  border: 1px solid rgba(163,230,53,.4); border-radius: 190px 190px 12px 12px;
  background: linear-gradient(145deg,#182847,#07101f); box-shadow: 20px 24px 0 rgba(37,99,235,.16), 0 35px 100px rgba(0,0,0,.4);
}
.portrait-frame img { display: block; width: 100%; height: 100%; object-fit: cover; object-position: center 27%; transition: transform .65s ease; }
.portrait-frame:hover img { transform: scale(1.035); }
.floating-card { position: absolute; z-index: 2; bottom: 42px; left: -18px; display: flex; align-items: center; gap: 12px; padding: 15px 17px; background: #f4f1e8; color: #101828; border-radius: 7px; box-shadow: 0 18px 55px #0005; }
.floating-icon { color: var(--blue); }
.floating-card strong,.floating-card small { display: block; }
.floating-card strong { font: 800 13px "Manrope",sans-serif; }
.floating-card small { margin-top: 4px; color: #596477; font-size: 10px; }
.visual-index { position: absolute; right: 0; bottom: 16px; color: var(--muted); font-size: 9px; letter-spacing: 2px; }
.scroll-indicator { position: absolute; left: 0; bottom: 28px; display: flex; align-items: center; gap: 10px; color: var(--muted); font-size: 9px; letter-spacing: 1.5px; }
.scroll-indicator span { width: 22px; height: 1px; background: var(--lime); }

.section-block { padding-top: 110px; }
.section-heading { display: flex; align-items: flex-start; gap: 17px; margin-bottom: 40px; }
.section-number { display: grid; place-items: center; flex: 0 0 39px; height: 39px; border: 1px solid #49628a; border-radius: 50%; color: var(--lime); font: 600 12px "Manrope",sans-serif; }
.section-heading-copy .eyebrow { display: block; margin: 2px 0 9px; }
.section-heading h2,.interests-heading h2 { margin: 0; color: var(--text); font: 800 clamp(29px,3.5vw,44px)/1.12 "Manrope",sans-serif; letter-spacing: -.055em; }
.section-heading-copy > p { max-width: 650px; margin-top: 13px; color: var(--muted); font-size: 13px; line-height: 1.8; }
.about-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 64px; align-items: center; }
.about-copy { color: var(--muted); font-size: 14px; line-height: 1.95; }
.about-copy p + p { margin-top: 17px; }
.about-copy p:first-child { color: #e8edf6; font: 600 19px/1.65 "Manrope",sans-serif; }
.about-facts { display: grid; grid-template-columns: repeat(2,1fr); gap: 12px; }
.fact-card,.experience-card,.skill-card,.education-card,.commitment-card { background: linear-gradient(145deg,rgba(20,32,53,.92),rgba(12,20,35,.94)); border: 1px solid var(--line); border-radius: 10px; }
.fact-card { min-height: 132px; padding: 19px; }
.fact-card svg { color: var(--lime); width: 21px; margin-bottom: 15px; }
.fact-card span { display: block; color: var(--muted); font-size: 9px; letter-spacing: 1.3px; }
.fact-card strong { display: block; margin-top: 8px; font-size: 12px; }

.experience-list { position: relative; display: grid; gap: 17px; }
.experience-list::before { content: ""; position: absolute; left: 166px; top: 12px; bottom: 30px; width: 1px; background: linear-gradient(var(--blue),var(--lime),transparent); }
.experience-row { display: grid; grid-template-columns: 145px 1fr; gap: 45px; align-items: start; }
.experience-period { position: relative; padding-top: 25px; color: var(--muted); font-size: 10px; line-height: 1.7; letter-spacing: .7px; }
.experience-period i { position: absolute; right: -51px; top: 28px; width: 9px; height: 9px; border-radius: 50%; background: var(--blue); border: 2px solid #9fc0ff; box-shadow: 0 0 14px #2563eb88; }
.experience-card { position: relative; padding: 27px 30px; transition: border-color .25s, transform .25s; }
.experience-card:hover,.skill-card:hover,.education-card:hover,.commitment-card:hover { border-color: #6688bd; transform: translateY(-4px); }
.experience-topline { display: flex; justify-content: space-between; }
.card-index { color: #60718c; font: 700 20px "Manrope",sans-serif; }
.experience-company { margin-top: 10px; color: var(--lime); font-size: 12px; font-weight: 700; }
.experience-card h3 { margin: 7px 0 8px; font: 700 17px/1.5 "Manrope",sans-serif; }
.experience-description { color: var(--muted); font-size: 12px; line-height: 1.8; }
.experience-card ul { margin: 14px 0 0; padding-left: 17px; color: var(--muted); font-size: 12px; line-height: 1.95; }

.projects-section { position: relative; }
.projects-grid { display: grid; grid-template-columns: repeat(6,1fr); gap: 14px; }
.project-card { grid-column: span 2; position: relative; min-height: 355px; display: flex; flex-direction: column; padding: 23px; overflow: hidden; border-radius: 10px; border: 1px solid var(--line); transition: transform .25s,border-color .25s; }
.project-card:nth-child(1),.project-card:nth-child(2) { grid-column: span 3; min-height: 375px; }
.project-card:hover { transform: translateY(-5px); border-color: rgba(163,230,53,.6); }
.project-blue { background: linear-gradient(145deg,#173b83,#101a30 72%); }
.project-lime { background: linear-gradient(145deg,#d8f99a,#f2f1e7 80%); color: #101828; }
.project-cream { background: linear-gradient(145deg,#f4f1e8,#d8e0ed); color: #101828; }
.project-violet { background: linear-gradient(145deg,#3d3478,#15182d 80%); }
.project-dark { background: linear-gradient(145deg,#26364c,#101725 80%); }
.project-top { display: flex; justify-content: space-between; align-items: center; gap: 10px; }
.project-type { font-size: 9px; font-weight: 800; letter-spacing: 1.2px; opacity: .8; }
.project-number { font: 800 17px "Manrope",sans-serif; opacity: .55; }
.project-symbol { display: grid; place-items: center; width: 46px; height: 46px; margin-top: 35px; border: 1px solid currentColor; border-radius: 50%; opacity: .9; }
.project-category { margin: 21px 0 6px; font-size: 10px; font-weight: 700; opacity: .72; }
.project-card h3 { margin: 0; font: 800 clamp(22px,2.6vw,31px)/1.2 "Manrope",sans-serif; letter-spacing: -.045em; }
.project-description { max-width: 510px; margin: 12px 0 18px; font-size: 12px; line-height: 1.8; opacity: .78; }
.project-tags { display: flex; flex-wrap: wrap; gap: 6px; margin-top: auto; padding-right: 25px; }
.project-tags span { padding: 6px 8px; border: 1px solid currentColor; border-radius: 4px; font-size: 9px; opacity: .75; }
.project-arrow { position: absolute; right: 22px; bottom: 22px; display: grid; place-items: center; width: 32px; height: 32px; border: 1px solid currentColor; border-radius: 50%; }
.projects-note { margin-top: 15px; color: var(--muted); font-size: 10px; }

.skills-grid { display: grid; grid-template-columns: repeat(2,1fr); gap: 14px; }
.skill-card { position: relative; min-height: 205px; padding: 25px; transition: .25s; }
.skill-icon { display: grid; place-items: center; width: 42px; height: 42px; border-radius: 10px; color: var(--lime); background: rgba(163,230,53,.08); }
.skill-card h3 { margin: 17px 0 13px; font: 700 16px "Manrope",sans-serif; }
.skill-tags { display: flex; flex-wrap: wrap; gap: 7px; padding-right: 18px; }
.skill-tags span { padding: 6px 9px; border: 1px solid var(--line); border-radius: 5px; color: var(--muted); font-size: 10px; }
.skill-corner { position: absolute; top: 25px; right: 23px; color: #8ba0c1; }
.language-strip { display: flex; align-items: center; gap: 22px; margin-top: 16px; padding: 18px 22px; border: 1px solid var(--line); border-radius: 9px; background: rgba(16,26,43,.42); }
.language-strip p { color: var(--muted); font-size: 12px; }
.language-strip p strong { color: var(--text); }
.language-strip p i { display: inline-block; width: 4px; height: 4px; margin: 0 12px 2px; border-radius: 50%; background: var(--lime); }
.education-grid { display: grid; grid-template-columns: repeat(2,1fr); gap: 13px; }
.education-card { position: relative; min-height: 174px; padding: 23px; transition: .25s; }
.education-period { display: block; margin-bottom: 20px; color: var(--lime); font-size: 10px; letter-spacing: 1px; }
.education-card > svg { color: #60a5fa; }
.education-card h3 { margin: 12px 0 8px; font: 700 14px/1.55 "Manrope",sans-serif; }
.education-card p { color: var(--muted); font-size: 11px; line-height: 1.7; }
.education-current { border-color: rgba(163,230,53,.36); }
.current-label { position: absolute; top: 19px; right: 18px; color: var(--lime); font-size: 9px; letter-spacing: 1px; text-transform: uppercase; }
.commitments-grid { display: grid; grid-template-columns: repeat(3,1fr); gap: 13px; }
.commitment-card { min-height: 190px; padding: 23px; transition: .25s; }
.commitment-card > svg { color: var(--lime); margin-bottom: 19px; }
.commitment-card .eyebrow { display: block; font-size: 9px; letter-spacing: 1.2px; }
.commitment-card h3 { margin: 9px 0; font: 700 15px/1.5 "Manrope",sans-serif; }
.commitment-card p { color: var(--muted); font-size: 11px; line-height: 1.7; }
.interests-section { padding-top: 90px; }
.interests-heading { margin-bottom: 24px; }
.interests-heading .eyebrow { display: block; margin-bottom: 8px; }
.interests-heading h2 { font-size: 25px; }
.interests-row { display: flex; flex-wrap: wrap; gap: 10px; }
.interest-chip { display: flex; align-items: center; gap: 12px; padding: 14px 17px; border: 1px solid var(--line); border-radius: 7px; color: #dbe5f3; background: rgba(16,26,43,.5); font-size: 11px; }
.interest-chip span { color: var(--lime); font-size: 9px; }

.contact-section { position: relative; padding-top: 115px; padding-bottom: 105px; margin-top: 35px; }
.contact-glow { position: absolute; inset: 10% 0; z-index: -1; background: radial-gradient(ellipse at 75% 45%,rgba(37,99,235,.13),transparent 58%); pointer-events: none; }
.contact-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 70px; }
.contact-lead { max-width: 480px; color: var(--text); font: 600 22px/1.55 "Manrope",sans-serif; }
.contact-description { max-width: 430px; margin: 13px 0 22px; color: var(--muted); font-size: 13px; line-height: 1.85; }
.contact-details { display: grid; gap: 10px; }
.contact-details > * { display: flex; align-items: center; gap: 14px; padding: 17px; border: 1px solid var(--line); border-radius: 8px; background: rgba(16,26,43,.55); }
.contact-details > * > svg:first-child { color: var(--lime); }
.contact-details span { display: block; color: var(--text); font-size: 12px; }
.contact-details small { display: block; margin-bottom: 5px; color: var(--muted); font-size: 9px; letter-spacing: 1.2px; }
.contact-details > * > svg:last-child { margin-left: auto; color: var(--muted); }
.footer { min-height: 88px; display: flex; align-items: center; justify-content: space-between; gap: 20px; border-top: 1px solid var(--line); }
.footer p,.back-top { color: var(--muted); font-size: 9px; letter-spacing: 1.2px; }
.footer p span { color: var(--lime); padding-inline: 5px; }
.back-top { display: inline-flex; align-items: center; gap: 8px; }
.back-top:hover { color: var(--lime); }

@media (max-width: 1050px) {
  .navbar { gap: 16px; padding-inline: 24px; }
  .nav-links { gap: 12px; }
  .nav-links a { font-size: 11px; }
  .hero { grid-template-columns: 1fr .85fr; }
  .hero h1 { font-size: clamp(48px,6.5vw,72px); }
  .portrait-frame { width: min(100%,340px); height: 430px; }
  .about-grid { gap: 30px; }
}
@media (max-width: 760px) {
  .section-wrap { width: calc(100% - 38px); }
  .navbar { min-height: 68px; display: flex; padding-inline: 19px; gap: 10px; }
  .nav-links { display: none; position: absolute; top: 67px; left: 0; right: 0; padding: 13px 20px 18px; background: rgba(11,16,32,.98); border-bottom: 1px solid var(--line); flex-direction: column; align-items: stretch; gap: 0; }
  .nav-links.is-open { display: flex; }
  .nav-links a { padding: 14px 7px; border-bottom: 1px solid var(--line); font-size: 13px; }
  .nav-actions { margin-left: auto; }
  .nav-cta { padding: 10px 11px; font-size: 10px; }
  .menu-toggle { display: inline-flex; }
  .hero { min-height: auto; grid-template-columns: 1fr; padding-top: 58px; padding-bottom: 82px; }
  .hero h1 { font-size: clamp(48px,11vw,72px); }
  .hero-role { font-size: 16px; }
  .hero-description { font-size: 13px; }
  .hero-actions { gap: 8px; }
  .button { min-height: 44px; padding-inline: 13px; font-size: 11px; }
  .hero-location { flex-wrap: wrap; line-height: 1.6; }
  .hero-visual { min-height: 440px; margin-top: 26px; }
  .portrait-frame { width: min(100%,330px); height: 400px; }
  .floating-card { left: 0; bottom: 28px; }
  .visual-index { bottom: 4px; }
  .scroll-indicator { bottom: 18px; font-size: 8px; }
  .section-block { padding-top: 78px; }
  .section-heading { gap: 12px; margin-bottom: 28px; }
  .section-number { flex-basis: 34px; height: 34px; }
  .section-heading h2 { font-size: 28px; }
  .about-grid,.contact-grid { grid-template-columns: 1fr; gap: 25px; }
  .about-facts { gap: 9px; }
  .fact-card { padding: 15px; min-height: 118px; }
  .experience-list::before { left: 4px; }
  .experience-row { grid-template-columns: 1fr; gap: 9px; padding-left: 24px; }
  .experience-period { padding-top: 0; }
  .experience-period i { left: -23px; right: auto; top: 3px; }
  .experience-card { padding: 21px 18px; }
  .experience-card h3 { font-size: 15px; }
  .projects-grid { grid-template-columns: 1fr 1fr; }
  .project-card,.project-card:nth-child(1),.project-card:nth-child(2) { grid-column: span 1; min-height: 390px; padding: 18px; }
  .project-card h3 { font-size: 23px; }
  .project-symbol { margin-top: 25px; }
  .skills-grid,.education-grid { grid-template-columns: 1fr; }
  .language-strip { align-items: flex-start; flex-direction: column; gap: 9px; }
  .skill-card { min-height: 0; }
  .commitments-grid { grid-template-columns: repeat(2,1fr); }
  .commitment-card { min-height: 180px; padding: 18px; }
  .interests-section { padding-top: 70px; }
  .interest-chip { flex: 1 1 calc(50% - 10px); padding: 12px; }
  .contact-section { padding-top: 78px; padding-bottom: 70px; }
  .footer { min-height: 100px; padding-block: 20px; flex-wrap: wrap; }
  .footer p { order: 3; width: 100%; }
}
@media (max-width: 430px) {
  .nav-cta { display: none; }
  .hero h1 { font-size: 46px; }
  .hero-actions .button { width: 100%; }
  .hero-visual { min-height: 395px; }
  .portrait-frame { height: 355px; width: 275px; }
  .floating-card { left: -3px; bottom: 19px; padding: 12px; }
  .projects-grid { grid-template-columns: 1fr; }
  .project-card,.project-card:nth-child(1),.project-card:nth-child(2) { min-height: 340px; }
  .commitments-grid { grid-template-columns: 1fr; }
  .interest-chip { flex-basis: 100%; }
}
@media (prefers-reduced-motion: reduce) {
  *,*::before,*::after { scroll-behavior: auto !important; animation-duration: .01ms !important; animation-iteration-count: 1 !important; transition-duration: .01ms !important; }
}
'@ | Set-Content .\src\styles\global.css -Encoding utf8

Write-Host "`nRefonte SEEX appliquée. Sauvegarde créée dans : $backup" -ForegroundColor Green
Write-Host "Lance ensuite : npm run dev" -ForegroundColor Cyan
