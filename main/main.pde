// Importe as bibliotecas de vídeo e áudio:
// ' Sketch > Importar Biblioteca > Manage Libraries... '

import processing.video.*; // Video Library for Processing 3 2.0 | by The Processing Foundation
import processing.sound.*; // Sound 2.4.0 | by The Processing Foundation

// Size of each cell in the grid
int videoScale = 2;

// Number of columns and rows in the system
int cols, rows;

// Variable for capture device
Capture video;
SoundFile discurso;

// PARA DETECTAR MUDANÇ
float[] brilhoAnterior;  // Array para guardar o frame anterior
float mudancaTotal = 0;  // Variável que dirá o QUANTO o frame mudou (0 a 100%)
// ---------------------------------------------

void setup() {

  size(640, 480);
  frameRate(12);

  /* GRADE */
  // Initialize columns and rows
  cols = width / videoScale;
  rows = height / videoScale;

  /* VÍDEO */
  // Construct the Capture object
  video = new Capture(this, cols, rows);
  video.start();
  
  /* AÚDIO */
  discurso = new SoundFile(this, "Ulysses_Guimarães.mp3");
  discurso.loop();

  /* SENSIBILIDADE*/
  // Inicializa o array do frame anterior com o tamanho da grade
  brilhoAnterior = new float[cols * rows];

  background(0);
}

void captureEvent(Capture video) {
  video.read();
}

void draw() {

  /* MOTION BLUR */
  rectMode(CORNER);
  fill(0, 5); // NÃO SOBREESCREVE TOTALMENTE O FRAME
  noStroke();
  rect(0, 0, width, height);

  /* CAPTURA IMAGEM DA CAMERA */
  video.loadPixels();

  // Reseta o acumulador de mudança a cada frame
  float somaDiferencas = 0;

  // Loop das columns
  for (int i = 0; i < cols; i++) {
    // Loop das rows
    for (int j = 0; j < rows; j++) {
      // Localiza o pixel
      int x = i*videoScale;
      int y = j*videoScale;

      // Reverse the column to mirro the image.
      int loc = (video.width - i - 1) + j * video.width;

      color c = video.pixels[loc];

      float brilhoAtual = brightness(c);

      // CALCULA A MUDANÇA: Diferença entre o brilho atual e o do frame anterior
      float diferenca = abs(brilhoAtual - brilhoAnterior[loc]);
      somaDiferencas += diferenca; // Acumula a diferença

      // SALVA O BRILHO ATUAL para ser o "anterior" no próximo frame
      brilhoAnterior[loc] = brilhoAtual;

      // Tamanho do retangulo a partir da sua intensidade de brilho
      // Maior brilho, maior tamanho. Brilho pequeno/escuro, tamanho pequeno
      float sz = (brightness(c)/255) * videoScale;

      rectMode(CENTER);
      fill(255);
      noStroke();
      rect(x + videoScale/2, y + videoScale/2, sz, sz);
    }
  }
  mudancaTotal = (somaDiferencas / (cols * rows)) / 255 * 100;

  /* MODIFICA O AÚDIO */
  if (mudancaTotal > 2.0) {
    // Se houver mudança maior que 2%, a velocidade/frequência escala para um valor alto
    discurso.rate(4);
  } else {
    // Se o frame estiver estático, o áudio volta a rodar na velocidade e frequência normal
    discurso.rate(1.0);
  }

  println("Estático. Mudança: " + nf(mudancaTotal, 0, 2) + "%");
}
