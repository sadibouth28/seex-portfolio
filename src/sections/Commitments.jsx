import { commitments, interests } from "../data/portfolio";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

export default function Commitments() {
  return (
    <>
      <section className="section-wrap section-block" id="commitments">
        <SectionHeading number="05" eyebrow="ENGAGEMENT & LEADERSHIP" title="S’impliquer au-delà du cadre professionnel." intro="Des responsabilités associatives et des engagements citoyens qui complètent mon parcours."/>
        <div className="commitments-grid">
          {commitments.map(({icon: Icon, title, organization, detail}, i) => <Reveal key={title} delay={i*.06} className="commitment-card">
            <Icon size={24}/>
            <span className="eyebrow">{detail}</span>
            <h3>{title}</h3>
            <p>{organization}</p>
          </Reveal>)}
        </div>
      </section>
      <section className="section-wrap interests-section">
        <div className="interests-heading"><span className="eyebrow">AU-DELÀ DU PROFESSIONNEL</span><h2>Centres d’intérêt</h2></div>
        <div className="interests-row">{interests.map((interest, i) => <Reveal key={interest} delay={i*.04} className="interest-chip"><span>0{i+1}</span>{interest}</Reveal>)}</div>
      </section>
    </>
  );
}
