# A Proof of Uthkarsha's Conjecture on Minimal Recurrences for Triangular-Lattice Rectangles

**gqieyib** · Preprint 1.0 · 13 December 2026 · [DOI 10.5281/zenodo.25153997](https://doi.org/10.5281/zenodo.25153997)

[Read the paper (PDF)](paper.pdf) · [中文全文 (PDF)](paper.zh.pdf) · [Exact checks](verify.py) · [English source](paper.typ) · [中文源码](paper.zh.typ)

## The result

How many previous terms are needed to predict the next count of optimal matchings? For the sequence $c_m(N)$ in [Surya Uthkarsha's Theorem 1.1(c) and Conjecture 7.3](https://doi.org/10.5281/zenodo.25142667), the answer is exactly $2m$, even if any finite initial segment is discarded. The minimal monic recurrence polynomial is

$$
P_m(x)=2x^{m+1}(x-1)^m-x^{2m+1}-(x-1)^{2m+1}.
$$

The first proof reduces a rational generating function. The second constructs the eigenvectors and checks that all eigenvalues contribute. We also give a closed form and show that the minimal order of a monic recurrence is unchanged modulo every integer $k\ge2$. The algebraic statement applies to all positive $m$. Uthkarsha's counting interpretation uses odd $m$.

**中文摘要。** 本文给出 Uthkarsha 猜想 7.3 的两种证明。原文的转移矩阵有 $2m$ 行，因而能给出不超过 $2m$ 阶的递推。这里证明最小阶数恰好是 $2m$，并给出直接计算第 $N$ 项的公式。对于奇数 $m$，原棋盘的最优配对总数还需将 $c_m(N)$ 乘以 $((m-1)!)^2$。

## Reproduce the calculations

Run this command with Python 3.9 or later. It uses only the standard library and requires no network access.

```sh
python verify.py
```

- For $1\le m\le24$, the program constructs the two matrices from the original indices, checks the polynomial and generating function, and computes two Hankel determinants by exact integer elimination.
- For $1\le m\le32$ and $0\le N\le4m+9$, it evaluates the closed form by polynomial reduction and compares all 2,432 results with the matrix products.
- A separate grid sweep checks the maximum diagonal count and its multiplicity on 12 rectangles. For $m=3$, the first seven normalized counts are $12,150,1888,23769,299236,3767176,47426157$.

The finite computations are consistency checks. The two arguments in the paper prove the result for arbitrary $m$.

Both sources are standalone Typst files. They were rendered with Typst 0.15.2, Libertinus Serif, Calibri, SimSun and Microsoft YaHei. Equivalent local fonts may be substituted.

```sh
typst compile paper.typ
typst compile paper.zh.typ
```

## Authorship and review

OpenAI Codex developed the arguments, drafted the manuscripts in both languages, and wrote and ran the checks under the direction of gqieyib. The workflow used [Scientific Agent Skills](https://doi.org/10.48550/arXiv.2609.00065). This AI-assisted preprint has not been peer reviewed or formally verified. No claim of priority is made. Please use the [issue tracker](https://github.com/gqieyib/triangular-lattice-recurrence/issues) for corrections or references to earlier work.

## Citation

gqieyib (2026). *A Proof of Uthkarsha's Conjecture on Minimal Recurrences for Triangular-Lattice Rectangles* (Version 1.0) [Preprint]. Zenodo. [doi:10.5281/zenodo.25153997](https://doi.org/10.5281/zenodo.25153997).

The [archived GitHub snapshot](https://github.com/gqieyib/triangular-lattice-recurrence/tree/7dea04ce51805eef80e5f052b9e2f42e36f2f698) matches the seven files deposited on [Zenodo](https://zenodo.org/records/25153997).

## Licenses

Copyright © 2026 gqieyib. The article, translations, Typst sources and README are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The Python verification program is available under the [MIT License](LICENSE-code.txt). The original conjecture and matrix definition are attributed to [Surya Uthkarsha](https://doi.org/10.5281/zenodo.25142667).
