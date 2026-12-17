# PCA — apresentação em LaTeX Beamer
Importe o ZIP como projeto no Overleaf e defina `PCA.tex` como documento principal. Compile com pdfLaTeX. Localmente: execute `pdflatex PCA.tex` duas vezes para atualizar a numeração.

O notebook `PCA_demonstracao.ipynb` pode ser aberto no Google Colab.

## Release automática

Cada push na branch `main` compila `PCA.tex` e publica `PCA.pdf` na release `Nightly` (tag `nightly`). A release é atualizada automaticamente pelo GitHub Actions.

## Referências
- Jolliffe, I. T.; Cadima, J. (2016). Principal component analysis: a review and recent developments. https://doi.org/10.1098/rsta.2015.0202
- Scikit-learn, PCA: https://scikit-learn.org/stable/modules/generated/sklearn.decomposition.PCA.html
- Dataset Wisconsin: https://scikit-learn.org/stable/modules/generated/sklearn.datasets.load_breast_cancer.html
- Scikit-learn, PCA on Iris Dataset: https://scikit-learn.org/stable/auto_examples/decomposition/plot_pca_iris.html (BSD-3-Clause).
- Denis Boigelot e Imagecreator, Correlation examples2, Wikimedia Commons, CC0.
- Nicoguaro, GaussianScatterPCA, Wikimedia Commons, CC BY 4.0.
- Scikit-learn, Faces recognition example using eigenfaces (BSD-3-Clause).
- Gráficos Wisconsin e variância acumulada: cálculo próprio com NumPy, scikit-learn e Matplotlib.
