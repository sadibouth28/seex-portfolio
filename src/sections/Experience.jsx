import { ArrowUpRight } from "lucide-react";
import { experiences } from "../data/portfolio";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

export default function Experience() {
  return (
    <section className="section-wrap section-block" id="experience">
      <SectionHeading number="02" eyebrow="MON PARCOURS SUR LE TERRAIN" title="Des expériences, des responsabilités." intro="Des missions en marketing, communication et coordination opérationnelle."/>
      <div className="experience-list">
        {experiences.map((item, i) => <Reveal key={item.organization} delay={i*.07} className="experience-row">
          <div className="experience-period"><span>{item.period}</span><i/></div>
          <article className="experience-card">
            <div className="experience-topline"><span className="eyebrow">{item.category}</span><span className="card-index">0{i+1}</span></div>
            <p className="experience-company">{item.organization}</p>
            <h3>{item.role}</h3>
            <p className="experience-description">{item.description}</p>
            <ul>{item.missions.map(task => <li key={task}>{task}</li>)}</ul>
          </article>
        </Reveal>)}
      </div>
    </section>
  );
}
