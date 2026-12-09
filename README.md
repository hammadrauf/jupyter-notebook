# Jupyter-notebook
A Container image with Jupyter-Notebook. It is specially customized for Python, Pandas, Seaborn, GNU-Octave, SageMath, Latex and PDF. It uses mini-conda for managing Python libraries. All conda packages are installed in Base venv.
  
Use it on a Windows/Mac or Linux Host computer. Use Docker or Podman. Any Folder can be used as Volume for Notebooks. 

## Using from Inside VSCode (with CoPilot)
This Container Image can be used from VSCode with following Extensions:
- Github Copilot (From Github)
- Github Copilot Chat (From Github)
- Container Tools (From Microsoft)
- Jupyter (From Microsoft)
- Screen shot of VSCode extensions:
    - ![Screen-shot showing VSCode Extensions used](./images/VScode-extensions-used.png)

## Suggestions on How to Use it with Copilot
Although this video uses a different container (and VSCode extensions) for Jupyter, but the concepts, and usage idea is similar. You can use the CoPilot interface in VSCode Extensions to help you in generation of Jupyter Notebooks.
- **<u>Attention</u>**: The Video below uses a different Container service, that may be paid, and non-free. This video is linked here only for suggesting how this free Container may also be used.
- Video Link [https://learn.microsoft.com/en-us/shows/github-copilot-series/using-copilot-with-jupyter-notebooks](https://learn.microsoft.com/en-us/shows/github-copilot-series/using-copilot-with-jupyter-notebooks)
    - [![Video suggesting how to use Copilot in VSCode for Jupyter](https://img.youtube.com/vi/QS_bh-3qKdw/0.jpg)](https://www.youtube.com/watch?v=QS_bh-3qKdw)


## Download from Quay.io
- [https://quay.io/repository/hammadrauf/jupyter-notebook](https://quay.io/repository/hammadrauf/jupyter-notebook)
```
podman pull quay.io/hammadrauf/jupyter-notebook
# OR
docker pull quay.io/hammadrauf/jupyter-notebook
```

## Download from Dockerhub (Docker.io)
- [https://hub.docker.com/r/hammadrauf/jupyter-notebook](https://hub.docker.com/r/hammadrauf/jupyter-notebook)
```
docker pull docker.io/hammadrauf/jupyter-notebook
# OR
podman pull docker.io/hammadrauf/jupyter-notebook
```


## How to Launch the Container Image

You can run the container and mount a local directory for your notebooks using the following command (replace <local-notebooks-dir> with the path on your machine where you want to store notebooks):

- With Docker:
    ```
    docker run -p 8888:8888 -v <local-notebooks-dir>:/workspace/notebooks docker.io/hammadrauf/jupyter-notebook
    ```

- With Podman:
    ```
    podman run -p 8888:8888 -v <local-notebooks-dir>:/workspace/notebooks quay.io/hammadrauf/jupyter-notebook
    ```
    ```
    podman run --name jupyter01 -d -p 8888:8888 -v C://Users//XXX//Source//jupyter-notebooks:/workspace/notebooks -e JUPYTER_BASE_URL=/jupyter quay.io/hammadrauf/jupyter-notebook
    ```

Then open [http://localhost:8888](http://localhost:8888) in your browser, or start a *.ipynb jupyter notebook in VSCode.
  
By default, no token is required to access the Jupyter Notebook.

### Optional: Set a Jupyter Token

Jupyter Server/Notebook Supports Token for security. A Token is a HexaDecimal number. To require a token for access, set the `JUPYTER_TOKEN` environment variable:

- With Docker:
    ```
    docker run -p 8888:8888 -v <local-notebooks-dir>:/workspace/notebooks -e JUPYTER_TOKEN=yourtoken docker.io/hammadrauf/jupyter-notebook
    ```

- With Podman:
    ```
    podman run -p 8888:8888 -v <local-notebooks-dir>:/workspace/notebooks -e JUPYTER_TOKEN=yourtoken quay.io/hammadrauf/jupyter-notebook
    ```
    ```
    podman run --name jupyter01 -d -p 8888:8888 -v C://Users//XXX//Source//jupyter-notebooks:/workspace/notebooks -e JUPYTER_TOKEN=yourtoken -e JUPYTER_BASE_URL=/jupyter quay.io/hammadrauf/jupyter-notebook
    ```
    ```
    podman run --name jupyter01 --pull always -d -p 8888:8888 -v /home/USERNAME/jupyter-notebooks:/workspace/notebooks docker.io/hammadrauf/jupyter-notebook:latest
    ```

Then open [http://localhost:8888](http://localhost:8888) in your browser and enter the token if prompted. Or start a *.ipynb jupyter notebook in VSCode.

## Sample Jupyter Notebooks
There are 5 sample Jupyter Notebooks (*.ipynb) files included. Place them in your Folder that you are mapping to Container volume /workspace/notebooks.
1. [sample-notebooks/Titanic.ipynb](./sample-notebooks/Titanic.ipynb) - Use Python Kernel for this.
1. [sample-notebooks/RunShell.ipynb](./sample-notebooks/RunShell.ipynb) - Use Python Kernel for this.
1. [sample-notebooks/Matrices_&_Determinants.ipynb](./sample-notebooks/Matrices_&_Determinants.ipynb) - Use Octave Kernel for this.
1. [sample-notebooks/Solving-Linear-Equations - with visible latex.ipynb](./sample-notebooks/Solving-Linear-Equations%20-%20with%20visible%20latex.ipynb) - Use Octave Kernel for this.
1. [sample-notebooks/Solving-Linear-Equations - with hidden latex.ipynb](./sample-notebooks/Solving-Linear-Equations%20-%20with%20hidden%20latex.ipynb) - Use Octave Kernel for this.
1. [sample-notebooks/The 5-core partitions.ipynb](./sample-notebooks/The%205-core%20partitions.ipynb) - Use SageMath Kernel for this. [Reference: Sagemath-Notebooks](https://github.com/subhajitbn/Sagemath-Notebooks)
1. [sample-notebooks/SageMath-Play-Integers.ipynb](./sample-notebooks/SageMath-Play-Integers.ipynb) - Use Sage Kernel for this. [Reference: SageMath Good Video Series](https://www.youtube.com/watch?v=4QZwb_0OOxY&list=PLyqSpQzTE6M-4YsNKnIOJeR0PVUfy8qoQ&index=18)
1. [sample/SageMath-Solving Equations & Plots.ipynb](./sample-notebooks/SageMath-Solving%20Equations%20%26%20Plots.ipynb) - Use Sage Kernel for this. [Reference: SageMath Good Video Series](https://www.youtube.com/watch?v=4QZwb_0OOxY&list=PLyqSpQzTE6M-4YsNKnIOJeR0PVUfy8qoQ&index=18)

## Using Latex
When using Latex in your notebooks, that may eventually be converted to PDF files, make sure to use strict Latex syntax. The Latex to PDF converter used in this Container (nbconvert with xelatex) is particularly sensitive to extra 'Space' characters.
  
If you encounter error when converting a notebook to PDF make sure the Latex expressions you may have used in that notebook do not use unnecessary Spaces.


## Version 2.1.0

## Using Quarto with Jupyter-notebook
- Since version 2.1.0, Quarto is also packaged in the container image.
- Quarto can be used to generate PDF, HTML, Blogs, Interactive Web Pages, Presentation Slides, etc. from your Jupyter Notebooks-Labs. 
- It can be used in the container terminal (Command line).
- When a Python notebook is active, its Help menu includes links to the Quarto guides.

- [Quarto with Jupyter](https://quarto.org/docs/tools/jupyter-lab.html)
- [Quarto documentation](https://quarto.org/docs/guide/)

### Examples - Using Quarto and Pandoc with Jupyter

Quarto can render Jupyter notebooks and uses Pandoc to convert the rendered
content to the requested format. The complete examples are in
[sample-notebooks](./sample-notebooks). Run the HTML and slide commands in the
container terminal from that directory; run the book command from
`sample-notebooks/book`. Quarto executes notebook code during rendering.

Check that Quarto and its bundled Pandoc are available:

```bash
quarto check
quarto pandoc --version
```

#### Interactive HTML page (JavaScript)

The complete [analysis notebook](./sample-notebooks/analysis.ipynb) contains
this Python cell. Plotly's HTML output includes JavaScript, so readers can
zoom, pan, and inspect points in the generated page. Install Plotly in the
notebook's Python environment first if it is not already available
(`python -m pip install plotly`).

```python
import plotly.express as px

df = px.data.iris()
fig = px.scatter(
    df,
    x="sepal_width",
    y="sepal_length",
    color="species",
    title="Iris measurements",
)
fig.show()
```

Render the notebook as an HTML page:

```bash
quarto render analysis.ipynb --to html
```

Open the resulting `analysis.html` in a browser or host it as a static web
page. Keep any adjacent resource directory generated by Quarto alongside the
HTML file when hosting it.

#### PowerPoint slides

Render the same notebook to a PowerPoint file:

```bash
quarto render analysis.ipynb --to pptx
```

For a presentation with more control over slide boundaries, use the included
[slides.qmd](./sample-notebooks/slides.qmd). It uses headings to organize
slides and executable Python cells for content:

````markdown
---
title: "Iris measurements"
format: pptx
jupyter: python3
---

# The data

```{python}
import plotly.express as px
df = px.data.iris()
df.head()
```

# Compare species

```{python}
fig = px.scatter(df, x="sepal_width", y="sepal_length", color="species")
fig.show()
```
````

Render it with:

```bash
quarto render slides.qmd
```

For a PowerPoint example with two side-by-side columns, use this
[Markdown source](./sample-notebooks/powerpoint-two-columns.md). Its tables
place the two text columns next to each other on each slide. Generate the
PowerPoint from the `sample-notebooks` directory:

```bash
pandoc powerpoint-two-columns.md -o powerpoint-two-columns.pptx
```

The generated [PowerPoint example](./sample-notebooks/powerpoint-two-columns.pptx)
is included alongside its source.

#### Book-style PDF

For a book with multiple chapters, use the included Quarto book project. Its
configuration is in
[`book/_quarto.yml`](./sample-notebooks/book/_quarto.yml), its opening chapter
is [`book/index.qmd`](./sample-notebooks/book/index.qmd), and the notebook
chapters are
[`01-introduction.ipynb`](./sample-notebooks/book/chapters/01-introduction.ipynb)
and
[`02-analysis.ipynb`](./sample-notebooks/book/chapters/02-analysis.ipynb).
Chapters can be Quarto Markdown files (`.qmd`) or Jupyter notebooks (`.ipynb`):

```text
book/
├── _quarto.yml
├── index.qmd
└── chapters/
    ├── 01-introduction.ipynb
    └── 02-analysis.ipynb
```

Set up `book/_quarto.yml`:

```yaml
project:
  type: book

book:
  title: "A Notebook Book"
  chapters:
    - index.qmd
    - chapters/01-introduction.ipynb
    - chapters/02-analysis.ipynb

format:
  pdf:
    documentclass: book
    toc: true
    number-sections: true
    pdf-engine: xelatex
```

Add the book's opening content to `index.qmd`, then render from the `book`
directory:

```bash
quarto render --to pdf
```

PDF rendering requires a LaTeX installation; `xelatex` is selected above.
Quarto runs the notebooks, then uses Pandoc as part of the conversion pipeline.
For direct Pandoc use on the included
[slides.md](./sample-notebooks/slides.md) (without notebook execution), run
`pandoc slides.md -o slides.pptx` from `sample-notebooks`. Use Quarto for
notebook execution and interactive HTML; direct Pandoc conversion does not
execute notebook code and does not preserve JavaScript-based interactivity in
PowerPoint or PDF output.
