(:domain blocks-domain
  (:objects 
    M - block
    O - block
    T - block
    E - block
    H - block
    R - block
    W - block
    A - block
  )
  (:predicates 
    (clear ?x)
    (on ?s ?b)
    (ontable ?b ?t)
    (stack ?p ?b)
    (unstack ?p ?b)
    (pickup ?p ?b)
  )
  (:init 
    (clear M)
    (ontable O T)
    (ontable E A)
    (clear T)
    (clear H)
    (clear R)
    (on M O)
    (on T W)
    (on H A)
    (on R A)
  )
  (:goal 
    (and
      (?p M O)
      (?b O M)
      (?b O T)
      (?b E A)
      (?b T W)
      (?b H A)
      (?b R A)
    )
  )
)