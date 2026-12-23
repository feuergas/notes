#import "../prelude.typ": *

Global class field theory extends the local theory to number fields, describing the abelian extensions of a number field in terms of its idele class group. We begin by establishing the global reciprocity law, first over mathbb $QQ$ and then over arbitrary number fields. We subsequently study the global reciprocity isomorphism and the existence theorem, which together provide a complete description of finite abelian extensions. Finally, we introduce ray class fields and conductors, and develop the analytic tools needed to study the distribution of prime ideals, culminating in Dirichlet's theorem on primes in arithmetic progressions and the Chebotarev density theorem.

#theorem(title: "Kronecker-Weber")[
  $
    QQ^"ab" tilde.eq QQ (mu_infinity).
    $
] <thm:global-kronecker-weber>

#proof[
  Let $L|QQ$ be a finite abelian extension and let $S$ be the set of primes that ramify in $L$. Denote by $L_p$ the completion of $L$ for a valuation extending the $p$-adic valuation on $QQ$. From the local version of the theorem (#ref(<prop:local-kronecker-weber>)) we have $L_p subset.eq QQ_p (mu_(n_p))$ for some $n_p$. Set $n := product_(p in S)p^(v_p (n_p))$. The extension $L(mu_n)$ is an abelian extension of $QQ$, as it is the composite of the abelian extensions $L|QQ$ and $QQ(mu_n)|QQ$. We shall prove the inclusion $QQ(mu_n) subset.eq L(mu_n)$ is actually an equality.
  dimostrazione
]

== Global reciprocity law

The goal of this section is to develop the global analogues of the reciprocity results established for local number fields. We start with a brief recap on global number fields.

From now on, let $K|QQ$ be a finite extension and denote by $cal(O)_K$ the ring of integers of $K$.

#definition(title: "Places")[
  Two multiplicative norms on $K$ are #term[equivalent] if one is a positive real power of the other. A #term[place] of $K$ is an equivalence class of multiplicative norms, denote by $Omega_K$ the set of places of $K$. Moreover, denote the set of finite places as $Omega_f$ and the set of infinite places as $Omega_infinity$.
]

Recall all places of $K$ are either finite or infinite, that is $Omega_K = Omega_f union Omega_infinity$.
The finite places come from discrete valuations attached to prime ideals $frak(p) subset cal(O)_K$.
The infinite places come from real and complex embeddings $K arrow.hook RR, CC$. If we let $r_1$ be the number of real embedding and $r_2$ be the number of pairs of conjugate complex embeddings, we have
$
  [K:QQ] = r_1 + 2 r_2, wide bar(Omega_infinity) = r_1 + r_2.
$

Given a finite Galois extension $L|K$, its Galois group acts on the places of $L$ above a fixed place of $K$ via composition. Moreover this action is transitive.

#definition(title: "Decomposition group")[
  Let $L|K$ be a finite Galois extension and let $w$ be a place of $L$. The #term[decomposition group] of $w$ is
  $
    D_w := "Stab"_("Gal"(L|K))(w) = {sigma in "Gal"(L|K) : sigma(w) = w}.
  $
]

If $v$ is a place of $K$, denote by $K_v$ its $v$-adic completion. Consider a finite extension $L|K$ and two compatible places $v in Omega_K, w in Omega_L$. There is an extension of fields $L_w|K_v$. Moreover, if $L|K$ is Galois, then $L_w|K_v$ is also Galois.

#new-theorem(kind: "fact", numbering: false)[
  There is a canonical isomorphism
  $
    D_w tilde.eq "Gal"(L_w|K_v).
  $
]

Indeed, given $sigma in D_w$ it extends to an automorphism $L_w -> L_w$ because $L$ is dense in $L_w$. Since it fixes $K_v$, it gives a morphism $D_w -> "Gal"(L_w|K_v)$. This is the isomoprhism.

Given two places $w,w' in Omega_L$ over $v in Omega_K$ the decomposition groups $D_w$ and $D_(w')$ are conjugate inside $"Gal"(L|K)$ (recall that there is an inclusion $"Gal"(L_w|K_v) arrow.r.hook "Gal"(L|K)$), this is a consequence of the transitivity of the action on the places over a fixed place $v$.

In particular, if $"Gal"(L|K)$ is abelian, there is a unique decomposition group over $v$, denote it by $D_v$. By passing to the inverse limit, we get a canonical inclusion
$
  G_(K_v)^"ab" tilde.eq D_v arrow.hook G_K^"ab".
$
For every finite place $v in Omega_f$ we can therefore view the local reciprocity map as
$
  rho_K : K_v^times --> G_(K_v)^"ab" --> G_K^"ab".
$

#definition(title: "Archimedean reciprocity maps")[
  - If $K_v = CC$ let
    $
      rho_(K_v) : CC^times --> G_CC^"ab" = {0} --> G_K^"ab".
    $
  - If $K_v = RR$ let
    $
      rho_(K_v) : RR^times -->^"sign" mu_2 & --> G_RR^"ab" = chevron.l tau chevron.r --> G_K^"ab", \
      -1 & mapsto.long tau,
    $
    where $tau in "Gal"(CC|RR)$ is complex conjugation.
]

#remark[
  Analogously to the finite case (#ref(<thm:local-reciprocity-isomorphism>)), we have
  $
    rho_RR : RR^times \/ N_(CC|RR)(CC^times) tilde.eq RR^times \/ RR_(>= 0) -->^tilde "Gal"(CC|RR).
  $
]

#definition(title: "Idele group")[
  The #term[idele group] of $K$ is the topological group
  $
    I_K := {underline(a) = (a_v) in product_(v in Omega_K) K_v^times : a_v in cal(U)_K "for almost all finite" v}.
  $
  A basis of open neighbours of one is given by subsets of the form
  $
    product_(v in S) W_v times product_(v in.not S) cal(U)_v
  $
  where $Omega_infinity subset.eq S subset Omega_K$ is finite and $W_v subset.eq cal(U)_v$ is open.
]

#remark[
  In the finite case it is enough to consider $W_v = cal(U)_v^((i))$ for some $i$.
]

#remark[
  There are natural embeddings:
  $
    forall v in Omega_K wide & K_v^times arrow.hook I_K, & wide a_v & |-> (1,dots,1,a_v,1,dots); \
    & K^times arrow.hook I_K, & wide a & |-> (a,a,a,dots).
  $
]

If we consider an extension $L|K$ and a place $v in Omega_K$, we have the decomposition
$
  L times.o_K K_v tilde.eq product_(w|v) L_w.
$
In particular, the local norm maps $N_(L_w|K_v) : L_w^times -> K_v^times$ induce a norm map from the product of the completions above $v$ to $K_v^times$, given by taking the product of the individual local norms. 

#definition(title: "Norm on ideles")[
  Let $L|K$ be a finite extension. The norm $N_(L|K) : I_L -> I_K$ is defined by
  $
    (N_(L|K)(underline(a)))_v = product_(w|v) N_(L_w|K_v)(a_w).
  $
]

#remark[
  If $L|K$ is Galois then $"Gal"(L|K)$ acts transitively on the places over $v$. In particular, the norm is invariant over these, i.e. $N_(L_w|K_v)(L_w)$ does not depend on the choice of $w|v$. When $L|K$ is Galois we can therefore pick a $w$ over every place $v$ and write
  $
    (N_(L|K)(underline(a)))_v = N_(L_w|K_v)(a_w).
  $
]

#definition(title: "Global reciprocity map")[
  The #term[global reciprocity map] is
  $
    rho_K : I_K --> G_K^"ab", wide (a_v) mapsto.long product_(v in Omega_K) rho_(K_v)(a_v).
  $
]

#remark[
  It is well defined. Indeed, if we let $rho_(L|K) : I_K -> G_K^"ab" ->> "Gal"(L|K)$, it is enough to prove the product makes sense in every $"Gal"(L|K)$. Fix a finite extension $L|K$, for almost all places $a_v$ is a unit and $L_w|K_v$ is unramified (indeed, since the extension is finite there are only finitely many ramification primes). For these cases #ref(<prop:unramified-reciprocity-explicit-formula>) guarantees $rho_(L_w|K_v)(a_v) = 1$, therefore the product is actually finite.
]

#theorem(title: "Reciprocity law")[
  The composition
  $
    K^times -->^"diag" I_K -->^(rho_K) G_K^"ab"
  $
  is trivial. In other words, for every $b in K^times$ we have
  $
    sum_(v in Omega_K) rho_(K_v)(b) = 0.
  $
] <thm:reciprocity-law>

We can reinterpet this in terms of Hilbert symbols: for every $n > 0$ consider a character $chi : G_K^"ab" -> ZZ\/n$. Let $b in K^times$ and let
$
  chi_v : G_(K_v)^"ab" --> G_K^"ab" -->^chi ZZ\/n.
$
- When $v$ is finite we defined the Hilbert symbol $(chi_v,b)_(K_v) := "inv"_v (chi_b smile delta b)$;
- When $K_v = RR$ define the real Hilbert symbol $(chi_v,b)_RR := chi_v smile delta b in H^2(RR,mu_2) tilde.eq ZZ\/2$;
- When $K_v = CC$ define the complex Hilbert symbol trivially $(chi_v,b)_CC := 1$.


#corollary[
  For every character $chi : G_K^"ab" -> ZZ\/n$ and element $b in K^times$ we have
  $
    product_(v in Omega_K) (chi_v,b)_(K_v) = 1.
  $
] <cor:hilbert-reciprocity-law>

#new-theorem(kind: "fact", numbering: false)[
  #ref(<thm:reciprocity-law>) and #ref(<cor:hilbert-reciprocity-law>) are in fact equivalent.
]

#remark[
  If $mu_n subset K$ we have the Hilbert symbol $K^times times K^times -> mu_n$ and for every $a,b in K^times$ the result is
  $
    product_(v in Omega_K) (a,b)_(K_v) = 1.
  $
  In particular, for $n=2$ we always have $mu_2 subset K$ and we recover the classical reciprocity law (#ref(<thm:classical-reciprocity-law>)).
]

=== The reciprocity law over $QQ$

#lemma[
  Let $L|K$ be a finite extension. There is a commutative diagram
// https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJJX0wiXSxbMSwwLCJHX0xeXCJhYlwiIl0sWzAsMSwiSV9LIl0sWzEsMSwiR19LXlwiYWJcIiJdLFswLDEsInJob19MIl0sWzIsMywicmhvX0siXSxbMCwyLCJOXyhMfEspIiwyXSxbMSwzXV0=
#align(center, diagram({
	node((0, 0), [$I_L$])
	node((1, 0), [$G_L^"ab"$])
	node((0, 1), [$I_K$])
	node((1, 1), [$G_K^"ab"$])
	edge((0, 0), (1, 0), [$rho_L$], label-side: left, "->")
	edge((0, 1), (1, 1), [$rho_K$], label-side: left, "->")
	edge((0, 0), (0, 1), [$N_(L|K)$], label-side: right, "->")
	edge((1, 0), (1, 1), "->")
}))
] <lemma:norm-restriction-dual-idele>

#proof[
  Apply #ref(<lemma:norm-restriction-dual>) in every finite component.
]

#corollary[
  $
    N_(L|K)(I_L) subset.eq ker rho_(L|K).
  $
] <cor:norm-trivial-reciprocity>

#proof[
  From the commutativity of the diagram in #ref(<lemma:norm-restriction-dual-idele>) the maps
  $
    I_L -->^(N_(L|K)) I_K -->^(rho_K) G_K^"ab" --> "Gal"(L|K), wide I_L -->^(rho_L) G_L^"ab" --> G_K^"ab" --> "Gal"(L|K),
  $
  coincide. Since $"coker"(G_L^"ab" -> G_K^"ab") tilde.eq "Gal"(L|K)$ the latter is trivial.
]

#new-theorem(kind: "strategy", numbering: false)[
  To prove #ref(<thm:reciprocity-law>) over $QQ$ we shall define for every $p$ (including $p=infinity$) a homomorphism $psi_p : QQ_p^times -> G_QQ^"ab"$ that satisfies the reciprocity law, then prove this is exactly the reciprocity map $psi_p = rho_(QQ_p)$.
]

#proof[
  Fix an element $a_p in QQ_p^times$. To define $psi_p (a_p) in G_QQ^"ab"$, it is enough to define its action on the roots of unity $zeta in mu_(ell^r)$ for every prime $ell$ and $r > 0$ (indeed, recall that $QQ^"ab"=QQ(mu_infinity)$ by #ref(<thm:global-kronecker-weber>)). Fix a prime $ell$ and a root of unity $zeta$ as above.
  - When $p eq.not ell$ the extension $QQ_p (zeta)|QQ_p$ is unramified and $rho_(QQ_p (zeta)|QQ_p)(a_p)$ acts as $F^(v_p (a_p))$ by #ref(<prop:unramified-reciprocity-explicit-formula>). We therefore define $psi_p (a_p)(zeta) := zeta^(p^(v_p (a_p)))$.
  - When $p = infinity$ we define $psi_p (a_p)(zeta) = zeta^("sign"(a_p))$.
  - When $p = ell$ write $a_ell = ell^(v_ell (a_ell)) u_ell$ for some unit $u_ell$. Since $u_ell in ZZ_ell$ we can set $zeta^(u_ell) = zeta^(u_ell mod ell^r)$. Define $psi_p (a_p)(zeta) = zeta^(u_ell^(-1))$.

  To recap, we define the map $psi_p : QQ_p^times -> G_QQ^"ab"$ as
  $
    psi_p (a_p)(zeta) = cases(
      zeta^(p^(v_p (a_p))) & "if" p eq.not ell","infinity,
      zeta^(u_ell^(-1)) & "if" p = ell,
      zeta^("sign"(a_p)) & "if" p = infinity.
    )
  $
  Similarly to what we did with the reciprocity maps, we can define
  $
    psi_QQ (underline(a)) = sum_(p in Omega_p) psi_p (a_p),
  $
  since $v_p (a_p) = 0$ for all but finitely many $p$. We denote by $psi_(K|QQ)$ the composition
  $
    psi_(K|QQ) : I_K -->^(psi_QQ) G_QQ^"ab" --> "Gal"(K|QQ).
  $

  We claim that the so defined maps indeed satisfy the reciprocity law (proven in #ref(<lemma:explicit-reciprocity-law>)). Moreover, we claim that they correspond to the local reciprocity maps (proven in #ref(<lemma:explicit-reciprocity-map>)), concluding the proof when $K=QQ$.
]

#lemma[
  Let $psi_p$ be defined as above. If $b in QQ^times$ we have
  $
    sum_(p in Omega_QQ) psi_p (b) = 0.
  $
] <lemma:explicit-reciprocity-law>

#proof[
  Let $zeta$ be as above. We have
  $
    (sum_(p in Omega_QQ) psi_p (b) )(zeta) = zeta^m,
  $
  for some $m$. Let $b = u_ell ell^(v_ell (b))$, from the definition of $psi_p$ we compute
  $
    m = u_ell^(-1) "sign"(b) product_(p eq.not ell, infinity) p^(v_p (b)) = b^(-1) "sign"(b) product_(p eq.not infinity) p^(v_p (b)) = b^(-1) b = 1,
  $
  as desired.
]

#remark[
  1. The norm $N_(K_v|QQ_p) : K_v^times -> QQ_p^times$ is continuous (indeed, every $sigma$ is continuous itself);
  2. The homomoprhisms $psi_p : QQ_p^times -> G_QQ^"ab"$ are continuous.
]

#theorem(title: "Weak approximation")[
  If $S subset Omega_K$ is finite, the immersion $K^times -> product_(v in S) K_v^times$ has dense image.
] <thm:weak-approximation>

#lemma[
  If $K subset.eq QQ(zeta)$, then $N_(K|QQ)(I_K) subset.eq ker psi_(K|QQ)$.
] <lemma:explicit-trivial-norm>

#proof[
  Let $(a_v) in I_K$ and let $m$ be the order of $zeta$. Define $S_QQ = { p | m } union { infinity }$ and $S_K$ as the set of places of $K$ over $S_QQ$. From #ref(<thm:weak-approximation>) there is an element $c in K^times$ arbitrarily close to $(a_v)_(v in S_K) in product_(v in S_K) K_v^times$. Set $underline(b) := (c^(-1) a_v) in I_K$, we have
  $
    N_(K|QQ)(underline(a)) = N_(K|QQ)(underline(c)) dot N_(K|QQ)(underline(b)).
  $
  From #ref(<lemma:explicit-reciprocity-law>) we have $psi_(K|QQ)(N_(K|QQ)(underline(c))) = 0$, so it is enough to prove the lemma for $underline(b)$.

  For every prime $p in S_QQ$ the element $N_(K|QQ)(underline(b))$ is very close to $1$ (by continuity of $N_(K|QQ)$) and therefore $psi_p (N_(K|QQ)(underline(b))_p) = 0$ (by continuity of $psi_p$).

  For $p in.not S_QQ$ the same conclusion follows from the formula for $psi_p$ in the unramified case.

  dimostrazione
]

#lemma[
  For all $p$ we have $psi_p (QQ_p^times) subset D_p$ and the composite map
  $
    QQ_p^times -->^(psi_p) D_p -->^tilde G_(QQ_p)^"ab"
  $
  is the local reciprocity map $rho_(QQ_p)$.
] <lemma:explicit-reciprocity-map>

#proof[
  - #boxed[$psi_p (QQ_p^times) subset D_p$] Let $K|QQ$ be a finite extension such that $K subset QQ(zeta)$ and $K$ is fixed by $D_p$. When $v$ is a place of $K$ over $p$ we have $K_v = QQ_p$.
    Let $a_p in QQ_p^times$ and consider the idele $underline(a_p) = (1,dots,1,a_p,1,dots) in I_QQ$. It trivially is a norm $underline(a_p) in N_(K|QQ)(I_K)$, therefore by #ref(<lemma:explicit-trivial-norm>) its image $psi_QQ (underline(a_p)) = psi_p (a_p)$ has trivial image in $"Gal"(K|QQ)$. By passing to the inverse limit over all such extensions $K|QQ$ we get $psi_p (a_p) in D_p$.
  - #boxed[$psi_p = rho_p$] To prove it we shall use #ref(<prop:explicit-reciprocity-map>). By construction $psi_p$ acts like $rho_p$ on unramified extensions. We need to prove that for every finite abelian extension $L_v|QQ_p$ the image $psi_(L_v|QQ_p)(N_(L_v|QQ_p)(L_v^times))$ is a trivial element of $"Gal"(L_v|QQ_p)$.

    Let $L_v|QQ_p$ be a finite abelian extension. The Galois group $G_(L_v)^"ab"$ is an open subgroup of $D_p tilde.eq G_(QQ_p)^"ab"$, denote it by $H_p <= D_p$.
    Let $M|QQ$ be a finite abelian extension fixed by $H_p$ and denote by $M_v$ its completion in $L_v$. Let $a_p in QQ_p^times$ be a norm from $L_v^times$, it also is a norm from $M_v^times$. In particular, the idele $underline(a_p) in I_QQ$ is a norm from $I_M$ and by #ref(<lemma:explicit-trivial-norm>) we conclude $psi_p (a_p)$ has trivial image in $"Gal"(M|QQ)$. By making $M$ vary we deduce $psi_p (a_p)$ has trivial image in $"Gal"(L_v|QQ_p)$, as desired.
]

=== Extension to general number fields

The idele group of $QQ$ is known explicitly:

#proposition(title: "Idele group of " + $QQ$)[
  $
    I_QQ = hat(cal(U))_QQ times QQ^times times RR_(>0), wide "where" hat(cal(U))_QQ := product_p ZZ_p^times.
  $
]

#proof[
  There is a natural map $hat(cal(U))_QQ times QQ^times times RR_(>0) -> I_QQ$ given by the product of the embeddings.
  - #boxed[surjectivity] Let $underline(a) = (a_p) in I_QQ$ and define $c := "sign"(a_infinity) product_p p^(v_p (a_p)) in QQ^times$. We have $underline(a) = c (c^(-1) a_p)$, where $(c^(-1) a_p) in hat(cal(U))_QQ times RR_(>0)$.
  - #boxed[injectivity] Suppose $(u_p) dot c dot a_infinity = 1 in I_QQ$. For every prime $p$ we have $u_p dot c = 1$, therefore $c$ is a unit in $ZZ$. Since $a_infinity dot c = 1$ we must have $c = 1$, and thus $u_p = 1, a_infinity = 1$ as well.
]

#corollary[
  The reciprocity map $rho_QQ : I_QQ -> G_QQ^"ab"$ is surjective and its kernel is $QQ^times times RR_(>0) subset I_QQ$.
]

#proof[
  By the reciprocity law (#ref(<thm:reciprocity-law>)) we have $QQ^times subset ker rho_QQ$. Moreover, at the real place the reciprocity map is $rho_RR : RR^times \/ RR_(>0) arrow.tilde "Gal"(CC|RR)$. Therefore, the global reciprocity map factors through
  $
    product_p ZZ_p^times = hat(cal(U))_QQ tilde.eq I_QQ \/ QQ^times times RR_(>0) --> G_QQ^"ab" tilde.eq "Gal"(QQ(mu_infinity)|QQ) tilde.eq product_p ZZ_p^times.
  $
  By local class field theory every component is an isomorphism, hence the resulting map is indeed the identity.
]

#new-theorem(kind: "fact", numbering: false)[
  $
    "Br"(QQ) = union.big_("finite cyclic" L|QQ) "Br"(L|QQ).
  $
]

not too long nor involved dimostrazione :/

== Reciprocity isomorphisms and the existence theorem

#definition(title: "Idele class group")[
  The #term[idele class group] of $K$ is
  $
    C_K := I_K \/ K^times.
  $
]

#remark[
  From the reciprocity law (#ref(<thm:reciprocity-law>)) the restriction map $rho_K$ induces the maps
// https://q.uiver.app/#r=typst&q=WzAsMyxbMCwwLCJDX0siXSxbMSwwLCJHX0teXCJhYlwiIl0sWzEsMSwiXCJHYWxcIihMfEspIl0sWzAsMSwidGlsZGUocmhvKV9LIl0sWzEsMiwiIiwwLHsic3R5bGUiOnsiaGVhZCI6eyJuYW1lIjoiZXBpIn19fV0sWzAsMiwidGlsZGUocmhvKV8oTHxLKSIsMl1d
#align(center, diagram({
	node((-1, -1), [$C_K$])
	node((0, -1), [$G_K^"ab"$])
	node((0, 0), [$"Gal"(L|K)$])
	edge((-1, -1), (0, -1), [$tilde(rho)_K$], label-side: left, "->")
	edge((0, -1), (0, 0), "->>")
	edge((-1, -1), (0, 0), [$tilde(rho)_(L|K)$], label-side: right, "->")
}))
  for any finite abelian extension $L|K$. Moreover, if $N_(L|K) : I_L -> I_K$ is the norm map, the commutative diagram
// https://q.uiver.app/#r=typst&q=WzAsNCxbMCwwLCJMXnRpbWVzIl0sWzEsMCwiSV9MIl0sWzAsMSwiS150aW1lcyJdLFsxLDEsIklfSyJdLFswLDEsIiIsMCx7InN0eWxlIjp7InRhaWwiOnsibmFtZSI6Imhvb2siLCJzaWRlIjoidG9wIn19fV0sWzIsMywiIiwwLHsic3R5bGUiOnsidGFpbCI6eyJuYW1lIjoiaG9vayIsInNpZGUiOiJ0b3AifX19XSxbMSwzLCJOXyhMfEspIl0sWzAsMiwiTl8oTHxLKSIsMl1d
#align(center, diagram({
	node((-1, -1), [$L^times$])
	node((0, -1), [$I_L$])
	node((-1, 0), [$K^times$])
	node((0, 0), [$I_K$])
	edge((-1, -1), (0, -1), "hook->")
	edge((-1, 0), (0, 0), "hook->")
	edge((0, -1), (0, 0), [$N_(L|K)$], label-side: left, "->")
	edge((-1, -1), (-1, 0), [$N_(L|K)$], label-side: right, "->")
}))
  guarantees that the induced map on the quotient $N_(L|K) : C_L -> C_K$ is well defined.
]

#theorem(title: "Global reciprocity isomoprhism")[
  Let $L|K$ be a finite abelian extension. The map $tilde(rho)_(L|K)$ induces an isomorphism
  $
    overline(rho)_(L|K) : C_K \/ N_(L|K)(C_L) -->^tilde "Gal"(L|K).
  $
] <thm:global-reciprocity-isomorphism>

#remark[
  Such a map exists. Indeed, from #ref(<cor:norm-trivial-reciprocity>) by passing to the quotient we deduce $N_(L|K)(C_L) subset.eq ker tilde(rho)_(L|K)$.
]

#proof[
  The proof relies on the following two facts:
  1. The map $tilde(rho)_(L|K) : C_K -> "Gal"(L|K)$ is surjective.
  2. We have $bar(C_K \/ N_(L|K)(C_L)) <= [L:K]$.
  We shall prove them later (see #ref(<cor:global-reciprocity-surjectivity>) and #ref(<cor:global-reciprocity-bound>)), using analytic methods.
]

An important reformulation of #ref(<thm:global-reciprocity-isomorphism>) is the following: there is an exact sequence
$
  K^times \/ N_(L|K)(L^times) -->^((*)) I_K \/ N_(L|K)(I_L) -->^(rho_(L|K)) "Gal"(L|K) --> 0.
$
By the _Hasse norm theorem_, when $L|K$ is cyclic the map $(*)$ is injective (this is an example of a _local-global principle_: in this case, an element is a global norm if and only if it is a norm locally everywhere).
Moreover, in the Galois case we have
$
  I_K \/ N_(L|K)(I_L) tilde.eq plus.big.o_v K_v^times \/ N_(L_w|K_v)(L_w^times).
$
If we let $"Gal"(L|K) tilde.eq ZZ\/n$ by #ref(<lemma:brauer>) we obtain the exact sequence
$
  0 --> "Br"(L|K) --> plus.big.o_v "Br"(L_w|K_v) -->^(sum "inv"_v) ZZ\/n --> 0.
$

#new-theorem(kind: "fact", numbering: false)[
  $
    "Br"(K) = union.big_("finite cyclic" L|K) "Br"(L|K).
  $
]

Due to the fact, we obtain the following theorem:

#theorem(title: "Albert-Brauer-Hasse-Noether")[
  Let $K$ be a number field. There is an exact sequence
  $
    0 --> "Br"(K) --> plus.big.o_v "Br"(K_v) -->^(sum "inv"_v) QQ\/ZZ --> 0.
  $
]

=== The global existence theorem

We shall now prove the global analogue of #ref(<thm:local-existence-theorem>).

#definition(title: "Norm subgroups")[
  A subgroup $H <= C_K$ is a #term[norm subgroup] if there is a finite abelian extension $L|K$ such that $H = N_(L|K)(C_L)$.
]

#corollary[
  Let $L_1,L_2|K$ be two finite abelian extensions. We have
  $
    L_1 = L_2 <==> N_(L_1|K)(C_(L_1)) = N_(L_2|K)(C_(L_2)).
  $
]

#proof[
  Analogous to the local case, see #ref(<cor:extension-norm-uniqueness>).
]

#new-theorem(kind: "facts", numbering: false)[
  We endow $C_K$ with the quotient topology induced from $I_K$.
  - The subset $K^times subset I_K$ is closed an discrete ($=>C_K$ is Hausdorff);
  - The group $I_K$ is locally compact ($=> C_K$ is also locally compact);
  - The norm $N_(L|K) : I_L -> I_K$ is continuous ($=> N_(L|K) : C_L -> C_K$ is also continuous).
]

#lemma[
  If $L|K$ is a finite abelian extension then $N_(L|K)(C_L)$ is an open subset of $C_K$ of finite index.
]

#proof[
  - #boxed[finite index] From #ref(<thm:global-reciprocity-isomorphism>) the quotient $C_K\/N_(L|K)(C_L) tilde.eq "Gal"(L|K)$ is finite;
  - #boxed[open] We need to show $N_(L|K)(I_L) subset I_K$ is open. Let $S_"nr"$ be the set of places of $K$ that are unramified in $L$. Its complement $Omega_K without S_"nr"$ is finite. If $v in S_"nr"$ then for every place $w|v$ we have $cal(U)_(K_v) subset N_(L_w|K_v)(cal(U)_(L_w))$.
    In general, the norm subgroup $N_(L_w|K_v)(L_w^times) subset K_v^times$ is an open subset because it has finite index (by #ref(<thm:local-reciprocity-isomorphism>)) (it is also true at $K_v = RR$).
    Therefore, the norm subgroup contains
    $
      N_(L|K)(I_L) supset product_(v in S_"nr") cal(U)_(K_v) times product_(v in.not S_"nr") N_(L_w|K_v)(L_w^times),
    $
    which is open.
]

#lemma[
  Let $H <= C_K$ be an open subgroup of finite index.
  1. If there is a finite cyclic extension $L|K$ such that $N_(L|K)^(-1)(H) subset.eq C_L$ is a norm subgroup, then $H$ is a norm subgroup.
  2. If $H$ contains a norm subgroup, then it is a norm subgroup.
] <lemma:norm-subgroup>

#proof[
  1. Analogous to the local case, see dimostrazione.
  2. Let $H^L := N_(L|K)(C_L) subset H$. The quotient $H\/H^L$ is a subgroup of the Galois group
    $
      H\/H^L subset C_K\/N_(L|K)(C_L) tilde.eq "Gal"(L|K).
    $
    By Galois correspondence there is an intermediate field $L supset L' supset K$ with Galois group
    $
      C_K\/N_(L'|K)(C_(L')) tilde.eq "Gal"(L'|K) tilde.eq "Gal"(L|K) / (H\/H^L) tilde.eq C_K\/H,
    $
    which proves $H$ is a norm subgroup.
]

#proposition[
  Let $n > 0$. If every open subgroup of $C_K(mu_n)$ containing $n C_K(mu_n)$ is a norm subgroup, the same holds for $C_K$.
]

#proof[
  Let $H subset C_K$ be an open subgroup of finite index containing $n C_K$.
  If $L|K$ is a finite extension, then $H_L := N_(L|K)^(-1)(H) subset C_L$ is again an open subgroup of finite index containing $n C_L$. Indeed:
  - it is open because $N_(L|K)$ is continuous;
  - it contains $n C_L$ because $N_(L|K)$ is a homomorphism;
  - it has finite index since $C_L\/H_L tilde.eq N_(L|K)(C_L)\/(N_(L|K)(C_L) inter H) subset C_K\/H$ is finite.
  Let $K(mu_n)|K$ be a finite cyclotomic extension (in particular it is abelian). There is a chain of subextensions $K = L_0 subset dots subset L_r = K(mu_n)$ such that every $L_i|L_(i-1)$ is a finite cyclic extension. The subgroup $N_(L_i|K)^(-1)(H)$ is open of finite index and contains $n C_(L_i)$. By applying #ref(<lemma:norm-subgroup>) via descending induction we get that $N_(L_i|K)^(-1)(H)$ is a norm subgroup for each $i$. In particular, $N_(L_0|K)^(-1)(H) = H$ is a norm subgroup.
]

We may therefore assume $mu_n subset K$. Indeed, by Kummer theory every fininte abelian extension of exponent $n$ is generated by a finite number of $n$-th roots.

#definition(title: $S$ + "-units")[
  Let $S$ be a finite set of places such that $Omega_infinity subset.eq S$. The #term[$S$-units] in $K$ are the subset
  $
    cal(O)_S^times := {a in K^times : v(a) = 0 "for every" v in.not S}.
  $
]

#theorem(title: "Dirichlet " + $S$ + "-unit theorem")[
  $
    cal(O)_S^times = mu_K times ZZ^(bar(S) - 1).
  $
]

Here we denote by $mu_K$ the roots of unity in $K$. Recall that in $S$ we count pairs of conjugate complex places as one.

If $mu_n subset K$ then $bar(mu_K)$ is divisible by $n$, hence we have $cal(O)_S^times \/ cal(O)_S^(times n) tilde.eq (ZZ\/n)^bar(S)$. The extension $L^S := K(root(n, cal(O)_S^times))$ is generated by the $n$-th roots of a basis of $(O)_S^times \/ cal(O)_S^(times n)$, in particular it is finite.
From Kummer theory we have the identification
$
  K^times \/ K^(times n) & -->^tilde H^1(K,mu_n) tilde.eq & & "Hom"(G_K^"ab",ZZ\/ n), \
  cal(O)_S^times \/ cal(O)_S^(times n) & --> & & "Hom"("Gal"(L^S|K),ZZ\/n).
$
From duality of finite groups we deduce $"Gal"(L^S|K) tilde.eq (ZZ\/n)^bar(S)$.

#definition(title: "Large enough subset of places")[
  We say a subset $S subset.eq Omega_K$ is #term[large enough] if it contains $Omega_infinity$ and a finite set of places $v$ corresponding to some prime ideals $frak(p)_v$ that generate $"Cl"(K)$.
]

#lemma[
  Let $S$ be large enough.
  1. Consider
    $
      I^S := product_(v in S) K_v^times times product_(v in.not S) cal(U)_(K_v) subset I_K,
    $
    the composite map $I^S -> I_K -> C_K$ is surjective.
  2. If moreover $mu_n subset K$, then
    $
      ker(cal(O)_S^times --> product_(v in S) K_v^times\/K_v^(times n)) = cal(O)_S^(times n).
    $
]

#proof[
  dimostrazione
]

#lemma[
  If $K_v | QQ_p$ is a finite extension, then
  $
    |K_v^times \/ K_v^(times n)| = n |mu_n (K_v)| p^(v_p (n) [K_v:QQ_p]).
  $
  In particular, if $mu_n in K_v$ this amounts to $n^2 p^(v_p (n) [K_v:QQ_p])$.
]

#proof[
  dimostrazione
]

#proposition[
  Suppose $mu_n subset K$ and let $S$ be large enough. Then the norm subgroup $N_(L^S|K)(C_(L^S)) subset.eq C_K$ is given by the quotient of
  $
    E_n^S := product_(v in S) K_v^(times n) times product_(v in.not S) cal(U)_(K_v) subset I_K.
  $
]

#proof[
  dimostrazione
]


#theorem(title: "Existence theorem")[
  For every open subgroup of finite index $H <= C_K$ there exists a unique finite abelian extension $L|K$ such that $H = N_(L|K)(C_L)$.
] <thm:global-existence-theorem>

#proof[
  dimostrazione
]

#definition(title: "Class field")[
  Such a field $L$ is called the #term[class field] associated with $H$.
]

#remark[
  If we let $H$ to be the image in $C_K$ of $product_(v in Omega_f) cal(U)_(K_v) times product_(v in Omega_infinity) K_v^times$ then the quotient
  $
    C_K \/ H tilde.eq plus.big.o_(v in Omega_f) ZZ\/K^times tilde.eq "Cl"(K)
  $
  is the ideal class group. It is finite.
]

#definition(title: "Hilbert class field")[
  The class field of such $H$ is called the #term[Hilbert class field] of $K$.
]

#definition(title: "Idele module")[
  We define the #term[idele module] map $N : I_K -> RR_(>= 0)$ as
  $
    N(a) := product_(v in Omega_K) |a_v|_v.
  $
]

Recall that the absolute value $|dot|_v : K_v -> RR_(>=0)$ on every place $v in Omega_K$ is given by:
- #boxed[$v$ finite] Let $p_v in cal(O)_K$ be prime associated to the place $v$. We let $|a_v|_v = |cal(O)_K\/p_v|^(-v(a_v))$;
- #boxed[$v$ real] The usual real absolute value $|a_v|_RR = |a_v|$;
- #boxed[$v$ complex] The square root of complex absolute value $|a_v|_CC = sqrt(|a_v|)$.

#remark[
  On elements of the base field $a in K^times$ we have $N(a)=1$. Therefore the module map descends on the idele class group $overline(N) : C_K -> RR_(>=0)$.
]

#definition(title: "Module one idele classes")[
  We set
  $
    C_K^1 := ker(C_K -->^overline(N) RR_(>=0))
  $
]

#lemma[
  There is a (non-canonical) decomposition $C_K tilde.eq C_K^1 times RR_(>0)$.
] <lemma:idele-class-group-decomposition>

#proof[
  dimostrazione
]

#proposition[
  The topological group $C_K^1$ is compact.
]

#proof[
  dimostrazione
]

#theorem[
  The global reciprocity map $tilde(rho)_K : C_K -> G_K^"ab"$ is continuous and surjective. Its kernel is the connected component of the identity $C_K^0 subset C_K$, hence we get an isomorphism of topological groups
  $
    C_K\/C_K^0 tilde.eq G_K^"ab".
  $
]

#remark[
  We have
  $
    C_K^0 tilde.eq ((hat(Z) times RR)\/ZZ)^(r+s-1) times (SS^1)^2 times RR_(>0)^times,
  $
  where $r$ is the number of real places and $s$ is the number of complex places of $K$. In particular, the group $C_K^0$ is divisible. Moreover, since $G_K^"ab"$ is profinite, it is the maximal divisible subgroup of $C_K$. Therefore for every $n>0$ the map $hat(rho)_(K,n) : C_K\/n -> G_K^"ab"\/n$ is an isomorphism.
]

#proof[
  It is continuous: #exercise

  Since $G_K^"ab"$ is a totally disconnected group we have $C_K^0 subset.eq ker tilde(rho)_K$. In particular, $RR_(>0) subset.eq ker tilde(rho)_K$ and by #ref(<lemma:idele-class-group-decomposition>) we deduce $tilde(rho)_K (C_K) = tilde(rho)_K (C_K^1)$. Since $C_K^1$ is compact, its image in $C_K^"ab"$ is compact. The group $C_K^"ab"$ is Hausdorff, therefore $tilde(rho)_K (C_K^1)$ is closed in $C_K^"ab"$. Moreover, since on every finite quotient $tilde(rho)_K$ is surjective, we deduce $tilde(rho)_K (C_K^1)$ is also dense in $G_K^"ab"$. We conclude that $tilde(rho)_K$ is surjective.

  Applying the lemma once more, the group $C_K\/C_K^0$ is a quotient of $C_K^1$, therefore it is compact. By definition it is also totally disconnected, hence it is a profinite group ($C_K$ is Hausdorff and $C_K^0$ is closed). Let $x in C_K\/C_K^0$ be a non-trivial element. Since the intersection of a basis of open neighbourhoods of $0$ is trivial, there must be an open subset $overline(U) subset C_K\/C_K^0$ of finite index that does not contain $x$. Its preimage $U subset C_K$ is still open of finite index. By #ref(<thm:global-existence-theorem>) there is a finite abelian extension $L|K$ such that $U=N_(L|K)(C_L)$. By #ref(<thm:global-reciprocity-isomorphism>) this means $x$ has non-trivial image in $"Gal"(L|K)$, therefore is has non-trivial image in $G_K^"ab"$.
]

== Ray class fields and conductors

#definition(title: "Modulus")[
  A #term[modulus] is an element of the free abelian monoid on $Omega_K$. It can be written as a formal product
  $
    frak(m) = product_(v in Omega_K) v^(n_v),
  $
  where $n_v in ZZ_(>=0)$ and they are almost all $0$.
  Set $v(frak(m)) = n_v$, we say that $frak(m)$ divides $frak(m)'$ when $v(frak(m))<=v(frak(m)')$.
]

#remark[
  When $n_v = 0$ for every infinite place $v in Omega_infinity$, a modulus $frak(m)$ corresponds to an ideal in $cal(O)_K$.
]

Consider the subgroups $cal(U)_v^((n_v)) subset.eq K_v^times$ given by
$
  cal(U)_v^((n_v)) := cases(
    cal(U)_(K_v)^((n_v)) & "if" v "is finite",
    RR^times & "if" v "is real and" n_v = 0,
    RR^times_(>0) & "if" v "is real and" n_v > 0,
    CC^times & "if" v "is complex"
  )
$
For any modulus $frak(m)$ we set accordingly
$
  I_K^frak(m) := product_(v in Omega_K) cal(U)_v^((n_v)) subset I_K, wide C_K^frak(m) := I_K^frak(m)\/K^times subset C_K.
$

#lemma[
  The open subgroups of finite index of $C_K$ are all and only the subgroups that contain some $C_K^frak(m)$.
]

#proof[
  dimostrazione
]

#definition(title: "Ray class field")[
  The #term[ray class field] for the modulus $frak(m)$ is the finite abelian extension $K^frak(m)|K$ such that $"Gal"(K^frak(m)|K) tilde.eq C_K\/C_K^frak(m)$.
]

#remark[
  By the existence theorem (#ref(<thm:global-existence-theorem>)) the ray class field is well defined for every modulus.
  
  When $frak(m)=1$ the associated ray class field is the #term[Hilbert class field] of $K$ we already encountered, denoted by $H_K$.
]

#corollary[
  Every finite abelian extension is contained in some ray class field $K^frak(m)$.
]

#example[
  1. When $frak(m)=1$ we get $I_K^frak(m) = product_(v in Omega_f) cal(U)_(K_v) times product_(v in Omega_infinity) K_v^times$. The quotient $I_K\/I_K^frak(m) tilde.eq cal(J)_K$ is the group of fractional ideals of $K$. Its image in the quotient is $C_K\/C_K^frak(m) tilde.eq "Cl"(K) tilde.eq "Gal"(H_K|K)$, the ideal class group of $K$.
  2. When $K=QQ$ then a modulus is either of the form $m$ or $m infinity$, with $m in ZZ_(>=0)$. In fact, $QQ$ has only one archimedean place. We have $QQ^(m infinity) = QQ(mu_m)$.
]

#definition(title: "Conductor")[
  Let $L|K$ be a finite abelian extension. Its #term[conductor] is
  $
    frak(f) := gcd{frak(m) : L subset.eq K^frak(m)}
  $
]

#proposition[
  We have $frak(f) = product_(v in Omega_K) v^(f_v)$ where
  $
    f_v := cases(
      min{n:cal(U)_K^((n)) in ker rho_(L_w|K_v)} & "if" v "is finite",
      0 & "if" v "is infinite and" L_w=K_v,
      1 & "if" v "is infinite and" L_w=CC","K_v=RR,
    )
  $
]

#proof[
  dimostrazione
]

#corollary[
  A finite place $v$ ramifies in $L$ if and only if $v|frak(f)$.
]

#proof[
  dimostrazione
]

#corollary[
  The Hilbert class field of $K$ is the maximal unramified abelian extension of $K$ in which real places split into two complex places.
]

#remark(title: "Principal ideal theorem")[
  Every ideal of $cal(O)_K$ generates a principal ideal in $cal(O)_(H_K)$.
]

== Density theorems and applications

#definition(title: "Dirichlet series")[
  A #term[Dirichlet series] is an infinite series of the form
  $
    sum_(n=1)^infinity a_n dot n^(-s),
  $
  where $a_n in CC$ and $s$ is a complex variable.
]

#example(title: "Riemann zeta function")[
  The Dirichlet series given by taking $a_n = 1$ for every $n$ is called the #term[Riemann zeta]:
  $
    zeta(s) := sum_(n=1)^infinity 1 / n^(-s).
  $
]

#new-theorem(kind: "fact", numbering: false)[
  If the series $sum_(n=1)^infinity a_n n^(-s)$ converges at $s=s_0$, then it converges in the half plane $Re(s) > Re(s_0)$ uniformly on any compact subset.
]

#lemma[
  Let $A_n := sum_(k=1)^n a_k$. If there exist constants $C,sigma_1 > 0$ such that $|A_n|<= C n^(sigma_1)$ for all $n$, then the series $sum_(n=1)^infinity a_n n^(-s)$ converges for $Re(s) > sigma_1$ and converges absolutely for $Re(s)>= sigma_1 + delta$, for every $delta > 0$.
] <lemma:dirichlet-convergence>

#proof[
  dimostrazione
]

#proposition[
  1. The Riemann zeta $zeta(s) = sum_(n=1)^infinity 1 \/ n^s$ converges for $Re(s)>1$;
  2. The Riemann zeta has a meromorphic continuation to $Re(s) > 0$ with a single simple pole at $s=1$ with residue $1$.
    _(more is true: it can be extended to all $CC$)_
]

#proof[
  dimostrazione
]

#proposition(title: "Euler product expansion")[
  The Riemann zeta can be expressed as
  $
    zeta(s) = product_(p "prime") (1-p^(-s))^(-1),
  $
  converging for $Re(s) > 1$.
]

#proof[
  dimostrazione
]

#definition(title: "Dedekind zeta function")[
  Let $K|QQ$ be a finite extension. The #term[Dedekind zeta function] of $K$ is
  $
    zeta_K (s) := sum_((0) eq.not I subset cal(O)_K) N(I)^(-s),
  $
  where $N(I) := |cal(O)_K\/I|$.
]

#remark[
  When $K=QQ$ the Dedekind zeta is exactly the Riemann zeta.
]

#proposition[
  1. The Dedekind zeta $zeta_K (s)$ converges for $Re(s) > 1$ and converges absolutely for $Re(s) > 1 + delta$, for every $delta > 0$;
  2. The Dedekind zeta has an analytic continuation to $Re(s) > 1 - 1 / [K:QQ]$, except for a simple pole at $s=1$;
  3. For $Re(s) > 1$ we have the Euler product
    $
      zeta_K (s) = product_((0) eq.not frak(p) "prime" subset cal(O)_K) (1-N(frak(p))^(-s))^(-1).
    $
] <prop:dedekind-zeta-properties>

#proof[
  dimostrazione
]

#definition(title: "Dirichlet density")[
  Let $A$ be a set of non-zero prime ideals in $cal(O)_K$. The #term[Dirichlet density of $A$] is
  $
    delta(A) := lim_(s->1)(sum_(P in A) N(P)^(-s)) / (sum_P N(P)^(-s)).
  $
]

#remark[
  The natural density of $A$ is given by
  $
    lim_(N -> infinity) (\#{P in A : N(P) <= N}) / (\#{P : N(P) <= N}).
  $
  One can prove that if it exists, then it equals the Dirichlet density $delta(A)$.
]

#remark[
  In the proof #ref(<prop:dedekind-zeta-properties>) we have seen that in a neighbourhood of $1$ we have
  $
    log zeta_K (s) = sum_P N(P)^(-s) + "holomorphic part".
  $
  On the other hand, the logarithmic derivative of $zeta_K (s)$ is
  $
    dif / (dif s) log zeta_K (s)= (zeta_K '(s)) / (zeta_K (s)) = - 1 / (s-1) + "holo.",
  $
  by intergrating locally we get
  $
    log zeta_K (s) = - log(s-1) + "holo." = log(1 / (s-1)) + "holo."
  $
  This shows $sum_P N(P)^(-s) = -log(s-1) + "holo".$, hence we can compute the Dirichlet density as
  $
    delta(A) = lim_(s->1)(sum_(P in A) N(P)^(-s)) / log(1 / (s-1)).
  $
  Moreover, we can restrict the computation to primes $P$ that have prime norm $N(P)$. In fact, if $N(P)$ is at least a second power of a prime, then it contributes to the holomorphic part of the summation.
]

#proposition[
  Let $L|K$ be a finite extension and let
  $
    A = {(0) eq.not P subset cal(O)_K : P "splits completely in" cal(O)_L}.
  $
  Its Dirichlet density is
  $
    delta(A) = 1 / [L:K].
  $
] <prop:completely-split-density>

#proof[
  dimostrazione
]

#corollary[
  If $L|K$ is a finite abelian extension, the reciprocity map $rho_(L|K) : I_K -> "Gal"(L|K)$ is surjective.
] <cor:global-reciprocity-surjectivity>

#proof[
  dimostrazione
]

From now on $H subset C_K$ is an open subgroup of finite index and $P subset cal(O)_K$ is a non-zero prime ideal.

#definition[
  Let $c_0 in C_K\/H$. Denote by $v = v_P$ the place of $K$ corresponding to the prime $P$. We say that #term[$P equiv c_0 mod H$] if
  - the image of the units $cal(U)_v$ is contained in $H$;
  - every prime element $pi_v in K_v^times$ maps to $c_0$ in $C_K\/H$ via $K_v^times -> I_K -> C_K$.
]

#example[
  1. Take $H$ as the image of $product_(v in Omega_f) cal(U)_(K_v) times product_(v in Omega_infinity) K_v^times$ in $C_K$. The quotient $C_K\/H tilde.eq "Cl"_K$ is the ideal class group of $K$. Having $P equiv c_0 mod H$ means that the class of $P$ in $"Cl"_K$ is $c_0$.
  2. Let $K=QQ$ and consider a modulus $frak(m) = m dot infinity$. Take $H = C_QQ^frak(m) = C_QQ^(m dot infinity)$, its quotient is isomorphic to $C_QQ\/H tilde.eq "Gal"(QQ(mu_m)|QQ) tilde.eq (ZZ\/m ZZ)^times$. Having $(p) equiv c_0 mod H$ is the same as $p equiv c_0 mod m$.
]

#definition(title: $L$ + "-function")[
  Let $frak(m)$ be a modulus such that $C_K^frak(m) subset.eq H$ and let $chi : C_K \/ C_K^frak(m) -> CC^times$ be a character. The #term[$L$-function] associated to $chi$ is
  $
    L_frak(m)(s,chi):=product_(P divides.not frak(m))(1-chi(P)N(P)^(-s))^(-1).
  $
  where $chi(P) = chi(c_0)$ for $P equiv c_0 mod C_K^frak(m)$.
]

#remark[
  If $I = product_i P_i^(r_i)$ is an ideal in $cal(O)_K$ we say $(I,frak(m))=(1)$ if $P_i divides.not frak(m)$ for every $i$. Define $chi(I) := product_i chi(P_i)^(r_i)$, we have
  $
    L_frak(m)(s,chi) = sum_((I,frak(m))=(1)) chi(I) N(I)^(-s).
  $
]

#lemma(title: "Orthogonality of characters")[
  If $A$ is a finite abelian group, define its dual $A^or := "Hom"(A,CC^times)$.
  1. $
       sum_(a in A) chi(a) = cases(
        |A| & "if" chi = 1",",
        0 & "otherwise;"
       )
     $
  2. $
       sum_(chi in A^or) chi(a) = cases(
        |A| & "if" a = 0",",
        0 & "otherwise."
       )
     $
]

#proof[
  dimostrazione
]

#proposition[
  If $chi eq.not 1$ is a non-trivial character, the $L$-function $L_frak(m)(s,chi)$ is holomorphic for $Re(s) > 1 - 1/([K:QQ])$.
]

#proof[
  dimostrazione
]

#theorem[
  We have
  $
    delta(P equiv 0 mod H) = cases(
      |C_K\/H|^(-1),
      0
    )
  $
] <thm:mod-density>

#proof[
  dimostrazione
]

#corollary[
  If $L|K$ is a finite abelian extension, we have $bar(C_K \/ N_(L|K)(C_L)) <= [L:K]$.
] <cor:global-reciprocity-bound>

#proof[
  The subgroup $H = N_(L|K)(C_L)$ is open of finite index.
  Observe that if $P$ is completely split in $L|K$, then $P equiv 0 mod H$.
  Indeed, for such a $P$ we have $0 = "Gal"(L_w|K_v) subset "Gal"(L|K)$. From #ref(<thm:local-reciprocity-isomorphism>) we deduce $K_v^times \/ N_(L_w|K_v)(L_w^times) = 0$. In particular every prime element $pi_v in K_v^times$ comes from $pi_v in N_(L_w|K_v)(L_w^times)$. Therefore the idele $(1,dots,1,pi_v,1,dots)$ is in $N_(L|K)(C_L) = H$, in other words it maps to $0 in C_K\/H$.
  From #ref(<prop:completely-split-density>) we deduce
  $
    delta(P equiv 0 mod N_(L|K)(C_L)) >= delta(P "completely split in" L) = 1/([L:K]).
  $
  From #ref(<thm:mod-density>) we get
  $
    1 / (|C_K\/N_(L|K)(C_L)|) >= 1 / ([L:K]),
  $
  as desired.
]

#theorem[
  We have $delta(P equiv 0 mod H) = |C_K\/H|^(-1)$. If $m(chi) = 0$ for every character $chi$, then $L_frak(m)(1,chi) eq.not 0$ for every $chi eq.not 1$.
]

#corollary[
  For every class $c_0 in C_K\/H$ we have $delta(P equiv c_0 mod H) = |C_K\/H|^(-1)$.
] <cor:twisted-density>

#proof[
  We "twist" the proof of the theorem above.
  dimostrazione
]

#example(title: "Dirichlet's theorem")[
  Let $K=QQ$ and $H=C_QQ^(m dot infinity)$, we know $C_QQ\/H tilde.eq (ZZ\/m ZZ)^times$. Therefore we get
  $
    delta(p "prime" equiv c_0 mod m) = 1 / (|(ZZ\/m ZZ)^times|) = 1 / phi(m).
  $
]

#new-theorem(kind: "application", numbering: false, title: "Chebotarev density theorem")[
  Let $L|K$ be an abelian extension and let $H = N_(L|K)(C_L)$. From #ref(<thm:global-reciprocity-isomorphism>) we have $|C_K\/H|=[L:K]=|"Gal"(L|K)|$.
  Let $P$ be a prime and let $v$ be the corresponding place of $K$. If $v$ is unramified, from #ref(<prop:hilbert-symbol-frobenius>) the local reciprocity map sends a prime element $pi_v$ to the Frobenius $F_v in "Gal"(L_w|K_v) subset "Gal"(L|K)$. If we take a class $c_0 in C_K\/H$, it is sent by the reciprocity map to an element $tilde(rho)_(L|K)(c_0) = sigma in "Gal"(L|K)$. Hence the following conditions are equivalent:
  $
    P equiv c_0 mod H <==> F_v = sigma.
  $
  From #ref(<cor:twisted-density>) we get
  $
    delta(P subset cal(O)_K : P "is unramified in" L "and" F_v = sigma) = 1 / ([L:K]),
  $
  which is the _Chebotarev density theorem_.
]