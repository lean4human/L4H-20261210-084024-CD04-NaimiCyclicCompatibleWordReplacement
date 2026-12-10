# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Naimi’s cyclic replacement question for consecutively compatible words

## Original statement

    Let $A$ be a finite alphabet and let $n\ge 3$. Consider an indexed sequence of words $p_0,\ldots,p_{n-1}$ of a common length $m\ge 0$ over $A$. Indices on the patterns are taken modulo $n$, so $p_n=p_0$. For $i,j\in\{0,\ldots,n-1\}$ define the directed border-length set
    
    $$
    B_{ij}=\{k\in\{0,\ldots,m\}:\operatorname{suf}_k(p_i)=\operatorname{pre}_k(p_j)\},
    $$
    
    where $\operatorname{suf}_k$ and $\operatorname{pre}_k$ denote the suffix and prefix of length $k$. Suppose each consecutive pair is compatible, meaning that for every $i$,
    
    $$
    B_{ii}=B_{i+1,i+1},\qquad B_{i,i+1}=B_{i+1,i}.
    $$
    
    Does it follow that for every nonnegative integer $L$ there exists a bijection $\Phi_L:A^L\to A^L$ such that for every host word $w\in A^L$, every pattern index $i$ and every starting position $s\ge 0$,
    
    $$
    p_i\text{ occurs in }w\text{ at }s\quad\Longleftrightarrow\quad p_{i+1}\text{ occurs in }\Phi_L(w)\text{ at }s?
    $$
    
    An occurrence at $s$ means $m>0$, $s+m\le L$ and $w_{s+t}=(p_i)_t$ for all integers $0\le t<m$, with positions numbered from zero. Thus the occurrence records are rotated exactly, preserving absences as well as presences.

## Source or original work

    Ramin Naimi, Swapping Compatible Words, arXiv:2610.31967v2 (7 November 2026), DOI 10.48550/arXiv.2610.31967. §8, p. 33, opening paragraph, the question using compatible consecutive pairs. §2.1, p. 2, defines words, borders, compatibility and occurrences. §2.3, p. 5, defines an exact same-position swap.

## Definitions and assumptions

    All words are finite linear words, including the empty host. The alphabet is finite, the pattern labels may carry identical words, and the pairwise hypotheses include the closing pair. The common pattern length follows from equality of the self-border-length sets. Occurrences use nonempty contiguous intervals, with no wraparound.
