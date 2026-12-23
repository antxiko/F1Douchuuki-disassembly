# Los coches

![Elegir equipo](../imagenes/equipos.gif)

Doce equipos, dos pilotos cada uno. El piloto no se elige: sale a cara o cruz (`equipo_ya`, b00:5AAB).

| | Coche | SPEED | GAS.C | PIT.T | B.D | Pilotos |
|---|---|---|---|---|---|---|
| ![フローラ・641Y12](../imagenes/coches/coche00.png) | フローラ・641Y12 | 158 | 140 | 160 | 144 | プロパン, マンザイ |
| ![チルチル・ロード1919](../imagenes/coches/coche01.png) | チルチル・ロード1919 | 145 | 160 | 150 | 136 | ナカサト, アイチ |
| ![コロン・ウイリーMF10C](../imagenes/coches/coche02.png) | コロン・ウイリーMF10C | 150 | 145 | 134 | 160 | ブーチャン, チアノーゼ |
| ![アルバム・シャドーBIT8](../imagenes/coches/coche03.png) | アルバム・シャドーBIT8 | 145 | 130 | 150 | 136 | コイコク, ハテナ |
| ![アンズ・ロードNO110B](../imagenes/coches/coche04.png) | アンズ・ロードNO110B | 133 | 132 | 142 | 160 | アルバイト, コーヒー |
| ![キャラメル・ロータリー114](../imagenes/coches/coche05.png) | キャラメル・ロータリー114 | 132 | 142 | 140 | 136 | ウィーヒック, トンネル |
| ![オイドン・マルチCG256](../imagenes/coches/coche06.png) | オイドン・マルチCG256 | 141 | 156 | 133 | 152 | カッパ, グルタミン |
| ![ベントウ・ロード1818](../imagenes/coches/coche07.png) | ベントウ・ロード1818 | 148 | 152 | 148 | 152 | ペケ, ナンニン |
| ![ダラダラ・ロード1999](../imagenes/coches/coche08.png) | ダラダラ・ロード1999 | 134 | 160 | 125 | 136 | チェリーズ, ピーター |
| ![ミンナデ・ロード894](../imagenes/coches/coche09.png) | ミンナデ・ロード894 | 134 | 160 | 130 | 136 | マイティ, バニラ |
| ![カンダ・マクラNQ2B](../imagenes/coches/coche10.png) | カンダ・マクラNQ2B | 160 | 152 | 148 | 152 | ヒナ, ベルギ- |
| ![ラムール・ダンボールRC](../imagenes/coches/coche11.png) | ラムール・ダンボールRC | 143 | 142 | 125 | 144 | アクビ, ビニール |

**GAS.C** es lo que dura la gasolina, **PIT.T** la rapidez de los arreglos y **B.D** los golpes que aguanta la carrocería. Las tres cuentan en la carrera (`ficha_piloto7`, b08:95DB).

**SPEED es de adorno.** Se enseña en la pantalla y no la usa nadie más: la velocidad máxima depende del piloto, no del coche, y está en otra tabla (`maximas`, en 0x9611 del módulo 08).

## Desde arriba

![Los doce, desde arriba](../imagenes/coches_arriba.png)

## Los pilotos

Los nombres son palabras corrientes que suenan a los pilotos de 1990. La relación la ponemos nosotros: el juego no la dice.

| | Piloto | Qué significa | A quién suena | Máxima | Cambio |
|---|---|---|---|---|---|
| 1 | プロパン (Puropan) | propano | Alain Prost | 318 km/h | 210 km/h |
| 2 | マンザイ (Manzai) | manzai, el humor a dúo | Nigel Mansell | 315 km/h | 130 km/h |
| 3 | ナカサト (Nakasato) | un apellido | Satoru Nakajima | 305 km/h | 120 km/h |
| 4 | アイチ (Aichi) | un apellido, o la provincia | Jean Alesi | 307 km/h | 110 km/h |
| 5 | ブーチャン (Buchan) | abuelita, en boca de un niño | Thierry Boutsen | 310 km/h | 180 km/h |
| 6 | チアノーゼ (Chianoze) | cianosis | Riccardo Patrese | 309 km/h | 110 km/h |
| 7 | コイコク (Koikoku) | un juego de cartas | Gregor Foitek | 305 km/h | 130 km/h |
| 8 | ハテナ (Hatena) | signo de interrogación | Stefano Modena | 301 km/h | 120 km/h |
| 9 | アルバイト (Arubaito) | trabajo por horas | Michele Alboreto | 293 km/h | 120 km/h |
| 10 | コーヒー (Kohi) | café | Alex Caffi | 290 km/h | 125 km/h |
| 11 | ウィーヒック (Wihikku) | hipo de borracho | Derek Warwick | 292 km/h | 126 km/h |
| 12 | トンネル (Tonneru) | túnel | Martin Donnelly | 290 km/h | 146 km/h |
| 13 | カッパ (Kappa) | un duende de los ríos | Ivan Capelli | 301 km/h | 142 km/h |
| 14 | グルタミン (Gurutamin) | glutamina | Maurício Gugelmin | 299 km/h | 132 km/h |
| 15 | ペケ (Peke) | una equis: mal | Nelson Piquet | 308 km/h | 188 km/h |
| 16 | ナンニン (Nannin) | ¿cuántos sois? | Alessandro Nannini | 306 km/h | 176 km/h |
| 17 | チェリーズ (Cherizu) | cerezas | Andrea de Cesaris | 294 km/h | 112 km/h |
| 18 | ピーター (Pita) | Peter | Emanuele Pirro | 292 km/h | 129 km/h |
| 19 | マイティ (Maiti) | potente | Pierluigi Martini | 294 km/h | 122 km/h |
| 20 | バニラ (Banira) | vainilla | Paolo Barilla | 292 km/h | 129 km/h |
| 21 | ヒナ (Hina) | pollito, o las muñecas de marzo | Ayrton Senna | 319 km/h | 110 km/h |
| 22 | ベルギ- (Berugi) | belga | Gerhard Berger | 317 km/h | 110 km/h |
| 23 | アクビ (Akubi) | bostezo | Aguri Suzuki | 303 km/h | 123 km/h |
| 24 | ビニール (Biniru) | plástico | Éric Bernard | 301 km/h | 129 km/h |

La columna «Cambio» es la velocidad hasta la que acelera más fuerte.

## Los equipos

| En el juego | En el Mundial de 1990 |
|---|---|
| フローラ・641Y12 | Ferrari 641 |
| チルチル・ロード1919 | Tyrrell 019 |
| コロン・ウイリーMF10C | Williams FW13B |
| アルバム・シャドーBIT8 | Brabham BT59 |
| アンズ・ロードNO110B | Arrows A11B |
| キャラメル・ロータリー114 | Lotus 102 |
| オイドン・マルチCG256 | Leyton House CG901 |
| ベントウ・ロード1818 | Benetton B190 |
| ダラダラ・ロード1999 | Dallara F190 |
| ミンナデ・ロード894 | Minardi M190 |
| カンダ・マクラNQ2B | McLaren MP4/5B |
| ラムール・ダンボールRC | Lola LC90 (Larrousse) |

## Un empujón a los rivales

Al acabar cada carrera, el juego mira una lista de esa carrera y sube **5 km/h la máxima** de los rivales que estén en ella (`empuje_e6`, b1F:7AE5). La subida es para el resto del Mundial.
