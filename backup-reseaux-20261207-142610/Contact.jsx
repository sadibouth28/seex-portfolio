import { ArrowUpRight, Mail, MapPin, Phone } from "lucide-react";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

export default function Contact() {
  return (
    <section className="contact-section section-wrap" id="contact">
      <div className="contact-glow"/>
      <SectionHeading number="06" eyebrow="CRÉONS DE LA VALEUR" title="Parlons de votre prochain projet."/>
      <div className="contact-grid">
        <Reveal>
          <p className="contact-lead">Une opportunité, une collaboration ou un projet à développer ?</p>
          <p className="contact-description">Je reste ouvert aux échanges professionnels, aux opportunités et aux collaborations.</p>
          <a className="button button-primary" href="mailto:cheikhsadibouthiam7@gmail.com">Envoyer un email <ArrowUpRight size={16}/></a>
        </Reveal>
        <div className="contact-details">
          <a href="mailto:cheikhsadibouthiam7@gmail.com"><Mail/><span><small>EMAIL</small>cheikhsadibouthiam7@gmail.com</span><ArrowUpRight/></a>
          <a href="tel:+221784801194"><Phone/><span><small>TÉLÉPHONE</small>+221 78 480 11 94</span><ArrowUpRight/></a>
          <div><MapPin/><span><small>LOCALISATION</small>Thiès, Sénégal</span></div>
        </div>
      </div>
    </section>
  );
}
