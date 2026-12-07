import { ArrowUp, Users, Camera, Briefcase, Music2 } from "lucide-react";

const socialLinks = [
  {
    name: "Users",
    icon: Users,
    url: "https://www.facebook.com/share/18jX9vmTb6/?mibextid=wwXIfr"
  },
  {
    name: "Camera",
    icon: Camera,
    url: "https://www.instagram.com/seex_marketing/"
  },
  {
    name: "TikTok",
    icon: Music2,
    url: "https://www.tiktok.com/@seex_marketing"
  },
  {
    name: "LinkedIn",
    icon: Briefcase,
    url: "https://www.linkedin.com/in/cheikh-sadibou-thiam-6b33a02a0/"
  }
];

export default function Footer() {
  return (
    <footer className="footer section-wrap">
      <a className="brand" href="#home">CST<span>.</span></a>

      <p>CHEIKH SADIBOU THIAM <span>·</span> PORTFOLIO</p>

      <div className="footer-socials">
        {socialLinks.map(({ name, icon: Icon, url }) => (
          <a
            key={name}
            href={url}
            target="_blank"
            rel="noopener noreferrer"
            aria-label={name}
            title={name}
          >
            <Icon size={18} />
          </a>
        ))}
      </div>

      <a className="back-top" href="#home">
        RETOUR EN HAUT <ArrowUp size={14} />
      </a>
    </footer>
  );
}


