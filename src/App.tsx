import { useState } from 'react';
import { BookOpen, Trophy, Users, Search, ArrowRight, GraduationCap, ChartNoAxesColumnIncreasing, ShieldCheck } from 'lucide-react';
const courses = [
 {title:'Introduction à la comptabilité générale',teacher:'Équipe PRATIK',category:'Comptabilité',level:'Débutant',price:'À définir',tag:'Fondamental'},
 {title:'Microéconomie : offre et demande',teacher:'Enseignant partenaire',category:'Économie',level:'Intermédiaire',price:'À définir',tag:'Populaire'},
 {title:'Mathématiques et statistiques',teacher:'Enseignant partenaire',category:'Mathématiques',level:'Tous niveaux',price:'À définir',tag:'Nouveau'}
];
export default function App(){
 const [lang,setLang]=useState<'fr'|'ht'>('fr'); const [search,setSearch]=useState('');
 const copy=lang==='fr'?{welcome:'Apprenez en pratiquant.',sub:'Révisez vos cours, entraînez-vous et mesurez votre progression dans un environnement éducatif stimulant.',catalog:'Explorer les cours',challenge:'Défis éducatifs',search:'Rechercher une matière ou un cours…',featured:'Cours à découvrir',why:'Apprendre. Pratiquer. Progresser.',whySub:'PRATIK réunit contenus pédagogiques, exercices, évaluations et défis dans un seul espace.',subjects:'Matières variées',practice:'Pratique active',progress:'Suivi de progression'}:{welcome:'Aprann pandan w ap pratike.',sub:'Revize kou ou, fè egzèsis epi suiv pwogrè ou nan yon anviwònman edikatif ki ankourajan.',catalog:'Dekouvri kou yo',challenge:'Defi edikatif',search:'Chèche yon matyè oswa yon kou…',featured:'Kou pou dekouvri',why:'Aprann. Pratike. Pwogrese.',whySub:'PRATIK mete kou, egzèsis, evalyasyon ak defi ansanm nan yon sèl espas.',subjects:'Plizyè matyè',practice:'Pratik aktif',progress:'Suivi pwogrè'};
 const filtered=courses.filter(c=>(c.title+' '+c.category).toLowerCase().includes(search.toLowerCase()));
 return <div className="app"><header className="nav"><a className="brand" href="#"><span className="brandmark">P</span><span>PRATIK<small>Aprann. Pratike. Reyisi.</small></span></a><nav><a href="#courses">{copy.catalog}</a><a href="#features">{copy.challenge}</a></nav><div className="navactions"><button className="language" onClick={()=>setLang(lang==='fr'?'ht':'fr')}>{lang==='fr'?'FR / KRE':'KRE / FR'}</button><a className="login" href="#access">Connexion</a><a className="signup" href="#access">Créer un compte <ArrowRight size={16}/></a></div></header>
 <main><section className="hero"><div className="hero-content"><div className="eyebrow"><span/> PLATEFORME D’APPRENTISSAGE ACTIF</div><h1>{copy.welcome.split(' ').slice(0,-1).join(' ')} <em>{copy.welcome.split(' ').slice(-1)}</em></h1><p>{copy.sub}</p><div className="hero-buttons"><a className="primary" href="#courses">{copy.catalog}<ArrowRight size={17}/></a><a className="secondary" href="#features">{copy.challenge}</a></div><div className="hero-note"><ShieldCheck size={16}/> Un espace pensé pour apprendre à son rythme.</div></div><div className="hero-visual"><div className="orb orb1"/><div className="orb orb2"/><div className="study-card"><div className="card-top"><span className="mini-logo">P</span><span className="pill">PARCOURS</span></div><div className="study-icon"><GraduationCap size={30}/></div><h3>Votre progression<br/>commence ici.</h3><div className="progress-label"><span>Objectif d’apprentissage</span><b>+</b></div><div className="progress"><span/></div><div className="study-bottom"><span><BookOpen size={15}/> Leçon</span><span><Trophy size={15}/> Défi</span><span><ChartNoAxesColumnIncreasing size={15}/> Progrès</span></div></div><div className="floating f1"><Trophy size={18}/><span><b>Chaque effort compte</b><small>Pratique régulière</small></span></div><div className="floating f2"><Users size={18}/><span><b>Apprenez ensemble</b><small>Communauté éducative</small></span></div></div></section>
 <section className="search-wrap"><div className="searchbox"><Search size={19}/><input value={search} onChange={e=>setSearch(e.target.value)} placeholder={copy.search}/><span>⌕</span></div><div className="quickcats"><span>Explorer :</span><a href="#courses">Comptabilité</a><a href="#courses">Économie</a><a href="#courses">Mathématiques</a><a href="#courses">Informatique</a></div></section>
 <section className="courses section" id="courses"><div className="section-head"><div><div className="eyebrow">APPRENDRE À SON RYTHME</div><h2>{copy.featured}</h2><p>Des contenus pour développer vos compétences, étape par étape.</p></div><a className="text-link" href="#access">Voir le catalogue <ArrowRight size={16}/></a></div><div className="course-grid">{filtered.map((c,i)=><article className="course" key={c.title}><div className={'course-art art'+i}><span>{c.tag}</span><BookOpen size={36}/><b>{['01','02','03'][i]}</b></div><div className="course-body"><div className="course-meta"><span>{c.category}</span><span>{c.level}</span></div><h3>{c.title}</h3><p className="teacher">{c.teacher}</p><div className="course-foot"><b>{c.price}</b><a href="#access" aria-label="Voir le cours"><ArrowRight size={18}/></a></div></div></article>)}</div>{filtered.length===0&&<p>Aucun cours ne correspond à votre recherche.</p>}</section>
 <section className="features section" id="features"><div className="section-head"><div><div className="eyebrow">L’APPRENTISSAGE AUTREMENT</div><h2>{copy.why}</h2><p>{copy.whySub}</p></div></div><div className="feature-grid"><div><span className="feature-icon"><BookOpen/></span><h3>{copy.subjects}</h3><p>Des parcours de comptabilité, économie, sciences, langues et bien d’autres disciplines.</p></div><div><span className="feature-icon orange"><Trophy/></span><h3>{copy.practice}</h3><p>Quiz, exercices et défis conçus pour renforcer la compréhension.</p></div><div><span className="feature-icon blue"><ChartNoAxesColumnIncreasing/></span><h3>{copy.progress}</h3><p>Visualisez les résultats, les compétences acquises et les prochaines étapes.</p></div></div></section>
 
<section className="access" id="access">
  <div>
    <div className="eyebrow">BIENTÒT À VOTRE PORTÉE</div>
    <h2>Prêt à apprendre avec PRATIK ?</h2>
    <p>
      PRATIK ap prepare yon espas kote ou kapab kreye kont,
      konekte, suiv kou ou epi pratike.
      Nou ap travay pou rann eksperyans aprantisaj la
      disponib pou ou.
    </p>
  </div>
  <a className="primary" href="#courses">
    Découvrir les cours <ArrowRight size={17}/>
  </a>
</section>

</main>

<footer>
  <a className="brand" href="#">
    <span className="brandmark">P</span>
    <span>
      PRATIK
      <small>Aprann. Pratike. Reyisi.</small>
    </span>
  </a>
  <span>© PRATIK — Plateforme éducative</span>
  <span>Français · Kreyòl Ayisyen</span>
</footer>
</div>
);
}
