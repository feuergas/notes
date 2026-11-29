#import "../prelude.typ": *

#theorem(title: "Kronecker-Weber")[
  $
    QQ^"ab" tilde.eq QQ (mu_infinity).
    $
]

#proof[
  dimostrazione
]

== The reciprocity law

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
    product_(v in Omega_K) rho_(K_v)(b) = 1.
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

=== Proof over $QQ$

long and involved dimostrazione :(

=== Extension to general number fields

The idele group of $QQ$ is known explicitly:

#proposition(title: "Idele group of " + $QQ$)[
  $
    I_QQ = hat(cal(U))_QQ times QQ^times times RR_(>= 0), wide "where" hat(cal(U))_QQ := product_p ZZ_p^times.
  $
]

#proof[
  dimostrazione
]

#corollary[
  The reciprocity map $rho_QQ : I_QQ -> G_QQ^"ab"$ is surjective and its kernel is $QQ^times times RR_(>=0) subset I_QQ$.
]

#proof[
  dimostrazione
]

#new-theorem(kind: "fact", numbering: false)[
  $
    "Br"(QQ) = union.big_("finite cyclic" L|QQ) "Br"(L|QQ).
  $
]

not too long nor involved dimostrazione :/

== Idele class group (_subject to change_)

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
  guarantees it induces a norm map on the quotient $N_(L|K) : C_L -> C_K$.
]

#theorem(title: "Global reciprocity isomoprhism")[
  Let $L|K$ be a finite abelian extension. The map $tilde(rho)_(L|K)$ induces an isomorphism
  $
    overline(rho)_(L|K) : C_K \/ N_(L|K)(C_L) -->^tilde "Gal"(L|K).
  $
] <thm:global-reciprocity-isomorphism>