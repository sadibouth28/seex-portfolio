import { AnimatePresence, motion } from "framer-motion";
import { useEffect, useState } from "react";
import { ArrowDown, ArrowUpRight, Download, MapPin, Sparkles } from "lucide-react";
import heroImage from "../assets/portrait-cheikh.jpeg";
export default function Hero() {
  const words = ["stratégie", "marketing", "branding", "performance"];
  const [wordIndex, setWordIndex] = useState(0);
  useEffect(() => {
    const timer = window.setInterval(() => setWordIndex(index => (index + 1) % words.length), 2400);
    return () => window.clearInterval(timer);
  }, []);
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
            Je transforme les idées en <span className="hero-changing-word"><AnimatePresence mode="wait"><motion.strong key={words[wordIndex]} initial={{ opacity: 0, y: 12 }} animate={{ opacity: 1, y: 0 }} exit={{ opacity: 0, y: -12 }} transition={{ duration: .28 }}>{words[wordIndex]}</motion.strong></AnimatePresence></span>, et les actions en impact.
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

