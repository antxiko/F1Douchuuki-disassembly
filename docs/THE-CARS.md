# The cars

![Choosing a team](imagenes/equipos.gif)

Twelve teams, two drivers each. You do not choose the driver: it is a coin toss (`equipo_ya`, b00:5AAB).

| | Car | SPEED | GAS.C | PIT.T | B.D | Drivers |
|---|---|---|---|---|---|---|
| ![フローラ・641Y12](imagenes/coches/coche00.png) | フローラ・641Y12 | 158 | 140 | 160 | 144 | プロパン, マンザイ |
| ![チルチル・ロード1919](imagenes/coches/coche01.png) | チルチル・ロード1919 | 145 | 160 | 150 | 136 | ナカサト, アイチ |
| ![コロン・ウイリーMF10C](imagenes/coches/coche02.png) | コロン・ウイリーMF10C | 150 | 145 | 134 | 160 | ブーチャン, チアノーゼ |
| ![アルバム・シャドーBIT8](imagenes/coches/coche03.png) | アルバム・シャドーBIT8 | 145 | 130 | 150 | 136 | コイコク, ハテナ |
| ![アンズ・ロードNO110B](imagenes/coches/coche04.png) | アンズ・ロードNO110B | 133 | 132 | 142 | 160 | アルバイト, コーヒー |
| ![キャラメル・ロータリー114](imagenes/coches/coche05.png) | キャラメル・ロータリー114 | 132 | 142 | 140 | 136 | ウィーヒック, トンネル |
| ![オイドン・マルチCG256](imagenes/coches/coche06.png) | オイドン・マルチCG256 | 141 | 156 | 133 | 152 | カッパ, グルタミン |
| ![ベントウ・ロード1818](imagenes/coches/coche07.png) | ベントウ・ロード1818 | 148 | 152 | 148 | 152 | ペケ, ナンニン |
| ![ダラダラ・ロード1999](imagenes/coches/coche08.png) | ダラダラ・ロード1999 | 134 | 160 | 125 | 136 | チェリーズ, ピーター |
| ![ミンナデ・ロード894](imagenes/coches/coche09.png) | ミンナデ・ロード894 | 134 | 160 | 130 | 136 | マイティ, バニラ |
| ![カンダ・マクラNQ2B](imagenes/coches/coche10.png) | カンダ・マクラNQ2B | 160 | 152 | 148 | 152 | ヒナ, ベルギ- |
| ![ラムール・ダンボールRC](imagenes/coches/coche11.png) | ラムール・ダンボールRC | 143 | 142 | 125 | 144 | アクビ, ビニール |

**GAS.C** is how long the fuel lasts, **PIT.T** how fast repairs are and **B.D** how many knocks the bodywork takes. All three count in the race (`ficha_piloto7`, b08:95DB).

**SPEED is for show.** It is displayed on the screen and nothing else uses it: the top speed depends on the driver, not the car, and sits in another table (`maximas`, at 0x9611 in module 08).

## From above

![All twelve, from above](imagenes/coches_arriba.png)

## The drivers

The names are everyday words that sound like the drivers of 1990. The matching is ours: the game does not spell it out.

| | Driver | What it means | Sounds like | Top speed | Shift |
|---|---|---|---|---|---|
| 1 | プロパン (Puropan) | propane | Alain Prost | 318 km/h | 210 km/h |
| 2 | マンザイ (Manzai) | manzai, double-act comedy | Nigel Mansell | 315 km/h | 130 km/h |
| 3 | ナカサト (Nakasato) | a surname | Satoru Nakajima | 305 km/h | 120 km/h |
| 4 | アイチ (Aichi) | a surname, or the prefecture | Jean Alesi | 307 km/h | 110 km/h |
| 5 | ブーチャン (Buchan) | granny, as a child says it | Thierry Boutsen | 310 km/h | 180 km/h |
| 6 | チアノーゼ (Chianoze) | cyanosis | Riccardo Patrese | 309 km/h | 110 km/h |
| 7 | コイコク (Koikoku) | a card game | Gregor Foitek | 305 km/h | 130 km/h |
| 8 | ハテナ (Hatena) | question mark | Stefano Modena | 301 km/h | 120 km/h |
| 9 | アルバイト (Arubaito) | part-time job | Michele Alboreto | 293 km/h | 120 km/h |
| 10 | コーヒー (Kohi) | coffee | Alex Caffi | 290 km/h | 125 km/h |
| 11 | ウィーヒック (Wihikku) | a drunken hiccup | Derek Warwick | 292 km/h | 126 km/h |
| 12 | トンネル (Tonneru) | tunnel | Martin Donnelly | 290 km/h | 146 km/h |
| 13 | カッパ (Kappa) | a river goblin | Ivan Capelli | 301 km/h | 142 km/h |
| 14 | グルタミン (Gurutamin) | glutamine | Maurício Gugelmin | 299 km/h | 132 km/h |
| 15 | ペケ (Peke) | an X: wrong | Nelson Piquet | 308 km/h | 188 km/h |
| 16 | ナンニン (Nannin) | how many people? | Alessandro Nannini | 306 km/h | 176 km/h |
| 17 | チェリーズ (Cherizu) | cherries | Andrea de Cesaris | 294 km/h | 112 km/h |
| 18 | ピーター (Pita) | Peter | Emanuele Pirro | 292 km/h | 129 km/h |
| 19 | マイティ (Maiti) | mighty | Pierluigi Martini | 294 km/h | 122 km/h |
| 20 | バニラ (Banira) | vanilla | Paolo Barilla | 292 km/h | 129 km/h |
| 21 | ヒナ (Hina) | chick, or the March dolls | Ayrton Senna | 319 km/h | 110 km/h |
| 22 | ベルギ- (Berugi) | Belgian | Gerhard Berger | 317 km/h | 110 km/h |
| 23 | アクビ (Akubi) | yawn | Aguri Suzuki | 303 km/h | 123 km/h |
| 24 | ビニール (Biniru) | vinyl | Éric Bernard | 301 km/h | 129 km/h |

The "Shift" column is the speed up to which they accelerate harder.

## The teams

| In the game | In the 1990 season |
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

## A push for the rivals

After each race the game looks up a list for that race and raises by **5 km/h the top speed** of any rival on it (`empuje_e6`, b1F:7AE5). The raise lasts for the rest of the season.
