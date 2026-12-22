FITOPOLIS — GĂSEȘTE DIFERENȚELE
Pachet optimizat pentru Godot 4

12 fundaluri WebP separate (766 x 510 px, zona utilă originală).
80 de obiecte în 5 atlase WebP transparente, cu latura maximă 1024 px.
3 obiecte CC0 opționale, WebP 256 x 256 px; surse în online_CC0/SURSE.txt.
92 de resurse AtlasTexture .tres individuale; numele lor au rămas neschimbate.
Toate regiunile au fost actualizate și testate în Godot 4.8.
Fișierele .webp.import configurează compresia Lossy (0.87) și dezactivează mipmaps,
pentru a limita dimensiunea texturilor importate. Godot regenerează cache-ul.
Nu este inclus folderul .godot.

INSTALARE
1. Dezarhivează și copiază Fitopolis_assets direct în res://.
2. Dacă ai instalat pachetul PNG anterior, elimină vechile atlase PNG din
   Fitopolis_assets/backgrounds și Fitopolis_assets/objects (și fișierele .import
   asociate), dacă nu sunt folosite în alte scene. Păstrează un backup.
   Înlocuiește resursele .tres vechi cu cele din noul pachet.
3. Așteaptă importul în Godot. Pentru Sprite2D.texture folosește direct
   backgrounds/regions/nume.tres sau objects/regions/categorie/nume.tres.
4. Dacă ai folosit direct un PNG vechi, schimbă referința la noul .tres/WebP.
   Obiectele au acum rezoluții mai mici, deci în scenele existente ajustează
   scala dacă dorești să păstrezi dimensiunea lor de afișare.
5. Încarcă la fiecare nivel doar fundalul curent și categoriile necesare,
   folosind aceleași resurse în ambele imagini.

Compresia cu pierderi este moderată, iar transparența este păstrată. Dimensiunea
pe disc nu reprezintă direct memoria GPU: WebP Lossy este decompresat la încărcare.
Reducerea rezoluțiilor sprite-urilor și separarea fundalurilor reduc însă
memoria texturilor. Testarea pe telefon și în APK-ul complet rămâne necesară.
