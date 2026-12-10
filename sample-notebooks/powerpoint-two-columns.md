---
title: "Iris Measurements"
author: "Jupyter + Pandoc example"
format: pptx
---

## Introduction

This is an ordinary single-column slide.

- Point 1
- Point 2

## Compare the species

:::: {.columns}

::: {.column}
**Measurements**

- The Iris dataset records sepal and petal measurements for three species: setosa, versicolor, and virginica.
- The scatter plot compares sepal width on the horizontal axis with sepal length on the vertical axis.
:::

::: {.column}
**How to read the chart**

- Each point represents one flower.
- Setosa tends to form a distinct cluster, while versicolor and virginica show overlap.
:::

::::

## Takeaways (Option 1: Text + Image Caption)

:::: {.columns}

::: {.column}
**What the data suggests**

- Sepal measurements vary by species, and the scatter plot makes those differences visible.
- Use both axes and the color legend to compare groups rather than relying on one point.
:::

::: {.column}
![My Image: Rocket-Ship](./Rocket-Ship.png){height=3in}
:::

::::


## Takeaways (Option 2: True Comparison Layout)

:::: {.columns}

::: {.column}
What the data suggests

| Key Points |
|:---|
| Sepal measurements vary by species, and the scatter plot makes those differences visible. |
| Use both axes and the color legend to compare groups rather than relying on one point. |
:::

::: {.column}
My Image

![](./Rocket-Ship.png){height=3in}
:::

::::

## Takeaways (Option 3: Two Content + Image Caption)

:::: {.columns}

::: {.column}
**What the data suggests**

- Sepal measurements vary by species, and the scatter plot makes those differences visible.
- Use both axes and the color legend to compare groups rather than relying on one point.
:::

::: {.column}
![My Image: Rocket-Ship](./Rocket-Ship.png){height=3in}
:::

::::

## Conclusion

- Multi-columns are easy.

