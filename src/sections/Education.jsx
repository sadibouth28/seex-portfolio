import { GraduationCap } from "lucide-react";
import { education } from "../data/portfolio";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

export default function Education() {
  return (
    <section className="section-wrap section-block" id="education">
      <SectionHeading number="04" eyebrow="PARCOURS ACADÉMIQUE" title="Apprendre et approfondir."/>
      <div className="education-grid">
        {education.map((item, i) => <Reveal key={item.title} delay={i*.05} className={`education-card ${item.status ? "education-current" : ""}`}>
          <span className="education-period">{item.period}</span>
          <GraduationCap size={22}/>
          <h3>{item.title}</h3>
          <p>{item.school}</p>
          {item.status && <span className="current-label">{item.status}</span>}
        </Reveal>)}
      </div>
    </section>
  );
}
