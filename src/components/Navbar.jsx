import { useEffect, useState } from "react";
import { ArrowUpRight, Menu, X, Sun, Moon } from "lucide-react";

const links = [
  ["Profil", "about"], ["Expériences", "experience"], ["Projets", "projects"],
  ["Créations", "creations"], ["Compétences", "skills"], ["Formation", "education"]
];

export default function Navbar() {
  const [open, setOpen] = useState(false);
  const [active, setActive] = useState("about");
  const [theme, setTheme] = useState(() => localStorage.getItem("seex-theme") || "dark");

  useEffect(() => {
    document.documentElement.setAttribute("data-theme", theme);
    localStorage.setItem("seex-theme", theme);
  }, [theme]);

  useEffect(() => {
    const sections = links.map(([, id]) => document.getElementById(id)).filter(Boolean);
    const observer = new IntersectionObserver(entries => {
      const visible = entries.filter(entry => entry.isIntersecting).sort((a, b) => b.intersectionRatio - a.intersectionRatio);
      if (visible[0]) setActive(visible[0].target.id);
    }, { rootMargin: "-22% 0px -58% 0px", threshold: [0, .15, .35, .6] });
    sections.forEach(section => observer.observe(section));
    return () => observer.disconnect();
  }, []);

  useEffect(() => {
    const closeOnEscape = event => { if (event.key === "Escape") setOpen(false); };
    window.addEventListener("keydown", closeOnEscape);
    return () => window.removeEventListener("keydown", closeOnEscape);
  }, []);

  const toggleTheme = () => setTheme(current => current === "dark" ? "light" : "dark");

  return (
    <header className="navbar">
      <a className="brand" href="#home" aria-label="SEEX — accueil">SEEX<span>®</span></a>
      <nav className={open ? "nav-links is-open" : "nav-links"} aria-label="Navigation principale">
        {links.map(([label, id]) => <a key={id} href={`#${id}`} className={active === id ? "is-active" : ""} aria-current={active === id ? "location" : undefined} onClick={() => setOpen(false)}>{label}</a>)}
      </nav>
      <div className="nav-actions">
        <button className="theme-toggle" type="button" onClick={toggleTheme} aria-label={theme === "dark" ? "Activer le mode clair" : "Activer le mode sombre"} title={theme === "dark" ? "Mode clair" : "Mode sombre"}>
          {theme === "dark" ? <Sun size={18} /> : <Moon size={18} />}<span>{theme === "dark" ? "Clair" : "Sombre"}</span>
        </button>
        <a className="nav-cta" href="#contact">Parlons de votre projet <ArrowUpRight size={15} /></a>
      </div>
      <button className="menu-toggle" type="button" onClick={() => setOpen(!open)} aria-label={open ? "Fermer le menu" : "Ouvrir le menu"} aria-expanded={open}>
        {open ? <X size={21} /> : <Menu size={21} />}
      </button>
    </header>
  );
}
