#import "../math_template.typ" : *

#show : start.with(
  title   : [Building intuition for the exterior derivative],
  author  : "Soham Saha"
)

#notebox[
  We will not be proving stuff about why two definitions are equivalent and so on; leaving those unhappy bits to the unfortunate reader.
]

Let us first recall the standard way of defining the exterior derivative, before going to the setup which I claim to be more visually intuitive. Assume that $U$ is an open subset of $RR^n$.

#rect(width:100%)[
  $d$ is first defined on $0$-forms as $ (f in Omega^0 (U) isom C^oo (U))|-> (del f)/(del x_1) d x^1+...+(del f)/(del x_n) d x^n in Omega^1 (U), $ which is better stated as $ (d f)_p=D f (p), "using" T_p^* (U) isom Hom_RR (T_p (U),T_f(p) RR) $

  And then we extend it to $Omega^k (U)->Omega^(k+1) (U)$ for arbitrary $k$ in either of the two following ways (they are equivalent):
  
  - 1. (_$RR$-linearity_) $forall r_1,r_2 in RR,d (r_1 omega+r_2 tau)=r_1 d omega+r_2 d tau$.
    2. (_Graded multiplication rule_) $ forall omega in Omega^k (U),tau in Omega^l (U),d (omega and tau)=d omega and tau+(-1)^k omega and d tau$.
    3. (_Differential complex rule_) $forall omega in Omega^k (U), d (d omega)=0$.
    
  - 1. $forall f in C^oo (U),d(f d x^(i_1) and ... d x^(i_k))=d f and d x^(i_1) and ... d x^(i_k)$.
    2. Then extend linearly to non-simple $k$-forms.
]

\

Now observe that, given arbitrary $f in C^oo (U) isom Omega^0 (U)$ and $p in U$, we have $ f(q) approx f(p)+(d f)_p (q-p), $ where the approximation works better as $q->p$. This is just the first-order Taylor expansion of $f$ around $p$.

\

So at least for $k=0$, the exterior derivative satisfies the property that for all $k$-forms $omega$, $(d omega)_p$ "stores the data" of approximating $omega$ locally around $p$. 
  
"Is _this_ the abstraction that will generalize to arbitrary $k$-forms?", we ask ourselves. "Is it true, for arbitrary $k$-forms $omega$, that $(d omega)_p$ stores the data of approximating $omega$ locally around $p$?"

No, #underl[I do not think so]. I haven't yet found out a way to make this  abstraction work, and I am suspicious that this is the wrong abstraction to make in the first place. However, #underl[there _is_ another abstraction that we can make, which does work nicely]. Let us now have a look into that.

\

Define $C(p;w_0,...,w_k)$ as the singular $(k+1)$-cube in $RR^n$ given by $(x_0,...,x_k)|-> p +sum_(i=0)^k x_i w_i$. Now, let us rewrite the approximation that we had previously, $ f(q) approx f(p) + (d f)_p (q-p); "i.e.,"\ (d f)_p (q-p) approx f(q)-f(p)=int_(del C(p;q-p)) f; "so",\ (d f)_p (v) approx int_(del C (p;v)) f. $

We again ask ourselves, #indent["Is _this_ the abstraction that we were looking for?  What _is_ that rat doing in my room? Can this idea be generalized to arbitrary $k$-forms?"]

And finally, we have struck gold. With some work, we find that for an arbitrary $k$-form $omega$, $ "When" h->0,\ 1/h^(k+1)((d omega)_p (h v_0 and ...  and h v_k) - int_(del C(p;h v_0,...,h v_k)) omega) -> 0. $

We can turn this idea on its head to get an alternate definition of the exterior derivative, which is indeed equivalent to the standard definitions given above:

#rect(width:100%)[
  Given a $k$-form $omega$, define the $(k+1)$-form $d omega$ as follows: $ "For any decomposable" (k+1)"-vector" v_0 and ... and v_k,\  (d omega)_p (v_0 and ... and v_k) := lim_(h->0) 1/h^(k+1) int_(del C(p;h v_0,...,h v_k)) omega, \ "and then extend it linearly to non-decomposable multivectors." $
]

It does take work to show that (1) this definition is indeed coherent and (2) this is equivalent to the previous definitions that we saw; and I will _not_ be doing that work.

\

So, we end up with the following, #rect(width:100%)[
  Given an arbitrary $k$-form $omega$, $(d omega)_p$ is an approximation for the integral of $omega$ over boundaries of small $(k+1)$-parallelepipeds based at $p$.
]

\

#notebox[
  After having found this definition, I fed it into an LLM to check whether there are any books which actually _use_ this definition.

  And indeed, our definition matches _exactly_ with definition $6.7.1$ in Hubbard and Hubbard's _Vector Calculus, Linear Algebra, and Differential Forms: A Unified Approach_.
]