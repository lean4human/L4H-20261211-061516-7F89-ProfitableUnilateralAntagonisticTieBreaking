# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can switching alone to antagonistic tie-breaking increase a player's payoff?

## Original statement

    In a two-player self-interest cumulative subtraction game, both players initially commit to friendly tie-breaking. Does there exist a nonempty subtraction set \(S\subseteq\mathbb{Z}_{>0}\) and an initial heap size \(h\in\mathbb{Z}_{\ge 0}\) for which one player can strictly increase their own pure subgame-perfect equilibrium payoff by switching to deterministic antagonistic tie-breaking while the other player stays friendly?
    
    Write \(o_i^X(S,h)\) for player \(i\)'s payoff under profile \(X\), with \(i=1\) the starting player and \(i=2\) the second player. The question asks whether some \(S,h\) satisfy at least one of the following inequalities.
    
    $$
    \begin{aligned}
    o_1^{\mathrm{AvF}}(S,h) &> o_1^{\mathrm{FvF}}(S,h),\\
    o_2^{\mathrm{FvA}}(S,h) &> o_2^{\mathrm{FvF}}(S,h).
    \end{aligned}
    $$

## Source or original work

    Anjali Bhagat, Tanmay Kulkarni, Urban Larsson, and Divya Murali, Tie-breaking in self interest cumulative subtraction games, arXiv preprint, January 2026. Section One, subsection One, Question One on page four. The motivating paragraph is on page three. Definition Two is in Section Two on pages four and five.

## Definitions and assumptions

    The players alternate. At heap size \(k\), the mover removes some \(s\in S\) with \(s\le k\), adds \(s\) to their own cumulative payoff, and passes play to the opponent. When there is no legal removal, the two remaining payoffs are \((0,0)\).
    
    A profile lists the two conventions in turn order. The profiles are \(\mathrm{FvF}\), \(\mathrm{FvA}\), \(\mathrm{AvF}\), and \(\mathrm{AvA}\), where \(\mathrm{F}\) is friendly and \(\mathrm{A}\) is antagonistic. Each player uses the same announced convention throughout the game tree. At any subgame, if the outcome at heap \(k-s\) with the conventions swapped is \((a,b)\) in the new mover's order, then removal \(s\) yields \((s+b,a)\) in the current mover's order. Backward induction maximizes the first coordinate among legal removals. Within those maximizing removals the friendly convention maximizes the second coordinate and the antagonistic convention minimizes it.
