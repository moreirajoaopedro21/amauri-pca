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

Depois de calcular os autovetores, colocamos em ordem decrescente de autovalor: primeiro a direção que explica mais variância, depois a segunda, e assim por diante. Em seguida, escolhemos quantas componentes queremos manter. Se escolhermos (k), reunimos os primeiros (k) autovetores nas colunas da matriz (W_k). Ela funciona como uma nova base para representar os dados.

Multiplicamos os dados centralizados (X_c) por essa base e obtemos (Z). As dimensões ajudam a acompanhar a operação: se temos (n) observações e (p) atributos, (X_c) tem tamanho (n \times p), (W_k) tem tamanho (p \times k), e (Z) fica com tamanho (n \times k). No caso Wisconsin, por exemplo, a projeção transforma uma tabela de 569 por 30 em outra de 569 por 2. Cada linha continua sendo uma observação; agora ela é descrita pelas coordenadas PC1 e PC2.

Se precisarmos voltar às variáveis originais, usamos essas coordenadas e os mesmos autovetores para reconstruir uma aproximação. Quando (k<p), as direções que descartamos não entram nessa reconstrução. Se os dados foram padronizados, também precisamos desfazer essa escala e recolocar as médias originais.

## Slide 12 — Exemplo completo: de 2 atributos para PC1

Vamos retomar a matriz de covariância do exemplo: os dois atributos têm variância 1 e covariância 0,5. Os autovalores são 1,5 e 0,5. Isso significa que a primeira direção concentra três vezes a variância da segunda. Como a covariância é positiva, os atributos tendem a aumentar juntos; por isso, o autovetor da PC1 tem pesos iguais para os dois atributos: ((1,1)/\sqrt{2}).

Para reduzir os dados, fazemos o produto interno de cada observação centralizada com esse vetor. Assim, cada ponto que antes tinha duas coordenadas passa a ter apenas uma. Neste exemplo, as projeções são (-\sqrt{2}), (1/\sqrt{2}) e (1/\sqrt{2}). A variância explicada pela PC1 é (1{,}5/(1{,}5+0{,}5)), ou 75%. Portanto, a redução elimina uma dimensão e preserva três quartos da variância total; o quarto restante estava na PC2.

## Slide 13 — Como escolher o número de componentes?

O autovalor de cada componente mede a variância naquela direção. Para obter a proporção explicada por uma componente, dividimos seu autovalor pela soma de todos os autovalores. Depois, somamos essas proporções na ordem das componentes e temos a variância explicada acumulada. É essa soma que aparece no gráfico: ela nunca diminui, porque cada novo componente acrescenta uma parcela de variância.

Não existe um único número de componentes que sirva para toda análise. Podemos definir uma meta de variância acumulada, observar onde o gráfico passa a crescer mais devagar e, principalmente, considerar para que os dados serão usados. Neste conjunto, duas componentes retêm 63,2% da variância e dez retêm 95,2%. Usar duas facilita a visualização e comprime bastante os dados; usar mais preserva uma parte maior da variação original, mas reduz menos a dimensão.

## Slide 14 — Exemplo Wisconsin: de 30 atributos a 2 componentes

Agora aplicamos a ideia ao conjunto Wisconsin de diagnóstico de câncer de mama. Ele contém 569 observações e 30 atributos numéricos calculados a partir de imagens de núcleos celulares. São dez medidas, entre elas raio, textura, perímetro e área; para cada medida, há três versões: média, erro padrão e pior valor. Isso resulta em (10 \times 3 = 30) atributos por observação.

O gráfico mostra as observações depois da projeção nas duas primeiras componentes. Essa redução torna possível visualizar os dados em um plano, embora deixemos de fora parte da variação. As cores mostram os diagnósticos conhecidos, mas o PCA não recebe esses rótulos para encontrar PC1 e PC2: ele calcula os eixos usando somente os atributos. Com duas componentes, preservamos 63,2% da variância presente nas 30 variáveis. Esse percentual descreve o quanto da variação foi mantido, não o quanto o diagnóstico foi previsto corretamente.

## Slide 15 — O mesmo fluxo em Python: PCA do Wisconsin

Vamos percorrer o código. Primeiro, carregamos o conjunto Wisconsin e guardamos em `X` a matriz com os atributos. O objeto também contém os nomes das variáveis, que aparecem na impressão dos quatro primeiros nomes. Em seguida, `StandardScaler` centraliza cada coluna e divide pelo desvio padrão. Essa etapa é importante aqui porque medidas como área e textura podem ter escalas diferentes; sem padronizar, as variáveis de maior magnitude poderiam influenciar mais o cálculo.

Depois criamos `PCA(n_components=2)` para solicitar duas componentes. A chamada `fit_transform` faz duas coisas: calcula as direções principais a partir dos dados padronizados e projeta cada observação nessas direções. As novas coordenadas ficam em `Z`. A forma da matriz muda de 569 por 30 para 569 por 2: mantemos as 569 observações e reduzimos a descrição de 30 atributos para duas componentes.

Por fim, somamos `explained_variance_ratio_` para ver a variância explicada pelas duas componentes. O resultado é aproximadamente 63,2%; os 36,8% restantes estão nas direções que não aparecem nessa projeção. Mais uma vez, essa soma não é uma medida de acurácia. Se quiséssemos avaliar um modelo de classificação, precisaríamos treinar e avaliar esse modelo separadamente.

## Slide 16 — Aplicações, vantagens e limitações

O PCA é útil quando queremos trabalhar com uma representação menor dos dados. Isso pode reduzir o custo de algumas etapas posteriores, facilitar a visualização em duas ou três dimensões e ajudar em aplicações como compressão de imagens e bioinformática. As componentes também ficam sem correlação linear entre si, o que pode ser conveniente em algumas análises.

Há limitações importantes. O resultado depende da escala das variáveis, então a preparação precisa ser adequada ao problema. Valores atípicos podem influenciar as direções calculadas porque o PCA busca maximizar variância. O método resume relações lineares e as componentes são combinações dos atributos originais, o que às vezes dificulta explicar o significado de cada eixo. E, principalmente, uma direção com muita variância não necessariamente contém a informação mais útil para prever uma classe.

Então, a mensagem final é: o PCA encontra novas direções que resumem a variação dos dados e permite representá-los com menos dimensões. Ele é uma ferramenta de redução e exploração, mas precisamos avaliar se essa redução atende ao objetivo da análise.

## Encerramento

Com isso, concluímos a apresentação. Vimos a intuição de mudar os eixos, a relação entre variância e autovetores e um exemplo de redução do conjunto Wisconsin em Python. Obrigado pela atenção. Podemos responder às perguntas.
