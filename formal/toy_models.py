"""Toy Bayesian models for note 001 (the anthropic fork).

Hypotheses about how the world-generating process relates to life.
For each, compute the posterior after conditioning on "an observer with my evidence E exists"
under three self-location rules:
    SSA_narrow : reference class = observers with evidence E  -> weight 1[n_E > 0]  (expected over worlds)
    SIA        : weight E[n_E]
    FNC        : weight P(n_E > 0)  (Neal; same as SSA_narrow in this coarse model)
Run directly; no inputs needed. Numbers are illustrative, not estimates.
"""

from math import log10

P_FT = 1e-10        # chance indifferent laws are life-permitting (fine-tuning)
N_PER_UNI = 1e9     # E-observers in a life-permitting universe (indifferent laws)
N_MULTI = 1e20      # universes in the multiverse hypothesis
FEC_BOOST = 1e6     # how many more observers a fecundity-biased universe yields

# name: (prior, P(n_E > 0), E[n_E])
HYP = {
    "S0  single universe, indifferent laws": (0.25, P_FT, P_FT * N_PER_UNI),
    "M   multiverse, indifferent laws":       (0.25, 1 - (1 - P_FT) ** N_MULTI if P_FT * N_MULTI < 50 else 1.0,
                                               N_MULTI * P_FT * N_PER_UNI),
    "Gp  single universe, life-permitting law": (0.25, 1.0, N_PER_UNI),
    "Gf  single universe, fecundity law":      (0.25, 1.0, N_PER_UNI * FEC_BOOST),
}


def posterior(weight_index: int) -> dict[str, float]:
    raw = {h: v[0] * v[weight_index] for h, v in HYP.items()}
    z = sum(raw.values())
    return {h: r / z for h, r in raw.items()}


def show(title: str, post: dict[str, float]) -> None:
    print(f"\n{title}")
    for h, p in post.items():
        print(f"  {h:42s} {p:10.3e}   (log10 {log10(p) if p > 0 else float('-inf'):7.2f})")


if __name__ == "__main__":
    show("Existence-only update (SSA narrow ref. class / FNC): weight = P(n_E > 0)", posterior(1))
    show("SIA: weight = E[n_E]", posterior(2))
    print("\nReadings:")
    print("  - Existence-only: S0 crushed by ~P_FT; M, Gp, Gf tie. Existence cannot separate selection from teleology.")
    print("  - SIA: whichever hypothesis predicts most observers wins; here M (N_MULTI*P_FT*N) vs Gf (N*FEC_BOOST).")
    print("    Result flips with arbitrary size parameters -> SIA verdict on T5 is hostage to N_MULTI vs FEC_BOOST.")
