# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dekking–Keane conjecture on the frequency of the factor 010 in the two-block Thue–Morse fixed point

## Original statement

    For each positive integer $N$, let $C_N$ count the occurrences of $010$ wholly contained in the length-$N$ prefix of $x$. Each starting position is counted separately, including when occurrences overlap. Prove the conjecture that the frequency exists and equals $\frac{5}{24}$, that is,
    $$
    \lim_{N\to\infty}\frac{C_N}{N}=\frac{5}{24},
    \qquad
    C_N=\bigl|\{i\in\mathbb{Z}_{\ge 0}: i+2<N,\ (x_i,x_{i+1},x_{i+2})=(0,1,0)\}\bigr|.
    $$

## Source or original work

    Michel Dekking and Mike Keane, Two-block substitutions and morphic words, first arXiv version, February 28, 2022. Section 4 gives the substitution on page 5 and the third specific factor frequency in the paragraph immediately before Conjecture 4 on page 6.

## Definitions and assumptions

    Let $x=x^{(00)}=x_0x_1x_2\cdots$ be the binary fixed point beginning with $00$ of the following two-block substitution from the first arXiv version.
    
    $$
    00\mapsto001,\quad 01\mapsto010,\quad 10\mapsto101,\quad 11\mapsto110.
    $$
    
    Starting at index zero, apply the substitution to the consecutive disjoint pairs and concatenate the images. Equivalently, $x_0=x_1=0$ and for every nonnegative integer $n$ the word satisfies
    
    $$
    x_{3n}=x_{2n},\qquad x_{3n+1}=x_{2n+1},\qquad x_{3n+2}=1-x_{2n+1}.
    $$

## Source attribution

Authors: Michel Dekking, Mike Keane

Location: Section 4, page 6, the third specific factor frequency in the paragraph immediately before Conjecture 4. The substitution and its fixed point are defined on page 5.

Michel Dekking and Mike Keane jointly proposed this specific factor frequency in the first arXiv version of their paper.

Previous manuscript commit: `d005d21dffb386e11fc81c329deeb766f33d701c`

## 中文题面

对每个正整数 $N$，令 $C_N$ 为 $010$ 完整出现在 $x$ 的长度为 $N$ 的前缀中的次数。每个起始位置分别计数，允许出现彼此重叠。证明作者的猜想，即该频率存在且等于 $\frac{5}{24}$。
$$
\lim_{N\to\infty}\frac{C_N}{N}=\frac{5}{24},
\qquad
C_N=\bigl|\{i\in\mathbb{Z}_{\ge 0}: i+2<N,\ (x_i,x_{i+1},x_{i+2})=(0,1,0)\}\bigr|.
$$
