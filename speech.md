# Roteiro de falas — Análise de Componentes Principais

Roteiro de apoio para acompanhar os slides. As falas podem ser divididas entre os apresentadores conforme o tempo e a preferência do grupo.

## Slide 1 — Análise de Componentes Principais

Bom dia/boa tarde. Nós vamos apresentar a Análise de Componentes Principais, ou PCA. Primeiro, vamos construir a intuição geométrica e explicar a matemática por trás do método. Depois, mostramos como aplicar o PCA em Python usando o conjunto de dados Wisconsin.

## Slide 2 — Por que reduzir a dimensionalidade?

Cada atributo acrescenta uma dimensão ao espaço em que os dados estão. Quando existem muitas dimensões, o espaço cresce rapidamente e os dados podem ficar esparsos, o que dificulta a visualização e algumas análises. Além disso, várias medidas podem carregar informações parecidas. O PCA procura resumir os dados em menos variáveis, preservando o máximo possível da variação presente neles.

## Slide 3 — Intuição geométrica: mudar os eixos

Neste desenho, os pontos estão mais espalhados em uma direção diagonal do que nas direções dos eixos originais. O PCA cria novos eixos alinhados com essa dispersão. A primeira componente, PC1, aponta para a direção de maior variação; a segunda, PC2, é perpendicular e captura a maior variação que ainda resta. Se mantivermos ambas, só mudamos a base. Se descartarmos uma delas, reduzimos a dimensão, mas perdemos parte da informação.

## Slide 4 — Três medidas, três perguntas

Antes de entrar no PCA, vale distinguir três medidas. A variância descreve o espalhamento de uma variável. A covariância indica se duas variáveis tendem a variar juntas, mas seu valor depende das unidades. A correlação também descreve a associação linear, porém fica entre menos um e um e não tem unidade, então facilita comparar escalas. Uma correlação zero indica ausência de associação linear, mas não descarta uma relação não linear.

## Slide 5 — Preparação: centralizar e padronizar

Centralizar significa subtrair a média de cada atributo. Isso coloca a média da coluna em zero, sem mudar sua unidade nem seu espalhamento. Padronizar também divide pelo desvio padrão, deixando os atributos em escalas comparáveis. A centralização é parte da preparação usual do PCA; padronizar é especialmente importante quando as medidas usam unidades ou escalas diferentes e não queremos que uma delas domine por causa da magnitude.

## Slide 6 — A matriz de covariância

Vamos acompanhar um exemplo pequeno com três observações e dois atributos. Primeiro, subtraímos a média de cada coluna. Em seguida, multiplicamos a matriz centralizada pela sua transposta e dividimos por (n-1), que neste exemplo é dois. O resultado é a matriz de covariância: a diagonal guarda as variâncias de cada atributo e os outros elementos guardam as covariâncias entre eles. Essa matriz resume o espalhamento e como os atributos variam em conjunto.

## Slide 7 — O que os autovalores e autovetores representam?

Os autovetores da matriz de covariância definem direções possíveis para os novos eixos. O autovalor associado mede quanta variância existe naquela direção, considerando o autovetor com comprimento um. A equação mostrada relaciona os dois. Como queremos primeiro a direção que preserva mais variação, começamos pelo autovetor associado ao maior autovalor: essa é a PC1.

## Slide 8 — Como encontrar a direção de PC1?

Podemos imaginar a busca por PC1 como uma comparação entre direções. Escolhemos uma direção unitária, projetamos cada ponto nela e medimos o espalhamento das projeções. Repetimos essa ideia para as direções possíveis. A melhor direção é aquela em que as projeções têm a maior variância. No próximo slide, vamos reescrever essa variância usando a matriz de covariância.

## Slide 9 — Da projeção à variância: quatro passos

Chamamos de (z) o conjunto das projeções, calculado multiplicando os dados centralizados por uma direção (w). A variância de (z) pode ser escrita como o produto de (z) pela sua transposta, dividido por (n-1). Substituindo (z) pela projeção e reorganizando os termos, reconhecemos a matriz de covariância. Assim, a variância projetada é (w) transposto, vezes (S), vezes (w). Encontrar PC1 vira maximizar essa expressão com a restrição de que (w) tenha comprimento um.

## Slide 10 — Por que a solução é um autovetor?

Para maximizar a variância respeitando a restrição de comprimento, usamos o método dos multiplicadores de Lagrange. Ao derivar e igualar a zero, chegamos à equação (S w = \lambda w), que é justamente a definição de autovetor e autovalor. Portanto, as direções principais são autovetores da matriz de covariância. Ordenamos os autovalores do maior para o menor: o maior fornece PC1, e os seguintes fornecem as próximas componentes.

## Slide 11 — Transformação matricial

Ordenamos os autovetores pelo autovalor e escolhemos quantas componentes manter. Os primeiros (k) autovetores formam a matriz (W_k), que define os novos eixos. Multiplicando por ela os dados centralizados, obtemos (Z), as coordenadas das observações nesses eixos.

No exemplo Wisconsin, a operação transforma uma matriz de 569 por 30 em outra de 569 por 2: preservamos as observações e resumimos cada uma por PC1 e PC2. Se quisermos reconstruir os dados originais, obtemos apenas uma aproximação quando descartamos componentes; se houve padronização, também precisamos desfazê-la.

## Slide 12 — Exemplo completo: de 2 atributos para PC1

Na matriz de covariância do exemplo, os autovalores são 1,5 e 0,5. A primeira direção concentra três vezes a variância da segunda. Como os atributos têm covariância positiva, a PC1 combina os dois com pesos iguais.

Projetamos cada ponto nessa direção e reduzimos suas duas coordenadas a uma. As projeções são menos raiz de 2, 1 sobre raiz de 2 e 1 sobre raiz de 2. A PC1 preserva 75% da variância total; os outros 25% estavam na PC2.

## Slide 13 — Como escolher o número de componentes?

Cada autovalor indica a variância de uma componente. Dividindo-o pela soma dos autovalores, obtemos sua proporção explicada; somando as proporções, vemos a variância acumulada no gráfico.

A quantidade de componentes depende do objetivo. Neste conjunto, duas retêm 63,2% da variância e dez retêm 95,2%. Manter duas facilita a visualização e reduz mais os dados; manter mais preserva mais variação, mas comprime menos.

## Slide 14 — Exemplo Wisconsin: de 30 atributos a 2 componentes

O conjunto Wisconsin tem 569 observações e 30 atributos numéricos medidos em imagens de núcleos celulares. São dez medidas, como raio e textura, cada uma descrita pela média, pelo erro padrão e pelo pior valor.

O gráfico projeta as observações nas duas primeiras componentes para facilitar a visualização. As cores mostram os diagnósticos conhecidos, mas o PCA calcula os eixos usando apenas os atributos, sem consultar esses rótulos. As duas componentes preservam 63,2% da variância; isso não mede a precisão de um diagnóstico.

## Slide 15 — O mesmo fluxo em Python: PCA do Wisconsin

O código carrega os atributos em `X` e usa `StandardScaler` para centralizar e padronizar as variáveis, que têm escalas diferentes. Depois, `PCA(n_components=2)` solicita duas componentes, e `fit_transform` calcula os eixos e projeta os dados. As coordenadas reduzidas ficam em `Z`.

Assim, a matriz passa de 569 por 30 para 569 por 2. A soma de `explained_variance_ratio_` mostra que essas componentes preservam cerca de 63,2% da variância. Esse número não representa a acurácia de um classificador.

## Slide 16 — Aplicações, vantagens e limitações

O PCA reduz o número de variáveis, facilita visualizações e pode ser usado em compressão de imagens e bioinformática. Mas é sensível à escala e a valores atípicos, resume relações lineares e pode gerar componentes difíceis de interpretar.

Além disso, preservar variância não garante manter a informação mais útil para classificar. Em resumo, o PCA representa os dados em menos dimensões, e sua utilidade depende do objetivo da análise.

## Encerramento

Concluímos a apresentação mostrando como o PCA reduz dimensões ao preservar variância, com um exemplo em Python. Obrigado pela atenção. Podemos responder às perguntas.
