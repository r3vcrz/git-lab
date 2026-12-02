#1 Mostrar la carpeta actual y listar todo, incluidos los archivos ocultos.
pwd && ls -la
/home/r3v/cohort/sandbox

#2 Crear web/src/styles con un solo comando.
mkdir -p web/src/style
/home/r3v/cohort/sandbox/web/src/styles

#3 Entrar a web/src/styles y regresar a sandbox con una ruta relativa.
cd web/src/styles && cd ../../..

#4 Crear notes.txt, copiarlo como copy.txt y renombrar la copia a old.txt
.  ..  notes.txt  old.txt

#5 Borrar la carpeta web con todo su contenido
rm -rf web

#6 Crear list.txt con la línea uno y agregar la línea dos sin borrar la primera.
echo "línea uno" > list.txt && echo "línea dos" >> list.txt
➜  sandbox cat list.txt
línea uno
línea dos

#7 Dejar list.txt con permisos de lectura y escritura solo para el dueño.
chmod u+rw list.txt
➜  sandbox ls -l
total 4
-rw-r--r-- 1 r3v r3v 22 Dec  2 03:41 list.tx

#8 Crear la variable COHORT_HOME y que siga existiendo al abrir otra terminal.
echo 'export COHORT_HOME="/ruta/a/cohort"' >> ~/.zshrc
source ~/.zshrc

#9 Mostrar las primeras 10 líneas de index.html
❯ head -n 10 index.html
<!doctype html>
<html lang="es">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>DevDay CDMX</title>
    <link rel="stylesheet" href="styles.css" />
  </head>
  <body>
    <header class="site-header">

#10 Mostrar, con número de línea, las líneas de index.html que contienen section.
❯ grep -n "section" index.html
14:        <a href="#agenda-section">Agenda</a>
20:      <section class="hero">
24:      </section>
26:      <section id="about" class="section">
34:      </section>
36:      <section id="agenda" class="section">
46:      </section>
48:      <section id="contact" class="section">
51:      </section>

#11 Contar los archivos .svg del proyecto en una sola línea.
❯ find . -type f -name "*.svg" | wc -l
2

#12 Mostrar cuánto ocupa cada archivo y carpeta.
❯ du -sh *
4.0K    README.md
24K     assets
4.0K    index.html
244K    logs
4.0K    styles.css


#13 ¿Cuántas peticiones hay?
❯ wc -l access.log
1200 access.log

#14¿Cuántas tienen código 404?
❯ awk '$9 == 404' access.log | wc -l
138

#15 ¿Cuántas hay por cada código? (pista: awk, sort, uniq -c)
❯ awk '{print $9}' access.log | sort | uniq -c
   1021 200
    138 404
     41 500

#16¿Qué rutas dan 404 y cuántas veces?
❯ awk '$9 == 404 {print $7}' access.log | sort | uniq -c
     93 /assets/sponsors.png
     45 /registro

#17 ¿Cuáles son las 3 IP con más peticiones?
❯ awk '{print $1}' access.log | sort | uniq -c | sort -nr | head -n 3
    103 187.190.45.12
    103 177.248.9.130
     92 201.141.22.87

#18¿A qué hora fue el primer error 500 y a qué hora el último?
❯ awk '$9 == 500 {print $4}' access.log | head -n 1
[20/Nov/2026:13:40:02
awk '$9 == 500 {print $4}' access.log | tail -n 1
[20/Nov/2026:14:09:57

#19 ¿Cuántas peticiones vienen de un iPhone?
❯ grep -ic "iPhone" access.log
307
#20 Guardar el resultado del 15 en status-summary.txt.
❯ awk '{print $9}' access.log | sort | uniq -c > status-summary.txt
❯ ls
access.log  status-summary.txt
❯ cat status-summary.txt
   1021 200
    138 404
     41 500

