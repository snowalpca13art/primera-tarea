//Alejandra Lizcano Gomez 202420603

//Este codigo para el gradiente fue modificado de la pagina de basics de color de processing y simplificado 
//con la ayuda de gemini porque necesitaba una explicacion y no habian muchos tutriales del tema.

color topColor = color(229,243,255);   // azul claro
color bottomColor = color(41,109,224); // azul oscuro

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
}
