#let accent = rgb("#12575d")
#let dark = rgb("#172733")
#let gold = rgb("#904321")
#let rule = rgb("#b9ccca")
#let doi = "https://doi.org/10.5281/zenodo.25142667"
#let repo = "https://github.com/gqieyib/triangular-lattice-recurrence"
#let by = "https://creativecommons.org/licenses/by/4.0/"
#let sans = ("Calibri", "Microsoft YaHei", "SimHei")
#let head(body) = text(font: sans, fill: accent, weight: "bold", body)
#let cap(body) = text(font: sans, size: 9pt, fill: accent, weight: "bold", tracking: 0.6pt, body)
#let qed = box(width: 0.58em, height: 0.58em, fill: accent)
#let panel(body) = block(width:100%, fill:rgb("#eff5f4"), inset: (x:13pt,y:11pt), stroke: (left:2pt+accent), body)
#set document(author:"gqieyib",title: "A Proof of Uthkarsha's Conjecture on Minimal Recurrences for Triangular-Lattice Rectangles", date: datetime(year:2026,month:12,day:13))
#set page(paper:"a4",margin:(x:24mm,top:25mm,bottom:23mm),
  header: [#set text(size:9pt, font:sans, fill:accent)
    *gqieyib* #h(1fr) TRIANGULAR-LATTICE RECTANGLES #h(10pt) / #h(10pt) PREPRINT 1.0
    #v(-3pt)
    #line(length:100%,stroke:0.55pt+rule)],
  footer: [#set text(size:9pt,font:sans,fill:accent)
    #line(length:100%,stroke:0.55pt+rule)
    #v(-3pt)
    13 DEC 2026 #h(10pt) / #h(10pt) #link(by)[CC BY 4.0] #h(1fr) #context counter(page).display("1 / 1",both:true)])
#set text(font:("Libertinus Serif","SimSun"),lang:"en",size:12pt,fill:dark)
#set par(leading:0.67em,spacing:0.82em,justify:true)
#show link: set text(fill:accent)
#show heading.where(level:1): it => block(above:1.12em,below:.65em)[#text(font:sans,size:15pt,weight:"bold",fill:accent)[#it.body]]
#show math.equation.where(block:true): set block(above:.86em,below:.86em)
#let endmark = [#h(1fr)#qed]
#let section(n, name) = heading(level:1)[#text(fill:gold)[#n] #h(4pt) #name]
#let label(body) = text(font:sans,weight:"bold",fill:accent,body)

#align(center)[
  #set par(leading:0.39em,justify:false)
  #text(size:20pt,weight:"bold")[
A Proof of Uthkarsha’s Conjecture on Minimal \ Recurrences for Triangular-Lattice Rectangles
  ]
  #v(8pt)
  #text(font:sans,fill:accent,size:11pt)[#link("https://github.com/gqieyib")[*gqieyib*] #h(8pt) · #h(8pt)
13 December 2026
  ]
]
#v(2pt)
#label[Abstract.] We prove Conjecture 7.3 of Uthkarsha \[1\] for the normalized number of perfect matchings that maximize the number of diagonal edges in a triangular-lattice rectangle. A rank-one decomposition gives a rational generating function whose denominator has degree $2m$ and cannot cancel. A second proof exhibits all $2m$ eigenvalues and shows that each contributes to the count. We obtain a closed form and prove that the minimal order persists modulo every integer $k >= 2$.

#section("1", [The counting problem])
On a $2m times 2n$ grid with $n=m+N$ and $N>=0$, allow horizontal and vertical unit edges and diagonals joining $(i,j)$ to $(i+1,j+1)$. For odd $m$, Uthkarsha’s Theorem 1.1(c) counts $((m-1)!)^2 c_m (N)$ perfect matchings attaining the maximum number of diagonals. We take the matrix definition of $c_m$ from that theorem.

Let $e$ be the column of $2m$ ones. For $0<=i,j<2m$, brackets denote indicators. Put
$ C_(i j) &= [i+j equiv 1 mod 2] [min(i,j) equiv 0 mod 2], \
  K_(i j) &= [floor(i/2) <= floor(j/2)] + [ceil(j/2) < ceil(i/2)], \
  A &= K C, quad c_m (N)=e^"T" C A^N e. $
A $2m$-dimensional transfer matrix guarantees a recurrence of order at most $2m$. Could taking this single scalar output reduce the order?

#panel[
#label[Theorem.] For every integer $m>=1$, the minimal monic recurrence polynomial of the matrix sequence $c_m$, even on any tail, is
$ P_m (x) = 2 x^(m+1)(x-1)^m - x^(2m+1) - (x-1)^(2m+1). $
Its degree is $2m$. Writing $P_m (x)=sum_(j=0)^(2m) p_j x^j$, we have $sum_(j=0)^(2m) p_j c_m (N+j)=0$ for every $N>=0$. The matching interpretation here uses only odd $m$.
]
For example, $c_3$ begins $12,150,1888,23769,299236,3767176$. The next term is $47426157$, obtained using
$ P_3 (x)=x^6-15x^5+33x^4-35x^3+21x^2-7x+1. $
#pagebreak()

#section("2", [First proof · A reduced generating function])
#label[Separate the parities.] List the even indices first and the odd indices second, in increasing order within each group. For $0<=i,j<m$ put $U_(i j)=[i<=j]$ and $L_(i j)=[i=j+1]$. The four parity cases in the definitions give
$ C=mat(0,U; U^"T",0), quad K=e e^"T" + mat(0,-L;I,0). $
For example, the old entry $K_(2i,2j+1)$ is $[i<=j]+[j+1<i]=1-[i=j+1]$. Write $v^"T"=e^"T" C$. Since $L U^"T"=U^"T"-I$, multiplication gives
$ A=B+e v^"T", quad B=mat(I-U^"T",0;0,U). $

#label[Solve the two triangular systems.] We work with formal power series in $z$. Put $t=1-z$ and define $w_i=t^i$, $w_(m+i)=t^(i-m)$ for $0<=i<m$. These entries satisfy $(I-z B)w=e$. Indeed, row $i$ in each of the two blocks gives, respectively,
$ t^i+z sum_(j=0)^(i-1)t^j=1, quad t^(i-m)-z sum_(j=i)^(m-1)t^(j-m)=1. $
Using the column sums of $C$, define
$ G=v^"T" w=sum_(j=0)^(m-1)(m-j)(t^j+t^(-j-1)). $
Now $(I-z A)w=(1-z G)e$, and $1-z G$ has constant term 1. The generating function is consequently
$ H_m (z)=sum_(N>=0)c_m (N)z^N=v^"T" (I-z A)^(-1)e=G/(1-z G)=(R(z))/(D(z)), $
where $R=t^m G$ and $D=t^m-z R$. Multiplication by $z=1-t$ telescopes the sum to $z G=sum_(k=1)^m (t^(-k)-t^k)$. Hence
$ D(z) &= sum_(k=m)^(2m)t^k - sum_(k=0)^(m-1)t^k \
      &= (t^(2m+1)-2 t^m+1)/(t-1) = z^(2m) P_m (1/z). $

#label[Minimality.] We have $D(0)=1$, $deg D=2m$ and $deg R<2m$. Comparing the coefficients of $z^(N+2m)$ in $D H_m=R$ proves the recurrence. A common divisor of $D$ and $R$ divides $D+z R=(1-z)^m$, yet $D(1)=-1$. Thus the fraction is reduced.

Any monic recurrence of order $r$ valid on a tail gives a reversed polynomial $Q$ with $Q(0)=1$ and $deg Q<=r$ such that $Q H_m$ is a polynomial. Therefore $D divides Q$, so $r>=2m$. #endmark

#label[Corollary.] Modulo any prime, the leading coefficient of $D$ remains 1 and $D(1)$ stays nonzero. The same argument proves minimality in every prime field. A shorter monic recurrence modulo $k>=2$ would reduce to one modulo any prime divisor of $k$, which is impossible.



#pagebreak()
#section("3", [Second proof · Every eigenvalue contributes])
#label[A square root of the transfer matrix.] Return to the original ordering. Let $J_(i j)=[i=j]+[i=j+1]$ and $T=J C$. Taking entries of $C$ outside the index range to be zero, we get
$ (J C J)_(i j)=C_(i j)+C_(i-1,j)+C_(i,j+1)+C_(i-1,j+1)=K_(i j). $
Indeed, at $(2a+epsilon,2b+eta)$ the values for $(epsilon,eta)=(0,0),(0,1),(1,0),(1,1)$ are $1$, $1-[a=b+1]$, $1+[a=b]$, and $1$, respectively. Thus $A=T^2$.

#label[The roots are simple.] Set $f(t)=t^(2m+1)-2t^m+1$. A repeated root $tau$ would be nonzero. From $f'(tau)=0$ and then $f(tau)=0$ we obtain
$ tau^(m+1)=(2m)/(2m+1), quad tau^m=(2m+1)/(2m+2). $
Their ratio would give $tau=1-(2m+1)^(-2)$, a nonintegral rational root of a monic integer polynomial. This is impossible. Removing the root 1 leaves $2m$ distinct roots.

#label[Right eigenvectors.] For each of these roots define, for $0<=i<m$,
$ lambda=tau^m/(1-tau^m), quad a_i=u_(2i)=tau^i, quad b_i=u_(2i+1)=(1+1/lambda)tau^i. $
The identity $(1-tau^m)^2=tau^(2m)(1-tau)$ shows that $lambda$ is well defined and $lambda^2=1/(1-tau)$. Direct multiplication gives
$ (T u)_(2i)=sum_(j>=i)b_j+sum_(j<i)a_j, quad (T u)_(2i+1)=(T u)_(2i)+a_i. $
The first component is $sum_j b_j=tau^(-m)(1-tau^m)/(1-tau)=lambda$. The successive differences are $a_i=lambda(b_i-a_i)$ and, for $i<m-1$, $-b_i=lambda(a_(i+1)-b_i)$. Hence $T u=lambda u$. The $2m$ values $lambda^2$ are distinct and exhaust the roots of $P_m (x)=-x^(2m+1)f(1-1/x)$.

#label[Contribution to the scalar sequence.] Let $W$ reverse the coordinates. Since $W C W=C$ and $W J W=J^"T"$, we have $T^"T" W C=W C T$. Thus $u^"T" W C$ is a left eigenvector of $T$ with eigenvalue $lambda$. All transposes are ordinary, without conjugation. Adding the odd-indexed entries of $T u$ counts every entry of $C u$ once, so
$ u^"T" W C e=e^"T" C u=lambda sum_i b_i=lambda^2 != 0. $
Each such row annihilates the right eigenvectors for all other eigenvalues. Its pairing with its own right eigenvector must be nonzero since the latter vectors form a basis. The identity above therefore gives a nonzero coefficient for every $(lambda^2)^N$ in $e^"T" C A^N e$. The Vandermonde matrix on any $2m$ consecutive indices is invertible, since the bases are distinct and nonzero. Every eventual recurrence polynomial must vanish at all these bases. This proves the theorem independently. #endmark

#pagebreak()
#section("4", [A closed form and exact checks])
The reduced fraction in Section 2 and the simple roots in Section 3 also answer Question 1 in Section 7 of \[1\]. For each root $tau!=1$ of $f$, put $z_tau=1-tau$. From $D(z)=-f(1-z)/z$ and $D+z R=(1-z)^m$, we find
$ D'(z_tau)=frac(f'(tau), z_tau), quad R(z_tau)=tau^m/z_tau. $
Since $deg R<deg D$, the partial fractions of $H_m$ sum to
$ H_m (z)=sum_(f(tau)=0, tau != 1) tau^m/(f'(tau)(z-z_tau)). $
Expanding each term at zero gives the following expression for every $N>=0$.
#panel[
$ c_m (N)=sum_(f(tau)=0, tau != 1) tau/((2m-(2m+1)tau^(m+1))(1-tau)^(N+1)). $
]
#label[An integer test of the root sum.] Put $g(t)=f(t)/(t-1)$, monic of degree $2m$ with $g(1)=1$. At its roots $f'(tau)=(tau-1)g'(tau)$. By Lagrange interpolation, the sum above equals the coefficient of $t^(2m-1)$ in the representative of degree less than $2m$ for
$ t^m/(1-t)^(N+2) quad (mod g(t)). $
Indeed, the interpolation basis polynomial at $tau$ has leading coefficient $frac(1,g'(tau))$. For any reduced polynomial $p$, division by $1-t$ modulo $g$ is effected by taking $(p(t)-p(1)g(t))/(1-t)$, an ordinary polynomial with integer coefficients when $p$ is integral. Repeated division avoids numerical root finding.

#label[Reproducibility.] The accompanying #link(repo+"/blob/main/verify.py")[`verify.py`] compares this calculation with direct products of the original matrices for $1<=m<=32$, $0<=N<=4m+9$ (2,432 values). It also checks the recurrence and the absolute value 1 of two Hankel determinants per $m$ for $1<=m<=24$, and independently counts matchings on 12 grids. The proofs use no computational assumptions.

#line(length:100%,stroke:0.55pt+rule)
#set text(size:10pt)
#set par(leading:0.55em,spacing:.62em,justify:false)
#label[AI disclosure.] OpenAI Codex developed both arguments, drafted the text in English and Chinese, and wrote and ran the checks at the direction of gqieyib. The workflow used Scientific Agent Skills \[2\]. This preprint has not been peer reviewed or formally verified. Corrections and references to earlier results are welcome.

#label[References and software]
#block(inset:(left:16pt))[
#set par(hanging-indent:0pt)
#h(-16pt)\[1\] Surya Uthkarsha. _Perfect matchings of triangular-lattice rectangles with the maximum number of diagonal edges._ Zenodo, 2026. Theorem 1.1(c), p. 2, and Conjecture 7.3, pp. 7–8. #link(doi)[doi:10.5281/zenodo.25142667]

#h(-16pt)\[2\] T. Kassis, V. Agarwal, Y. He, D. Patel and A. M. Brueckner. _Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents._ 2026. #link("https://doi.org/10.48550/arXiv.2609.00065")[arXiv:2609.00065]
]
#link(repo)[github.com/gqieyib/triangular-lattice-recurrence] #h(1fr) #link(by)[CC BY 4.0] · MIT (code)
