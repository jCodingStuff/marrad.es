#set document(title: "Julián Marrades - CV", author: "Julián Marrades")
#set page(paper: "a4", margin: (x: 15.5mm, y: 18mm), fill: white)
#set text(font: "New Computer Modern", size: 11pt, lang: "en", region: "US", fill: black)
#set par(leading: 0.62em, spacing: 0.7em)
#set list(indent: 1em, body-indent: 0.65em, spacing: 0.5em)
#set heading(numbering: none)

#show heading.where(level: 1): set text(size: 20pt, weight: "bold")
#show heading.where(level: 1): set block(below: 10pt)
#show heading.where(level: 2): set block(above: 20pt, below: 11pt)
#show heading.where(level: 2): set text(size: 12pt, weight: "bold")

#let role(title, company, dates, body) = block(breakable: false, below: 16pt)[
  #set par(spacing: 5pt)
  #strong(title) | #company #h(1fr) #text(size: 10pt, dates)

  #v(2pt)
  #body
]

#align(center)[
  = Julián Marrades

  Computational Scientist & Entrepreneur | Bringing Science to Market

  #v(5pt)
  #text(size: 10pt)[
    julian\@marrad.es
    #h(0.45em)·#h(0.45em) marrad.es
    #h(0.45em)·#h(0.45em) linkedin.com/in/marrades
    #h(0.45em)·#h(0.45em) github.com/jCodingStuff
  ]
]

== EXPERIENCE

#role([Founder in Residence], [Entrepreneurs First], [Sep 2026 - Dec 2026])[
  Fall 2026 London cohort (0.8% acceptance rate). Evaluated venture opportunities in nuclear energy, US pharmacy benefit management, and experimental biological data brokerage.

  #v(4pt)
  - Co-built an AI venture for clinical drug development in five weeks. The founding team used 45+ discovery calls and competitive research to define positioning, pricing, and the business model.
  - Built a commercial pipeline by approaching 50+ biotech companies. Secured a signed letter of intent and advanced a second to legal review.
  - Advanced four research collaborations through data partnership outreach to 25+ institutions.
  - Co-developed a proof of concept that matched state-of-the-art results on public clinical trial data. Defended the scientific and commercial case before EF's Investment Committee.
]

#role([Founding Engineer], [Stealth Ambient AI Startup], [Oct 2025 - Mar 2026])[
  - Led development of the investor pitch deck, including market sizing, competitive positioning, and the go-to-market plan.
  - Built the platform architecture with the CTO and set research priorities for context-aware intervention and memory consolidation.
  - Developed physics-based methods for simulating knowledge graphs.
]

#role([AI Specialist], [MetaNautical], [Oct 2025 - Dec 2025])[
  - Automated voice and WhatsApp outreach to charter operators so they could keep listings current. Integrated ElevenLabs, SIP, WhatsApp Business, and MCP servers.
]

#role([Senior Data Engineer], [Signaturit], [Sep 2023 - Aug 2024])[
  - Saved €50,000+ annually through automation and cloud cost optimization, cutting daily processing from 14 hours to under one hour.
  - Rebuilt data infrastructure during a three-company merger. Designed a version-controlled warehouse and integrated 10+ data sources with AWS Lambda and Apache Airflow.
  - Built machine learning models for churn and downgrades and automated Salesforce workflows. Improved pipeline monitoring and BI dashboards with the analytics team.
]

#role([Research Software & Data Engineer], [Freelance], [Sep 2022 - Aug 2023])[
  - Built a D3.js toolkit for Moneda Ibérica's coinage research and published the work as first author.
  - Modernized VirtualChemistry with Angular and Express so users could browse molecular data, view 3D conformations, and use selected Alexandria Chemistry Toolkit tools in the browser.
  - Independently migrated a Nutshell CRM to Salesforce. Reconstructed its undocumented data model from the API and built a historical archive in a database and Amazon S3.
]

#role([Research Software Engineer], [Uppsala University], [Aug 2021 - Jul 2022])[
  - Refactored the Alexandria Chemistry Toolkit (ACT), a high-performance C++ library. Implemented genetic algorithms and Markov chain Monte Carlo methods to fit molecular force-field parameters.
]

#role([Junior AI Researcher], [APG (GroeiFabriek Innovation Lab)], [Sep 2018 - Jul 2020])[
  - Built a call center simulator and stochastic optimizer to reduce staffing costs while maintaining service levels. Worked with APG in subsequent years to update the simulator with new call data.
  - Developed game theory models to improve customer satisfaction during the retirement process.
]

#pagebreak()

#set par(spacing: 0.92em)

== PUBLICATIONS

#text(size: 10.5pt)[*Evolutionary machine learning of physics-based force fields in high-dimensional parameter-space*] \
_Digital Discovery_, 2025, vol. 4, pp. 1925–1935 | Second author | DOI 10.1039/D5DD00178A

#text(size: 10.5pt)[*New Developments in the MIB. The Analytics Package: Weight, Diameter and Axis*] \
_Bulgarian Numismatic Journal_, 2025 | First author | DOI 10.5281/zenodo.18071922

== OPEN SOURCE

*Alexandria Chemistry Toolkit (ACT)* | Derives molecular force fields from quantum chemistry data. Refactored the C++ architecture and implemented parameter-fitting methods. 17 GitHub stars, 3 forks.

*pyfect* | Creator and maintainer of a Python effect system for explicit error handling, structured concurrency, and composable sync and async workflows. In active development, with working releases on PyPI and conda-forge.

*NCMMLProject* | Co-built a cooperative multi-agent reinforcement learning project with 13 GitHub stars and 6 forks. Published a report and a YouTube video with 6.6k views and 189 likes.

*opencct* | Built a discrete-event call center simulator from scratch in Rust with Python bindings, drawing on optimization research at APG. It compares staffing plans and estimates wait times and service levels. In active development, with documentation and releases on PyPI, crates.io, and conda-forge.

== EDUCATION

*MSc, Computational Science* | Uppsala University

*BSc, Data Science and Artificial Intelligence* | Maastricht University \
Summa cum laude. Honours+ program winner.

== SKILLS

*Commercial* | Customer discovery, business development, market sizing, competitive analysis, product positioning, go-to-market strategy, research partnerships

*Programming* | Python, SQL, C/C++, Rust, TypeScript, JavaScript

*Data and infrastructure* | AWS, Apache Airflow, ETL, Docker, CI/CD, PostgreSQL

*AI & scientific computing* | Machine learning, optimization, parallel computing, LLM integration

*Languages* | English, Spanish, and Catalan (native)

== ADDITIONAL EXPERIENCE

#role([Co-Founder], [Alfara Global], [Apr 2026 - Dec 2026])[
  Helped international students connect with the local community in Alfara del Patriarca, Spain.
]

#role([Band Founder & Manager], [DEGRADAO], [])[
  Formed a small ensemble with an orchestral sound and managed bookings, contracts, and live production. Also worked as a professional session guitarist.
]
