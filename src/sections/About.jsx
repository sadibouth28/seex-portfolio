import { GraduationCap, MapPin, Target, Users } from "lucide-react";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

const facts = [
  { icon: MapPin, label: "LOCALISATION", value: "Thiès, Sénégal" },
  { icon: GraduationCap, label: "FORMATION", value: "Master 2 en cours" },
  { icon: Target, label: "DOMAINES", value: "Marketing & management" },
  { icon: Users, label: "ENGAGEMENT", value: "Leadership & volontariat" }
];

export default function About() {
  return (
    <section className="section-wrap section-block" id="about">
      <SectionHeading number="01" eyebrow="QUI SUIS-JE ?" title="Un profil entre stratégie et action." intro="Comprendre les enjeux. Structurer les idées. Contribuer aux projets."/>
      <div className="about-grid">
        <Reveal className="about-copy">
          <p>Étudiant en Master 2 Management des Organisations à l’Université Amadou Mahtar Mbow, j’ai construit mon parcours autour du marketing, de la communication digitale, du développement commercial et du management.</p>
          <p>Mes expériences en entreprise et mes engagements associatifs et citoyens m’ont amené à travailler sur des sujets variés : stratégie digitale, animation de communautés, coordination d’équipes et organisation opérationnelle.</p>
          <p>Je souhaite mettre ces compétences au service de projets structurés, d’organisations ambitieuses et d’équipes qui cherchent à créer de la valeur.</p>
        </Reveal>
        <div className="about-facts">
          {facts.map(({icon: Icon, label, value}, i) => <Reveal delay={i*.06} key={label} className="fact-card"><Icon/><span>{label}</span><strong>{value}</strong></Reveal>)}
        </div>
      </div>
    </section>
  );
}
