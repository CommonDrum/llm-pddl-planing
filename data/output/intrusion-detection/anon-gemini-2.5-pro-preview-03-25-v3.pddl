```pddl
(define (domain constellation_domain)
  (:requirements :strips :conditional-effects)

  (:types
    constellation
  )

  (:predicates
    (predicate11) ; Initial global predicate
    (p1 ?c - constellation) ; State after action1
    (p2 ?c - constellation) ; State after action3
    (p3a ?c - constellation) ; State after action4 (Path A)
    (p4a ?c - constellation) ; State after action5 (Path A end)
    (p3b ?c - constellation) ; State after action5 (Path B)
    (p4b ?c - constellation) ; State after action7 (Path B)
    (p5b ?c - constellation) ; State after action8 (Path B end)
  )

  (:action action1
    :parameters (?c - constellation)
    :precondition (and (predicate11)
                       (not (p1 ?c))
                       (not (p2 ?c))
                       (not (p3a ?c))
                       (not (p4a ?c))
                       (not (p3b ?c))
                       (not (p4b ?c))
                       (not (p5b ?c))
                  )
    :effect (add (p1 ?c))
  )

  (:action action3
    :parameters (?c - constellation)
    :precondition (p1 ?c)
    :effect (and (add (p2 ?c))
                 (del (p1 ?c))
            )
  )

  (:action action4
    :parameters (?c - constellation)
    :precondition (p2 ?c)
    :effect (and (add (p3a ?c))
                 (del (p2 ?c))
            )
  )

  (:action action5
    :parameters (?c - constellation)
    :precondition (or (p3a ?c) (p2 ?c))
    :effect (and
              (when (p3a ?c)
                (and (add (p4a ?c)) (del (p3a ?c)))
              )
              (when (p2 ?c)
                (and (add (p3b ?c)) (del (p2 ?c)))
              )
            )
  )

  (:action action7
    :parameters (?c - constellation)
    :precondition (p3b ?c)
    :effect (and (add (p4b ?c))
                 (del (p3b ?c))
            )
  )

  (:action action8
    :parameters (?c - constellation)
    :precondition (p4b ?c)
    :effect (and (add (p5b ?c))
                 (del (p4b ?c))
            )
  )
)
```