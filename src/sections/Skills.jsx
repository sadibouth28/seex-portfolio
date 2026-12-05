import { ArrowUpRight } from "lucide-react";
import { skillGroups } from "../data/portfolio";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

export default function Skills() {
  return (
    <section className="section-wrap section-block" id="skills">
      <SectionHeading
        number="03"
        eyebrow="DOMAINES DE COMPÉTENCE"
        title="Des compétences complémentaires."
        intro="Un socle qui associe réflexion stratégique, exécution opérationnelle et maîtrise des outils numériques."
      />

      <div className="skills-grid">
        {skillGroups.map(({ icon: Icon, title, skills }, i) => (
          <Reveal key={title} delay={i * .06} className="skill-card">
            <div className="skill-icon"><Icon size={22} /></div>
            <h3>{title}</h3>
            <div className="skill-tags">
              {skills.map(skill => <span key={skill}>{skill}</span>)}
            </div>
            <ArrowUpRight className="skill-corner" size={17} />
          </Reveal>
        ))}
      </div>

      <div className="languages-block">
        <div className="languages-heading">
          <span className="eyebrow">LANGUES</span>
          <h3>Communiquer sans frontières.</h3>
        </div>

        <div className="languages-grid">
          <Reveal className="language-card" delay={.05}>
            <div className="language-card-top">
              <span className="language-index">01</span>
              <span className="language-level">Maîtrise professionnelle</span>
            </div>
            <h4>Français</h4>
            <div className="language-indicator">
              <span className="language-indicator-fill french"></span>
            </div>
            <p>Professionnel</p>
          </Reveal>

          <Reveal className="language-card" delay={.12}>
            <div className="language-card-top">
              <span className="language-index">02</span>
              <span className="language-level">Maîtrise courante</span>
            </div>
            <h4>Anglais</h4>
            <div className="language-indicator">
              <span className="language-indicator-fill english"></span>
            </div>
            <p>Courant</p>
          </Reveal>
        </div>
      </div>
    </section>
  );
}
