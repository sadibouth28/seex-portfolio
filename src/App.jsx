import Navbar from "./components/Navbar";
import Footer from "./components/Footer";
import Preloader from "./components/Preloader";
import InteractionLayer from "./components/InteractionLayer";
import Hero from "./sections/Hero";
import About from "./sections/About";
import Experience from "./sections/Experience";
import Projects from "./sections/Projects";
import Visuals from "./sections/Visuals";
import Skills from "./sections/Skills";
import Education from "./sections/Education";
import Commitments from "./sections/Commitments";
import Contact from "./sections/Contact";

export default function App() {
  return (
    <div className="site-shell">
      <Preloader />
      <InteractionLayer />
      <Navbar />
      <main>
        <Hero /><About /><Experience /><Projects /><Visuals /><Skills /><Education /><Commitments /><Contact />
      </main>
      <Footer />
    </div>
  );
}
