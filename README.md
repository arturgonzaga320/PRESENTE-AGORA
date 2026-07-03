# O PRESENTE, O AGORA.
Em tempos de excesso de informação, tudo acontece ao mesmo tempo. Não dá mais. Temos que parar e ouvir. 

O projeto trabalha com a falta do estar presente no cotidiano. A tendência global e sistemática de preocupação, saber de tudo o que está acontecendo no mundo - FOMO. Assim como o extremo oposto: a longos períodos de exposição à informações e vídeos verticais aleatórios, na busca de uma dose a mais de prazer - estímulo excessivo de dopamina, oxitocina, Doom Scrolling.

O trabalho propõe desacelerar. O discurso de Ulysses Silveira Guimarães durante a promulgação da Constituição da República Federativa do Brasil de 1988, é reproduzido com o início do programa. É capturada a imagem de vídeo da câmera vinculada ao programa. Há cálculo simples que deduz a diferença do frame atual para o frame anterior. Caso a diferença seja maior que 2%, é uma indicação de grande mudança/movimento, com isso, a frequência do áudio é aumentada, de forma que fique incompreensível.

<h3> PORQUE ULYSSES GUIMARÃES? </h3>
Pelo momento atual do Brasil. Onde, diante de tantos escândalos, estamos sendo lesados pela recorrência de tantos crimes. Há uma perda de sensibilidade e dos valores como o marco que foi a Constituição de 1988. <strong>Ódio e nojo à ditadura.</strong> <br><br>
O áudio não é definitivo. Pode ser substituído por outros discursos, músicas, poemas e afins para instigar outras reflexões como amor, autoconhecimento, respeito, entre outros. Segue algumas alternativas de áudios: <br><br>
<ul>
  
  <li>“Torto Arado”, audiobook;</li>
  
  <li>Discurso de Ailton Krenak na Assembleia Constituinte, 1987;</li>
  
  <li>“Ouro”, Anitta;</li>
  
  <li>Relatos pessoais;</li>
  
  <li>“Isso é deus”, Anavitória e Rubel;</li>

  <li>Áudios corriqueiros de “Bom dia”, “Eu te amo”.</li>
</ul>






<h3>ASPECTOS VISUAIS DO PROGRAMA</h3>
<strong> Motion Blur.</strong> É possível ver o rastro do frame anterior. Com isso, quando a pessoa está em constante movimento, só é possível ver o “borrão” no vídeo, como se não estivesse presente. O efeito é possível devido ao fill com opacidade reduzida de 12,5% a cada ciclo de draw(). Outro aspecto que colabora para perpetuar o borrão é a taxa de atualização reduzida -  <strong>framerate(12)</strong>.<br><br>

<strong> Grade de pixel.</strong> Algoritmo de Daniel Shiffman. Monta uma grade de pixels. A cor de cada pixel é capturada da webcam, há um cálculo simples para definir qual a intensidade de branco que aquela cor é referente - por isso a imagem final é em PB. Quanto maior é o tamanho do pixel, menor é a resolução da imagem final, característica que será explorada no desenvolvimento do projeto.
