import React, { useState, useEffect } from 'react';
import Layout from './components/Layout';
import SEOHead from './components/SEOHead';
import Home from './pages/Home';
import Services from './pages/Services';
import Booking from './pages/Booking';
import Admin from './pages/Admin';
import About from './pages/About';
import Contact from './pages/Contact';
import FAQ from './pages/FAQ';
import { Language } from './types';

const App: React.FC = () => {
  const [lang, setLang] = useState<Language>('it');
  const [path, setPath] = useState(window.location.hash || '#/');

  useEffect(() => {
    const handleHashChange = () => {
      setPath(window.location.hash || '#/');
    };
    window.addEventListener('hashchange', handleHashChange);
    return () => window.removeEventListener('hashchange', handleHashChange);
  }, []);

  useEffect(() => {
    document.documentElement.lang = lang;
  }, [lang]);

  const renderPage = () => {
    const cleanPath = path.split('?')[0];
    switch (cleanPath) {
      case '#/':
      case '':
        return <Home lang={lang} />;
      case '#/services':
        return <Services lang={lang} />;
      case '#/about':
        return <About lang={lang} />;
      case '#/booking':
        return <Booking lang={lang} />;
      case '#/contact':
        return <Contact lang={lang} />;
      case '#/faq':
        return <FAQ lang={lang} />;
      case '#/admin':
        return <Admin lang={lang} />;
      default:
        return <Home lang={lang} />;
    }
  };

  const getPageSEO = () => {
    const cleanPath = path.split('?')[0];
    switch (cleanPath) {
      case '#/services':
        return {
          title: lang === 'it' 
            ? 'Servizi Dentali - Healthy Smile Rome'
            : 'Dental Services - Healthy Smile Rome',
          description: lang === 'it'
            ? 'Servizi dentali completi: implantologia, ortodonzia, igiene, sbiancamento. Tecnologie moderne a Roma.'
            : 'Complete dental services: implantology, orthodontics, hygiene, whitening. Modern technology in Rome.',
          path: '/services',
        };
      case '#/booking':
        return {
          title: lang === 'it'
            ? 'Prenota Appuntamento - Healthy Smile Rome'
            : 'Book Appointment - Healthy Smile Rome',
          description: lang === 'it'
            ? 'Prenota online il tuo appuntamento. Scegli data, ora e servizio. Conferma immediata.'
            : 'Book your appointment online. Choose date, time and service. Immediate confirmation.',
          path: '/booking',
        };
      case '#/about':
        return {
          title: lang === 'it'
            ? 'Chi Siamo - Healthy Smile Rome'
            : 'About Us - Healthy Smile Rome',
          description: lang === 'it'
            ? 'La nostra clinica dentale a Roma. Team di specialisti internazionali e tecnologie all\'avanguardia.'
            : 'Our dental clinic in Rome. Team of international specialists and cutting-edge technology.',
          path: '/about',
        };
      case '#/contact':
        return {
          title: lang === 'it'
            ? 'Contatti - Healthy Smile Rome'
            : 'Contact Us - Healthy Smile Rome',
          description: lang === 'it'
            ? 'Contattaci per informazioni o emergenze. Disponibili 24/7. Telefono, email, WhatsApp.'
            : 'Contact us for information or emergencies. Available 24/7. Phone, email, WhatsApp.',
          path: '/contact',
        };
      case '#/faq':
        return {
          title: lang === 'it'
            ? 'Domande Frequenti - Healthy Smile Rome'
            : 'FAQ - Healthy Smile Rome',
          description: lang === 'it'
            ? 'Risposte alle domande più frequenti sui nostri servizi, costi e procedure dentali.'
            : 'Answers to the most common questions about our services, costs and dental procedures.',
          path: '/faq',
        };
      default:
        return {
          title: undefined,
          description: undefined,
          path: '/',
        };
    }
  };

  const seoData = getPageSEO();

  return (
    <>
      <SEOHead lang={lang} {...seoData} />
      <Layout lang={lang} setLang={setLang}>
        {renderPage()}
      </Layout>
    </>
  );
};

export default App;