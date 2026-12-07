import { ArrowUpRight, Mail, MapPin, Phone, Users, Camera, Briefcase, Music2 } from "lucide-react";

import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

const socialLinks = [
  {
    name: "Users",
    description: "Mon espace communautaire",
    icon: Users,
    url: "https://www.facebook.com/share/18jX9vmTb6/?mibextid=wwXIfr"
  },
  {
    name: "Camera",
    description: "@seex_marketing",
    icon: Camera,
    url: "https://www.instagram.com/seex_marketing/"
  },
  {
    name: "TikTok",
    description: "@seex_marketing",
    icon: Music2,
    url: "https://www.tiktok.com/@seex_marketing"
  },
  {
    name: "LinkedIn",
    description: "Cheikh Sadibou Thiam",
    icon: Briefcase,
    url: "https://www.linkedin.com/in/cheikh-sadibou-thiam-6b33a02a0/"
  }
];

export default function Contact() {
  return (
    <section className="contact-section section-wrap" id="contact">
      <div className="contact-glow" />

      <SectionHeading
        number="06"
        eyebrow="CRÉONS DE LA VALEUR"
        title="Parlons de votre prochain projet."
      />

      <div className="social-presence">
        <div className="social-heading">
          <span className="eyebrow">PRÉSENCE DIGITALE</span>
          <h3>Retrouvons-nous en ligne.</h3>
          <p>
            Mes contenus, mes réflexions et mon univers professionnel
            à travers différentes plateformes.
          </p>
        </div>

        <div className="social-grid">
          {socialLinks.map(({ name, description, icon: Icon, url }, index) => (
            <Reveal key={name} delay={index * 0.06}>
              <a
                className="social-card"
                href={url}
                target="_blank"
                rel="noopener noreferrer"
                aria-label={`Découvrir mon profil ${name}`}
              >
                <div className="social-card-icon">
                  <Icon size={23} strokeWidth={1.7} />
                </div>

                <div className="social-card-info">
                  <h4>{name}</h4>
                  <span>{description}</span>
                </div>

                <ArrowUpRight className="social-card-arrow" size={19} />
              </a>
            </Reveal>
          ))}
        </div>
      </div>

      <div className="contact-grid">
        <Reveal>
          <p className="contact-lead">
            Une opportunité, une collaboration ou un projet à développer ?
          </p>
          <p className="contact-description">
            Je reste ouvert aux échanges professionnels, aux opportunités
            et aux collaborations.
          </p>
          <a
            className="button button-primary"
            href="mailto:cheikhsadibouthiam7@gmail.com"
          >
            Envoyer un email <ArrowUpRight size={16} />
          </a>
        </Reveal>

        <div className="contact-details">
          <a href="mailto:cheikhsadibouthiam7@gmail.com">
            <Mail />
            <span>
              <small>EMAIL</small>
              cheikhsadibouthiam7@gmail.com
            </span>
            <ArrowUpRight />
          </a>

          <a href="tel:+221784801194">
            <Phone />
            <span>
              <small>TÉLÉPHONE</small>
              +221 78 480 11 94
            </span>
            <ArrowUpRight />
          </a>

          <div>
            <MapPin />
            <span>
              <small>LOCALISATION</small>
              Thiès, Sénégal
            </span>
          </div>
        </div>
      </div>
    </section>
  );
}


