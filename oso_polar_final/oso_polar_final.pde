//Alejandra Lizcano Gomez 202420603

//Este codigo para el gradiente fue modificado de la pagina de basics de color de processing y simplificado 
//con la ayuda de gemini porque necesitaba una explicacion y no habian muchos tutriales del tema.

color topColor = color(229,243,255);   // azul claro
color bottomColor = color(41,109,224); // azul oscuro
color blancoB = color(255, 255, 255); //blanco base para el cuerpo,nubes y nieve
color pataA = color (235, 235, 235); //gris de la pata trasera y muslo
color agua = color (94, 115, 141); //color para los charcos de agua
color tierra = color (79, 69, 62); //color de tierra
color nieveG = color (199, 201, 214); //color de nieve a lo lejos
color nieveM = color (247, 248, 255); // color de nieve en el medio
color baseM= color (141,152,157);//color base de la montaña
color baseS= color (242,247,250);// color del estomago
color peloO = color (222, 222, 222); //color de los detalles en las orejas
color pataI= color (151, 151, 151); //color de la pata frontera gris
color sombraC= color (232, 232, 232);//sombra cara
color cejas= color (232, 236, 241);//cejas
color sombraNA= color (192, 194, 196);//sombra nariz y boca
color iris= color (142,165,178);//iris del ojo
color pupila= color (9, 10, 10);//colord e la pupila
color nariz= color (29, 31, 33);// color de la nariz del oso
color narizB= color (80, 114, 147); // color del brillo de la nariz
color garraz= color (62, 44, 44);// color garras
color lengua= color (255, 222, 222);// color de la lengua
void setup() {
  size(600, 600);
  noLoop(); 
}

void draw() {
  // Para la pantalla de arriba hacia abajo (eje Y)
  for (int i = 0; i <= height; i++) {
    
    // se convierte la posición actual 'i' en un número entre 0 y 1
    float inter = map(i, 0, height, 0, 1);
    
    // se obtiene el color intermedio basado en ese porcentaje
    color c = lerpColor(topColor, bottomColor, inter);
    
    // Se aplica el color y se procede a dibujar una línea horizontal de lado a lado
    stroke(c);
    line(0, i, width, i);
  }
  
// tierra marron
  fill(tierra);
  rect(0, 280.0, 600, 320.0);
  
 //charcos de agua
  fill(agua);
  stroke(agua);
  ellipse(94.0, 339.0, 132.0, 70.0);
  ellipse(238.5, 386.5, 161.0, 79.0);
  ellipse(174.5, 466.5, 211.0, 95.0);
  ellipse(59.5, 540.5, 69.0, 53.0);
  ellipse(354.5, 475.0, 295.0, 158.0);
  ellipse(525.5, 359.5, 105.0, 55.0);
  ellipse(555.0, 563.5, 50.0, 37.0);
  ellipse(141.0, 326.5, 230.0, 57.0);
  ellipse(349.0, 368.5, 242.0, 113.0);
  ellipse(321.0, 549.5, 284.0, 99.0);
  
  //nubes
  fill(blancoB);
  stroke(blancoB);
  ellipse(44.0, 43.5, 54.0, 45.0);
  ellipse(87.0, 52.5, 46.0, 31.0);
  ellipse(74.5, 35.5, 27.0, 27.0);
  ellipse(557.0, 44.0, 86.0, 34.0);
  ellipse(525.5, 49.0, 55.0, 24.0);
  ellipse(498.5, 48.5, 43.0, 21.0);
  ellipse(80.0, 126.0, 62.0, 32.0);
  ellipse(55.5, 122.0, 37.0, 20.0);
  ellipse(561.0, 186.5, 64.0, 31.0);
  ellipse(548.5, 175.5, 37.0, 21.0);
  
  //nieve gris (estan lejos)
  fill(nieveG);
  stroke(nieveG);
  ellipse(49.0, 354.5, 54.0, 41.0);
  ellipse(26.5, 354.0, 19.0, 28.0);
  ellipse(538.5, 340.5, 61.0, 35.0);
  ellipse(569.5, 349.0, 51.0, 22.0);
  ellipse(26.0, 339.0, 42.0, 30.0);
  
  //nieve de la mitad
  fill(nieveM);
  stroke(nieveM);
  ellipse(34.5, 470.5, 65.0, 41.0);
  ellipse(78.5, 475.5, 53.0, 25.0);
  ellipse(576.0, 476.0, 46.0, 26.0);
  ellipse(554.5, 482.5, 43.0, 21.0);
  ellipse(559.0, 467.0, 32.0, 24.0);
  ellipse(569.0, 436.5, 22.0, 13.0);
  
  //nieve inferior frontal
  fill(blancoB);
  stroke(blancoB);
  ellipse(40.5, 572.5, 79.0, 53.0);
  ellipse(90.0, 583.0, 66.0, 32.0);
  ellipse(136.0, 587.5, 56.0, 23.0);
  ellipse(134.0, 569.0, 64.0, 40.0);
  ellipse(533.5, 565.0, 127.0, 52.0);
  ellipse(574.5, 582.5, 49.0, 33.0);
  ellipse(469.0, 588.5, 62.0, 21.0);
  ellipse(511.5, 538.0, 39.0, 26.0);
  
  //base montañas
  fill(baseM);
  stroke(baseM);
  triangle(0, 280, 260, 280, 130, 160);
  triangle(400, 280, 600, 280, 500, 180);
  
  //picos helados montañas
   fill (blancoB);
  stroke (blancoB);
  triangle(97, 190, 163, 190, 130, 160);
  triangle(480, 200, 520, 200, 500, 180);
  
  //pata trasera
  fill(pataA);
  stroke(pataA);
  ellipse(437.0, 259.5, 74.0, 147.0);
  ellipse(446.5, 360.0, 47.0, 110.0);
  ellipse(453.5, 430.0, 69.0, 46.0);
  ellipse(463.5, 368.0, 35.0, 114.0);
  ellipse(473.5, 327.0, 31.0, 110.0);
  ellipse(435.5, 409.5, 19.0, 33.0);
  
  
  //muslo trasero
  fill(pataA);
  ellipse(393.0, 182.5, 156.0, 259.0);
  
  //estomago
  fill(baseS);
  stroke(baseS);
  ellipse(371.5, 204.0, 163.0, 298.0);
  
  //hombros y columna
  fill(blancoB);
  stroke(blancoB);
  ellipse(300.0, 219.0, 278.0, 296.0);
  ellipse(304.0, 128.5, 212.0, 183.0);
  
  //pata izquierda frontal con sombra
  fill(pataI);
  stroke(pataI);
  ellipse(211.0, 347.5, 88.0, 169.0);
  ellipse(227.0, 439.5, 78.0, 99.0);
  ellipse(233.0, 495.5, 100.0, 61.0);
  ellipse(169.0, 333.0, 38.0, 18.0);
  ellipse(168.5, 355.0, 37.0, 18.0);
  ellipse(181.5, 391.5, 43.0, 19.0);
  ellipse(253.5, 403.0, 57.0, 182.0);
  
  //pata frontal derecha y pecho
  fill(blancoB);
  stroke(blancoB);
  ellipse(345.0, 367.5, 118.0, 159.0);
  ellipse(327.5, 457.5, 107.0, 91.0);
  ellipse(321.5, 501.0, 133.0, 82.0);
  ellipse(383.5, 454.0, 33.0, 100.0);
  ellipse(287.5, 366.0, 45.0, 16.0);
  ellipse(297.0, 391.5, 48.0, 13.0);
  ellipse(297.5, 379.0, 37.0, 14.0);
  ellipse(398.5, 419.0, 33.0, 70.0);
  ellipse(290.5, 232.5, 295.0, 273.0);
  ellipse(267.5, 230.5, 315.0, 297.0);
  ellipse(257.5, 117.0, 137.0, 142.0);
  ellipse(409.5, 343.0, 41.0, 140.0);
  
  //sombra debajo de la cara
  fill(sombraC);
  stroke(sombraC);
  ellipse(231.0, 220.5, 152.0, 153.0);
  ellipse(175.0, 215.0, 94.0, 100.0);
  ellipse(282.5, 216.5, 103.0, 115.0);
  
  //cara,orejas y cachetes
  fill(blancoB);
  stroke(blancoB);
  ellipse(232.5, 206.0, 149.0, 150.0);
  ellipse(169.0, 199.5, 50.0, 85.0);
  ellipse(300.0, 210.5, 46.0, 85.0);
  ellipse(155.0, 153.0, 56.0, 56.0);
  ellipse(298.0, 154.0, 64.0, 48.0);
  ellipse(170.5, 213.0, 69.0, 92.0);
  ellipse(295.0, 211.5, 60.0, 91.0);
  ellipse(153.0, 138.0, 56.0, 48.0);
  
  //pelos grises de las orejas y almohadillas de las patas
  fill(peloO);
  stroke(peloO);
  ellipse(271.0, 514.5, 28.0, 23.0);
  ellipse(293.5, 528.5, 31.0, 19.0);
  ellipse(325.5, 539.5, 35.0, 15.0);
  ellipse(357.5, 531.5, 25.0, 17.0);
  ellipse(320.0, 536.5, 46.0, 15.0);
  ellipse(153.0, 139.5, 18.0, 9.0);
  ellipse(157.0, 153.0, 20.0, 8.0);
  ellipse(302.0, 146.0, 18.0, 12.0);
  ellipse(304.0, 158.5, 18.0, 11.0);
  ellipse(156.0, 146.5, 16.0, 9.0);
  ellipse(300.5, 154.0, 17.0, 12.0);
  
  //cejas
  fill(cejas);
  stroke(cejas);
  ellipse(191.0, 178.0, 24.0, 14.0);
  ellipse(270.5, 178.5, 19.0, 13.0);
  ellipse(273.0, 179.5, 24.0, 13.0);
  ellipse(235.5, 264.5, 29.0, 21.0);
  
  //sombra de naris y boca
  fill (sombraNA);
  ellipse(221.5, 249.5, 37.0, 33.0);
  ellipse(250.5, 251.0, 37.0, 30.0);
  stroke(192, 194, 196);
  ellipse(239.0, 228.0, 22.0, 54.0);
  ellipse(230.5, 226.5, 23.0, 47.0);
  
  //iris de los ojos
  fill(iris);
  stroke(37, 39, 41);
  ellipse(190.0, 198.5, 28.0, 19.0);
  ellipse(275.0, 202.0, 30.0, 18.0);
  
  //pupila de los ojos
  fill(pupila);
  stroke(pupila);
  ellipse(191.0, 197.5, 22.0, 13.0);
  ellipse(288.0, 204.0, 0.0, 0.0);
  ellipse(275.5, 200.5, 21.0, 13.0);
  
  //barba del oso
  fill(blancoB);
  stroke(blancoB);
  ellipse(195.0, 193.0, 6.0, 6.0);
  ellipse(280.5, 200.0, 7.0, 8.0);
  ellipse(196.5, 195.5, 11.0, 7.0);
  ellipse(190.0, 260.5, 30.0, 33.0);
  ellipse(216.0, 282.5, 22.0, 21.0);
  ellipse(204.5, 274.0, 19.0, 16.0);
  ellipse(241.0, 287.5, 20.0, 13.0);
  ellipse(231.5, 284.0, 25.0, 18.0);
  ellipse(259.0, 284.0, 18.0, 10.0);
  ellipse(265.5, 276.5, 37.0, 5.0);
  ellipse(253.0, 283.5, 30.0, 7.0);
  ellipse(267.5, 273.5, 15.0, 29.0);
  ellipse(281.5, 267.0, 19.0, 14.0);
  ellipse(290.0, 257.5, 22.0, 13.0);
  
  //detalles claros de la nariz
  fill(cejas);
  stroke(cejas);
  ellipse(221.5, 249.0, 27.0, 26.0);
  ellipse(247.0, 244.0, 0.0, 0.0);
  ellipse(251.0, 250.0, 28.0, 22.0);
  ellipse(238.5, 233.5, 21.0, 43.0);
  ellipse(232.0, 229.5, 16.0, 39.0);
  ellipse(238.0, 274.5, 32.0, 13.0);
  
  //nariz
  fill(nariz);
  stroke(nariz);
  ellipse(236.5, 252.5, 23.0, 23.0);
  ellipse(228.5, 252.5, 17.0, 21.0);
  ellipse(256.0, 263.0, 0.0, 0.0);
  ellipse(245.0, 255.0, 14.0, 18.0);
  ellipse(414.0, 297.0, 0.0, 0.0);
  ellipse(235.5, 250.0, 41.0, 24.0);
  
  //brillo de la nariz
  fill(narizB);
  stroke(narizB);
  ellipse(236.0, 250.5, 32.0, 3.0);
  
  //garras
  fill(garraz);
  stroke(garraz);
  ellipse(196.5, 505.5, 5.0, 15.0);
  ellipse(215.5, 516.0, 5.0, 20.0);
  ellipse(235.5, 519.5, 3.0, 15.0);
  ellipse(250.0, 516.0, 6.0, 20.0);
  ellipse(272.0, 506.5, 6.0, 19.0);
  ellipse(297.0, 520.5, 6.0, 25.0);
  ellipse(323.5, 530.0, 7.0, 22.0);
  ellipse(351.5, 525.0, 7.0, 18.0);
  ellipse(430.0, 447.5, 6.0, 21.0);
  ellipse(446.5, 454.5, 7.0, 23.0);
  ellipse(465.0, 455.0, 6.0, 20.0);
  ellipse(477.0, 450.5, 6.0, 17.0);
  
  //lengua
  fill(lengua);
  stroke(lengua);
  ellipse(235.5, 270.0, 27.0, 10.0);
}
