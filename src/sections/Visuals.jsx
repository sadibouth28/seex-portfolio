import { useEffect, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { X, ArrowUpRight, ChevronLeft, ChevronRight } from "lucide-react";
import SectionHeading from "../components/SectionHeading";
import Reveal from "../components/Reveal";

const creations = [
  { image: "/creations/passkoncours-mobile.webp", title: "Pass’Koncours.AI" },
  { image: "/creations/tabax-gui-construction.webp", title: "Tabax Gui | Construction" },
  { image: "/creations/tabax-gui-decoration.webp", title: "Tabax Gui | Décoration" },
  { image: "/creations/art-oratoire-affiche.webp", title: "Art oratoire | Affiche" },
  { image: "/creations/tabax-gui-message.webp", title: "Tabax Gui | Communication" },
  { image: "/creations/art-oratoire-portrait.webp", title: "Art oratoire | Portrait" }
];

export default function Visuals() {
  const [selectedIndex, setSelectedIndex] = useState(null);
  const selected = selectedIndex === null ? null : creations[selectedIndex];
  const close = () => setSelectedIndex(null);
  const previous = () => setSelectedIndex(index => (index - 1 + creations.length) % creations.length);
  const next = () => setSelectedIndex(index => (index + 1) % creations.length);

  useEffect(() => {
    if (selectedIndex === null) return;
    const oldOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = event => {
      if (event.key === "Escape") close();
      if (event.key === "ArrowLeft") previous();
      if (event.key === "ArrowRight") next();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => { document.body.style.overflow = oldOverflow; window.removeEventListener("keydown", onKeyDown); };
  }, [selectedIndex]);

  return (
    <section className="section-wrap section-block seex-gallery" id="creations">
      <SectionHeading number="04" eyebrow="SÉLECTION CRÉATIVE" title="Des idées qui prennent forme." intro="Quelques réalisations en design graphique et communication digitale." />
      <div className="seex-gallery-grid">
        {creations.map((item, index) => (
          <Reveal key={item.image} delay={index * 0.05} className="seex-gallery-item">
            <motion.button className="seex-gallery-button" type="button" onClick={() => setSelectedIndex(index)} aria-label={`Agrandir : ${item.title}`} whileHover={{ y: -5 }} whileTap={{ scale: .985 }}>
              <img src={item.image} alt={item.title} loading="lazy" />
              <span className="seex-gallery-overlay"><span>{item.title}</span><ArrowUpRight size={20} /></span>
            </motion.button>
          </Reveal>
        ))}
      </div>
      <AnimatePresence>
        {selected && <motion.div className="seex-lightbox" initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }} onMouseDown={event => { if (event.target === event.currentTarget) close(); }} role="dialog" aria-modal="true" aria-label={`Visionneuse : ${selected.title}`}>
          <button className="seex-lightbox-close" type="button" onClick={close} aria-label="Fermer"><X size={25} /></button>
          <button className="seex-lightbox-nav previous" type="button" onClick={previous} aria-label="Création précédente"><ChevronLeft size={27} /></button>
          <motion.img key={selected.image} src={selected.image} alt={selected.title} initial={{ opacity: 0, scale: .97 }} animate={{ opacity: 1, scale: 1 }} transition={{ duration: .22 }} />
          <button className="seex-lightbox-nav next" type="button" onClick={next} aria-label="Création suivante"><ChevronRight size={27} /></button>
          <p>{selected.title}<span>{String(selectedIndex + 1).padStart(2, "0")} / {String(creations.length).padStart(2, "0")}</span></p>
        </motion.div>}
      </AnimatePresence>
    </section>
  );
}
