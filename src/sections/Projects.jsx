import { useEffect, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { ArrowUpRight, BriefcaseBusiness, Layers3, X } from "lucide-react";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

const projects = [
  { number: "01", type: "PROJET PROFESSIONNEL", title: "Pass’Koncours.AI", category: "Marketing digital · EdTech", description: "Contribution au développement commercial et à la visibilité digitale d’une plateforme sénégalaise de préparation aux concours, avec une approche centrée sur l’acquisition, l’engagement et la conversion.", tags: ["Stratégie marketing", "Community management", "Influence", "Suivi des performances"], tone: "project-blue", contribution: "Stratégie de communication, animation des communautés, création de contenus, collaborations avec des créateurs et suivi des indicateurs marketing.", status: "Projet professionnel" },
  { number: "02", type: "PROJET ENTREPRENEURIAL", title: "La Petite Côte Tour", category: "Tourisme · Expérience client", description: "Développement d’un concept de boutique-tourisme valorisant les expériences et les destinations de la Petite Côte au Sénégal.", tags: ["Positionnement", "Expérience touristique", "Communication", "Développement"], tone: "project-lime", contribution: "Travail sur le positionnement de l’offre, la valorisation des destinations et la conception d’expériences touristiques différenciantes.", status: "Projet entrepreneurial" },
  { number: "03", type: "PROJET PERSONNEL", title: "SHEIN Suivi", category: "Application web · E-commerce", description: "Conception d’un outil de suivi de commandes visant à simplifier le parcours entre la validation du panier, le paiement, le suivi et la réception.", tags: ["React", "FastAPI", "Suivi de commande", "Expérience utilisateur"], tone: "project-violet", contribution: "Conception du parcours client et développement d’une interface de suivi connectée à une API, avec un espace d’administration.", status: "Prototype en développement" },
  { number: "04", type: "PROJET PERSONNEL", title: "SimuGest", category: "Application web · Simulation de gestion", description: "Projet de simulation de gestion permettant de travailler sur les décisions et les mécanismes de pilotage d’une entreprise dans un environnement simulé.", tags: ["React", "FastAPI", "Gestion", "Simulation"], tone: "project-dark", contribution: "Développement d’une application de simulation avec une architecture séparant l’interface React et les services du backend FastAPI.", status: "Projet en développement" }
];

export default function Projects() {
  const [selected, setSelected] = useState(null);
  useEffect(() => {
    if (!selected) return;
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const close = event => { if (event.key === "Escape") setSelected(null); };
    window.addEventListener("keydown", close);
    return () => { document.body.style.overflow = previous; window.removeEventListener("keydown", close); };
  }, [selected]);

  return (
    <section className="section-wrap section-block projects-section" id="projects">
      <SectionHeading number="03" eyebrow="SÉLECTION DE RÉALISATIONS" title="Des idées mises en mouvement." intro="Projets professionnels, initiatives entrepreneuriales et expérimentations personnelles : des terrains concrets pour apprendre, concevoir et construire." />
      <div className="projects-grid">
        {projects.map((project, index) => (
          <Reveal key={project.number} delay={index * 0.06} className={`project-card ${project.tone}`}>
            <button type="button" className="project-card-trigger" onClick={() => setSelected(project)} aria-label={`Découvrir le projet ${project.title}`}>
              <span className="project-top"><span className="project-type">{project.type}</span><span className="project-number">{project.number}</span></span>
              <span className="project-symbol">{index < 2 ? <BriefcaseBusiness size={23} /> : <Layers3 size={23} />}</span>
              <span className="project-category">{project.category}</span>
              <span className="project-card-title">{project.title}</span>
              <span className="project-description">{project.description}</span>
              <span className="project-tags">{project.tags.map(tag => <span key={tag}>{tag}</span>)}</span>
              <span className="project-arrow" aria-hidden="true"><ArrowUpRight size={20} /></span>
              <span className="project-discover">Explorer le projet <ArrowUpRight size={14} /></span>
            </button>
          </Reveal>
        ))}
      </div>
      <p className="projects-note">Sélection de projets et d’initiatives. Certains sont en cours de conception ou de développement.</p>
      <AnimatePresence>
        {selected && <motion.div className="project-modal-backdrop" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }} onMouseDown={event => { if (event.target === event.currentTarget) setSelected(null); }}>
          <motion.section className="project-modal" role="dialog" aria-modal="true" aria-labelledby="project-modal-title" initial={{ opacity: 0, y: 24, scale: .98 }} animate={{ opacity: 1, y: 0, scale: 1 }} exit={{ opacity: 0, y: 12, scale: .98 }} transition={{ duration: .25 }}>
            <button className="project-modal-close" type="button" onClick={() => setSelected(null)} aria-label="Fermer la présentation"><X size={21} /></button>
            <span className="eyebrow">{selected.type} · {selected.number}</span>
            <p className="project-modal-category">{selected.category}</p>
            <h3 id="project-modal-title">{selected.title}</h3>
            <p className="project-modal-description">{selected.description}</p>
            <div className="project-modal-detail"><span className="eyebrow">CONTRIBUTION & DÉMARCHE</span><p>{selected.contribution}</p></div>
            <div className="project-modal-footer"><span>{selected.status}</span><div className="project-tags">{selected.tags.map(tag => <span key={tag}>{tag}</span>)}</div></div>
          </motion.section>
        </motion.div>}
      </AnimatePresence>
    </section>
  );
}
