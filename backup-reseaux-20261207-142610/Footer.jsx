import { ArrowUp } from "lucide-react";
export default function Footer() {
  return (
    <footer className="footer section-wrap">
      <a className="brand" href="#home">CST<span>.</span></a>
      <p>CHEIKH SADIBOU THIAM <span>·</span> PORTFOLIO</p>
      <a className="back-top" href="#home">RETOUR EN HAUT <ArrowUp size={14}/></a>
    </footer>
  );
}
