import { useEffect, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";

export default function Preloader() {
  const [visible, setVisible] = useState(true);

  useEffect(() => {
    let fallback;
    let minimum;
    let loaded = document.readyState === "complete";
    const finish = () => {
      loaded = true;
      clearTimeout(fallback);
      minimum = setTimeout(() => setVisible(false), 350);
    };
    if (loaded) finish();
    else {
      window.addEventListener("load", finish, { once: true });
      fallback = setTimeout(() => setVisible(false), 3500);
    }
    return () => {
      window.removeEventListener("load", finish);
      clearTimeout(fallback);
      clearTimeout(minimum);
    };
  }, []);

  return (
    <AnimatePresence>
      {visible && (
        <motion.div className="seex-preloader" initial={{ opacity: 1 }} exit={{ opacity: 0 }} transition={{ duration: .55, ease: "easeInOut" }} aria-label="Chargement du portfolio SEEX" role="status">
          <div className="preloader-lockup">
            <div className="preloader-orbit" aria-hidden="true"><span /></div>
            <motion.span className="preloader-name" initial={{ opacity: 0, y: 8 }} animate={{ opacity: 1, y: 0 }} transition={{ duration: .6 }}>SEEX</motion.span>
          </div>
          <p className="preloader-tagline">VOIR. COMPRENDRE. IMPACTER.</p>
          <span className="preloader-caption">Chargement de l’expérience</span>
        </motion.div>
      )}
    </AnimatePresence>
  );
}
