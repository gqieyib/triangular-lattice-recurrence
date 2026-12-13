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
#set document(author:"gqieyib",title: "Uthkarsha 三角晶格矩形最小递推猜想的证明", date: datetime(year:2026,month:12,day:13))
#set page(paper:"a4",margin:(x:24mm,top:25mm,bottom:23mm),
  header: [#set text(size:9pt, font:sans, fill:accent)
    *gqieyib* #h(1fr) TRIANGULAR-LATTICE RECTANGLES #h(10pt) / #h(10pt) PREPRINT 1.0
    #v(-3pt)
    #line(length:100%,stroke:0.55pt+rule)],
  footer: [#set text(size:9pt,font:sans,fill:accent)
    #line(length:100%,stroke:0.55pt+rule)
    #v(-3pt)
    13 DEC 2026 #h(10pt) / #h(10pt) #link(by)[CC BY 4.0] #h(1fr) #context counter(page).display("1 / 1",both:true)])
#set text(font:("Libertinus Serif","SimSun"),lang:"zh",size:11.5pt,fill:dark)
#set par(leading:0.86em,spacing:0.82em,justify:true)
#show link: set text(fill:accent)
#show heading.where(level:1): it => block(above:1.12em,below:.65em)[#text(font:sans,size:15pt,weight:"bold",fill:accent)[#it.body]]
#show math.equation.where(block:true): set block(above:.86em,below:.86em)
#let endmark = [#h(1fr)#qed]
#let section(n, name) = heading(level:1)[#text(fill:gold)[#n] #h(4pt) #name]
#let label(body) = text(font:sans,weight:"bold",fill:accent,body)

#align(center)[
  #set par(leading:0.39em,justify:false)
  #text(size:20pt,weight:"bold")[
Uthkarsha 三角晶格矩形最小递推猜想的证明
  ]
  #v(8pt)
  #text(font:sans,fill:accent,size:11pt)[#link("https://github.com/gqieyib")[*gqieyib*] #h(8pt) · #h(8pt)
2026 年 12 月 13 日
  ]
]
#v(2pt)
#label[摘要。] 对三角晶格矩形中使用最多斜边的完美匹配，去除固定因子后，我们证明其计数满足 Uthkarsha 文献 \[1\] 中的猜想 7.3。第一种证明把转移矩阵分解为一个分块矩阵与一个秩一矩阵之和，得到分母为 $2m$ 次且无法约分的有理生成函数。第二种证明构造全部特征向量，并证明每个特征值都对计数有非零贡献。由此还可求出闭式，并证明模任意整数 $k >= 2$ 时最小递推阶数不变。

#section("1", [计数问题与结论])
在一个 $2m times 2n$ 的点阵上取 $n=m+N$，$N>=0$。允许横、竖方向的单位边，以及连接 $(i,j)$ 与 $(i+1,j+1)$ 的斜边。每个点恰好与一个相邻点配对。当 $m$ 为奇数时，Uthkarsha 的定理 1.1(c) 给出斜边数达到最大值的完美匹配总数 $((m-1)!)^2 c_m (N)$。下面直接从该定理定义的数列 $c_m$ 出发。

记 $e$ 为由 $2m$ 个 1 构成的列向量，$0<=i,j<2m$。方括号内条件成立时取 1，否则取 0。定义
$ C_(i j) &= [i+j equiv 1 mod 2] [min(i,j) equiv 0 mod 2], \
  K_(i j) &= [floor(i/2) <= floor(j/2)] + [ceil(j/2) < ceil(i/2)], \
  A &= K C, quad c_m (N)=e^"T" C A^N e. $
由矩阵维数，数列总有一个阶数不超过 $2m$ 的线性递推。只取这个标量输出时，递推的阶数会不会下降？

#panel[
#label[定理。] 对任意正整数 $m$，以上矩阵定义的数列 $c_m$ 的最小首一递推多项式为
$ P_m (x) = 2 x^(m+1)(x-1)^m - x^(2m+1) - (x-1)^(2m+1). $
它的次数恰为 $2m$。若 $P_m (x)=sum_(j=0)^(2m) p_j x^j$，则任意 $N>=0$ 均满足 $sum_(j=0)^(2m) p_j c_m (N+j)=0$。即使略去任意有限项，最小阶数也不变。棋盘计数的解释只用于奇数 $m$。
]
例如，$c_3$ 的前六项为 $12,150,1888,23769,299236,3767176$。下列多项式给出六阶递推，由此前六项算出的下一项为 $47426157$。
$ P_3 (x)=x^6-15x^5+33x^4-35x^3+21x^2-7x+1. $
#pagebreak()

#section("2", [第一种证明 · 将生成函数约到最简])
#label[按奇偶分块。] 将偶数下标排在前面，奇数下标排在后面，每组内部按升序排列。对 $0<=i,j<m$ 记 $U_(i j)=[i<=j]$ 和 $L_(i j)=[i=j+1]$。将行列下标的四种奇偶组合分别代入定义，得到
$ C=mat(0,U; U^"T",0), quad K=e e^"T" + mat(0,-L;I,0). $
例如，原下标下 $K_(2i,2j+1)=[i<=j]+[j+1<i]=1-[i=j+1]$。令 $v^"T"=e^"T" C$。由于 $L U^"T"=U^"T"-I$，两式相乘即得
$ A=B+e v^"T", quad B=mat(I-U^"T",0;0,U). $

#label[求解两个三角方程组。] 在变量 $z$ 的形式幂级数环中，令 $t=1-z$。对 $0<=i<m$ 取 $w_i=t^i$ 和 $w_(m+i)=t^(i-m)$。这样选取的向量满足 $(I-z B)w=e$。事实上，两个分块的第 $i$ 行分别给出
$ t^i+z sum_(j=0)^(i-1)t^j=1, quad t^(i-m)-z sum_(j=i)^(m-1)t^(j-m)=1. $
把 $C$ 的各列求和，得到
$ G=v^"T" w=sum_(j=0)^(m-1)(m-j)(t^j+t^(-j-1)). $
于是 $(I-z A)w=(1-z G)e$。因 $1-z G$ 的常数项为 1，可在形式幂级数环中求逆，故数列的普通生成函数为
$ H_m (z)=sum_(N>=0)c_m (N)z^N=v^"T" (I-z A)^(-1)e=G/(1-z G)=(R(z))/(D(z)), $
其中 $R=t^m G$，$D=t^m-z R$。将 $G$ 乘以 $z=1-t$，相邻项相消后有 $z G=sum_(k=1)^m (t^(-k)-t^k)$。从而
$ D(z) &= sum_(k=m)^(2m)t^k - sum_(k=0)^(m-1)t^k \
      &= (t^(2m+1)-2 t^m+1)/(t-1) = z^(2m) P_m (1/z). $

#label[最小性。] 由上式，$D(0)=1$，$deg D=2m$，且 $deg R<2m$。比较 $D H_m=R$ 两边 $z^(N+2m)$ 的系数即得所需递推。若有多项式同时整除 $D$ 与 $R$，则它必整除 $D+z R=(1-z)^m$。又因 $D(1)=-1$，分式已最简。

若某个 $r$ 阶首一递推从某项起成立，将其多项式的系数逆序写成 $Q$，则 $Q(0)=1$，$deg Q<=r$，且 $Q H_m$ 的高次项全为零。这意味着 $D divides Q$，所以 $r>=2m$。#endmark

#label[推论。] 模任意素数后，$D$ 的最高次系数仍为 1，$D(1)$ 也非零，故上述论证在任意素数域上都成立。若模整数 $k>=2$ 有更短的首一递推，对 $k$ 的任意素因子再取模即可得到矛盾。



#pagebreak()
#section("3", [第二种证明 · 每个特征值都有贡献])
#label[转移矩阵的平方根。] 恢复原有下标顺序，令 $J_(i j)=[i=j]+[i=j+1]$ 和 $T=J C$。规定下标越界时 $C$ 的对应元素为零。直接相乘可得
$ (J C J)_(i j)=C_(i j)+C_(i-1,j)+C_(i,j+1)+C_(i-1,j+1)=K_(i j). $
具体地，在位置 $(2a+epsilon,2b+eta)$ 上，当 $(epsilon,eta)$ 依次取 $(0,0),(0,1),(1,0),(1,1)$ 时，上式分别取 $1$、$1-[a=b+1]$、$1+[a=b]$ 和 $1$。于是 $A=T^2$。

#label[根互不相同。] 令 $f(t)=t^(2m+1)-2t^m+1$。假如存在重根 $tau$，则它不为零。由 $f'(tau)=0$，再利用 $f(tau)=0$，可得
$ tau^(m+1)=(2m)/(2m+1), quad tau^m=(2m+1)/(2m+2). $
两式相除给出 $tau=1-(2m+1)^(-2)$，它是一个非整数有理数，不可能是首一整系数多项式的根。因此去掉根 1 后还有 $2m$ 个互异的根。

#label[右特征向量。] 对剩下的每个根，令 $0<=i<m$，取
$ lambda=tau^m/(1-tau^m), quad a_i=u_(2i)=tau^i, quad b_i=u_(2i+1)=(1+1/lambda)tau^i. $
由 $(1-tau^m)^2=tau^(2m)(1-tau)$ 可知 $lambda$ 的分母非零，且 $lambda^2=1/(1-tau)$。直接计算可得
$ (T u)_(2i)=sum_(j>=i)b_j+sum_(j<i)a_j, quad (T u)_(2i+1)=(T u)_(2i)+a_i. $
首项为 $sum_j b_j=tau^(-m)(1-tau^m)/(1-tau)=lambda$。相邻项之差依次为 $a_i=lambda(b_i-a_i)$ 和 $-b_i=lambda(a_(i+1)-b_i)$，后一式只用到 $i<m-1$。故 $T u=lambda u$。这样得到的 $2m$ 个 $lambda^2$ 互不相同，恰为 $P_m (x)=-x^(2m+1)f(1-1/x)$ 的全部根。

#label[两端向量都保留每个特征值。] 令 $W$ 为反转坐标顺序的矩阵。由 $W C W=C$、$W J W=J^"T"$ 得 $T^"T" W C=W C T$。故 $u^"T" W C$ 是 $T$ 对应于 $lambda$ 的左特征向量。这里用普通转置，不作复共轭。将 $T u$ 的奇数下标项相加，恰好将 $C u$ 的每项计入一次。因此
$ u^"T" W C e=e^"T" C u=lambda sum_i b_i=lambda^2 != 0. $
每个这样的行向量与其余特征值对应的右特征向量相乘都得零。所有右特征向量构成一组基，故它与自身对应的右特征向量的乘积必不为零。结合上式，$e^"T" C A^N e$ 的展开中，每个 $(lambda^2)^N$ 都有非零系数。各底数非零且互异，任取连续 $2m$ 个下标，所得范德蒙德矩阵均可逆。因此，即使递推只在某一项之后成立，其多项式也必须在全部这些底数上为零。定理得证。#endmark

#pagebreak()
#section("4", [闭式与精确检验])
结合第 2 节的最简分式与第 3 节的单根结论，还可回答文献 \[1\] 第 7 节的问题 1。对 $f$ 的每个根 $tau!=1$，记 $z_tau=1-tau$。由 $D(z)=-f(1-z)/z$ 及 $D+z R=(1-z)^m$ 得
$ D'(z_tau)=frac(f'(tau), z_tau), quad R(z_tau)=tau^m/z_tau. $
因 $deg R<deg D$，将 $H_m$ 作部分分式分解可得
$ H_m (z)=sum_(f(tau)=0, tau != 1) tau^m/(f'(tau)(z-z_tau)). $
在零点展开各项，比较系数，对每个 $N>=0$ 即得
#panel[
$ c_m (N)=sum_(f(tau)=0, tau != 1) tau/((2m-(2m+1)tau^(m+1))(1-tau)^(N+1)). $
]
#label[如何用整数运算检查根式求和。] 令 $g(t)=f(t)/(t-1)$。它是 $2m$ 次首一多项式，且 $g(1)=1$。在它的每个根处，$f'(tau)=(tau-1)g'(tau)$。由拉格朗日插值，上述求和等于下式在模 $g$ 约化后次数小于 $2m$ 的代表元中 $t^(2m-1)$ 的系数。
$ t^m/(1-t)^(N+2) quad (mod g(t)). $
这是因为根 $tau$ 对应的插值基多项式的最高次系数恰为 $frac(1,g'(tau))$。对已约化的多项式 $p$，模 $g$ 除以 $1-t$ 只需取 $(p(t)-p(1)g(t))/(1-t)$。分子在 1 处为零，当 $p$ 为整系数多项式时，商也为整系数多项式。因此无需求根的近似值。

#label[可复现性。] 配套程序 #link(repo+"/blob/main/verify.py")[`verify.py`] 将此计算与原矩阵直接相乘的结果比较，涵盖 $1<=m<=32$、$0<=N<=4m+9$，共 2,432 项。程序还对 $1<=m<=24$ 的每个 $m$ 检查递推式，核对两个汉克尔行列式的绝对值均为 1，另独立计算 12 种矩形的配对数。两种证明均不依赖这些有限计算。

#line(length:100%,stroke:0.55pt+rule)
#set text(size:10pt)
#set par(leading:0.55em,spacing:.62em,justify:false)
#label[AI 使用声明。] 在 gqieyib 的指导下，OpenAI Codex 推导了两种证明，起草了中英文稿，编写并运行了验证程序。整理工作使用了 Scientific Agent Skills \[2\]。本预印本尚未经过同行评审或形式化验证，欢迎指正并提供更早的相关文献。

#label[参考文献与软件]
#block(inset:(left:16pt))[
#set par(hanging-indent:0pt)
#h(-16pt)\[1\] Surya Uthkarsha. _Perfect matchings of triangular-lattice rectangles with the maximum number of diagonal edges._ Zenodo, 2026. Theorem 1.1(c), p. 2, and Conjecture 7.3, pp. 7–8. #link(doi)[doi:10.5281/zenodo.25142667]

#h(-16pt)\[2\] T. Kassis, V. Agarwal, Y. He, D. Patel and A. M. Brueckner. _Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents._ 2026. #link("https://doi.org/10.48550/arXiv.2609.00065")[arXiv:2609.00065]
]
#link(repo)[github.com/gqieyib/triangular-lattice-recurrence] #h(1fr) #link(by)[CC BY 4.0] · MIT (code)
