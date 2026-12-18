#import "layout.typ": cv, role as cv-role
#show: cv.with([Científico computacional y emprendedor | De la ciencia al mercado], lang: "es", region: "ES")
#let role = cv-role.with(below: 12pt)
#set text(size: 10.5pt)

== EXPERIENCIA

#role([Emprendedor residente], [Entrepreneurs First], [sept. 2026 - dic. 2026])[
  Cohorte de otoño de 2026 en Londres (0,8 % de admisión). Evalué oportunidades de negocio en energía nuclear, gestión de prestaciones farmacéuticas en EE. UU. e intermediación de datos biológicos experimentales.

  #v(4pt)
  - Desarrollé con el equipo una iniciativa de IA para el desarrollo clínico de fármacos en cinco semanas. Realizamos más de 45 entrevistas y analizamos la competencia para definir el posicionamiento, los precios y el modelo de negocio.
  - Abrí oportunidades comerciales contactando con más de 50 empresas biotecnológicas. Conseguí la firma de una carta de intenciones y llevé una segunda a revisión jurídica.
  - Impulsé cuatro colaboraciones de investigación tras contactar con más de 25 instituciones para establecer acuerdos de datos.
  - Codesarrollé una prueba de concepto que igualó los mejores resultados publicados con datos públicos de ensayos clínicos. Defendí el proyecto científico y comercial ante el comité de inversión de EF.
]

#role([Ingeniero fundador], [Startup de IA ambiental en fase confidencial], [oct. 2025 - mar. 2026])[
  - Lideré la preparación de la presentación para inversores, con estimaciones del tamaño de mercado, posicionamiento frente a la competencia y estrategia de lanzamiento.
  - Diseñé la arquitectura con el CTO y fijé prioridades de investigación sobre intervenciones adaptadas al contexto y consolidación de memoria.
  - Desarrollé métodos basados en la física para simular grafos de conocimiento.
]

#role([Especialista en IA], [MetaNautical], [oct. 2025 - dic. 2025])[
  - Automaticé el contacto por voz y WhatsApp con operadores de chárter para que mantuvieran sus anuncios al día. Integré ElevenLabs, SIP, WhatsApp Business y servidores MCP.
]

#role([Ingeniero de datos sénior], [Signaturit], [sept. 2023 - ago. 2024])[
  - Ahorré más de 50.000 € anuales mediante automatización y optimización de costes en la nube. Reduje el tiempo de proceso diario de 14 horas a menos de una.
  - Reconstruí la infraestructura de datos durante la fusión de tres empresas. Diseñé un almacén de datos con control de versiones e integré más de diez fuentes con AWS Lambda y Apache Airflow.
  - Desarrollé modelos para predecir bajas y cambios a planes inferiores y automaticé flujos en Salesforce. Mejoré la monitorización de procesos y los cuadros de mando con el equipo de analítica.
]

#role([Ingeniero de software y datos de investigación], [Independiente], [sept. 2022 - ago. 2023])[
  - Creé herramientas con D3.js para el estudio de monedas de Moneda Ibérica y publiqué el trabajo como primer autor.
  - Modernicé VirtualChemistry con Angular y Express para consultar datos moleculares, ver conformaciones en 3D y usar herramientas de Alexandria Chemistry Toolkit desde el navegador.
  - Migré por mi cuenta un CRM de Nutshell a Salesforce. Reconstruí su modelo de datos sin documentar a partir de la API y creé un archivo histórico en una base de datos y Amazon S3.
]

#role([Ingeniero de software científico], [Universidad de Uppsala], [ago. 2021 - jul. 2022])[
  - Refactoricé Alexandria Chemistry Toolkit (ACT), una biblioteca de alto rendimiento en C++. Implementé algoritmos genéticos y métodos de Monte Carlo con cadenas de Márkov para ajustar parámetros de campos de fuerza moleculares.
]

#role([Investigador júnior en IA], [APG (GroeiFabriek Innovation Lab)], [sept. 2018 - jul. 2020])[
  - Desarrollé un simulador de centros de llamadas y un optimizador estocástico para reducir costes de personal manteniendo el nivel de servicio. Colaboré después con APG para incorporar nuevos datos de llamadas.
  - Desarrollé modelos de teoría de juegos para mejorar la satisfacción de los clientes durante el proceso de jubilación.
]

#pagebreak()

#set par(spacing: 0.92em)

== PUBLICACIONES

#text(size: 10.5pt, lang: "en", region: "US")[*Evolutionary machine learning of physics-based force fields in high-dimensional parameter-space*] \
_Digital Discovery_, 2025, vol. 4, pp. 1925–1935 | Segundo autor | DOI 10.1039/D5DD00178A

#text(size: 10.5pt, lang: "en", region: "US")[*New Developments in the MIB. The Analytics Package: Weight, Diameter and Axis*] \
_Bulgarian Numismatic Journal_, 2025 | Primer autor | DOI 10.5281/zenodo.18071922

== CÓDIGO ABIERTO

*Alexandria Chemistry Toolkit (ACT)* | Obtiene campos de fuerza moleculares a partir de datos de química cuántica. Refactoricé la arquitectura en C++ e implementé métodos de ajuste de parámetros. 17 estrellas y 3 forks en GitHub.

*pyfect* | Creador y mantenedor de un sistema de efectos para Python. Permite tratar los errores como valores, usar concurrencia estructurada y componer flujos síncronos y asíncronos. En desarrollo activo, con versiones publicadas en PyPI y conda-forge.

*NCMMLProject* | Codesarrollé un proyecto de aprendizaje por refuerzo cooperativo multiagente con 13 estrellas y 6 forks en GitHub. Publiqué un informe y un vídeo en YouTube con 6.600 visualizaciones y 189 me gusta.

*opencct* | Desarrollé desde cero un simulador de eventos discretos para centros de llamadas en Rust con una interfaz en Python, inspirado en mi investigación sobre optimización en APG. Compara planes de dotación y estima tiempos de espera y niveles de servicio. En desarrollo activo, con documentación y versiones en PyPI, crates.io y conda-forge.

== FORMACIÓN

*Máster en Ciencia Computacional* | Universidad de Uppsala

*Grado en Ciencia de Datos e Inteligencia Artificial* | Universidad de Maastricht \
Summa cum laude. Ganador del programa Honours+.

== COMPETENCIAS

*Comercial* | Investigación de clientes, desarrollo de negocio, dimensionamiento de mercado, análisis competitivo, posicionamiento, estrategia de lanzamiento y alianzas de investigación

*Programación* | Python, SQL, C/C++, Rust, TypeScript, JavaScript

*Datos e infraestructura* | AWS, Apache Airflow, ETL, Docker, CI/CD, PostgreSQL

*IA y computación científica* | Aprendizaje automático, optimización, computación paralela e integración de LLM

*Idiomas* | Inglés, español y catalán (nativo)

== EXPERIENCIA ADICIONAL

#role([Cofundador], [Alfara Global], [abr. 2026 - dic. 2026])[
  Ayudé a estudiantes internacionales a integrarse en la comunidad local de Alfara del Patriarca, España.
]

#role([Fundador y representante del grupo], [DEGRADAO], [])[
  Formé un pequeño grupo de sonido orquestal y gestioné actuaciones, contratos y producción en directo. También trabajé como guitarrista de sesión profesional.
]
