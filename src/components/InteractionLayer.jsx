
import { useEffect } from "react";
import { motion, useMotionValue, useReducedMotion } from "framer-motion";

export default function InteractionLayer() {
  const progress = useMotionValue(0);

  const cursorX = useMotionValue(-100);
  const cursorY = useMotionValue(-100);
  const cursorOpacity = useMotionValue(0);

  const reduce = useReducedMotion();

  useEffect(() => {
    const update = () => {
      const max =
        document.documentElement.scrollHeight - window.innerHeight;

      progress.set(max > 0 ? window.scrollY / max : 0);
    };

    update();

    window.addEventListener("scroll", update, { passive: true });
    window.addEventListener("resize", update);

    return () => {
      window.removeEventListener("scroll", update);
      window.removeEventListener("resize", update);
    };
  }, [progress]);

  useEffect(() => {
    if (reduce || window.matchMedia("(pointer: coarse)").matches) return;

    const move = (event) => {
      cursorX.set(event.clientX);
      cursorY.set(event.clientY);
      cursorOpacity.set(1);
    };

    const hide = () => cursorOpacity.set(0);

    const down = () => document.body.classList.add("cursor-pressed");
    const up = () => document.body.classList.remove("cursor-pressed");

    const enter = (event) => {
      if (event.target.closest("a, button, [role='button']")) {
        document.body.classList.add("cursor-hover");
      }
    };

    const leave = (event) => {
      if (event.target.closest("a, button, [role='button']")) {
        document.body.classList.remove("cursor-hover");
      }
    };

    window.addEventListener("pointermove", move, { passive: true });
    window.addEventListener("blur", hide);
    document.addEventListener("mouseleave", hide);
    window.addEventListener("pointerdown", down);
    window.addEventListener("pointerup", up);

    document.addEventListener("pointerover", enter);
    document.addEventListener("pointerout", leave);

    return () => {
      window.removeEventListener("pointermove", move);
      window.removeEventListener("blur", hide);
      document.removeEventListener("mouseleave", hide);
      window.removeEventListener("pointerdown", down);
      window.removeEventListener("pointerup", up);

      document.removeEventListener("pointerover", enter);
      document.removeEventListener("pointerout", leave);

      document.body.classList.remove("cursor-hover", "cursor-pressed");
    };
  }, [reduce, cursorX, cursorY, cursorOpacity]);

  return (
    <>
      <motion.div
        className="scroll-progress"
        style={{ scaleX: progress }}
        aria-hidden="true"
      />

      {!reduce && !(
        typeof window !== "undefined" &&
        window.matchMedia("(pointer: coarse)").matches
      ) && (
        <motion.div
          className="custom-cursor"
          style={{
            x: cursorX,
            y: cursorY,
            opacity: cursorOpacity,
          }}
          aria-hidden="true"
        />
      )}
    </>
  );
}
