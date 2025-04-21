```pddl
(define (domain constellation_domain)
  (:requirements :strips :conditional-effects)

  (:types
    constellation
  )

  (:predicates
    (dummy) ; Initial global predicate
    (p1 ?c - constellation) ; State after recon
    (p2 ?c - constellation) ; State after break-into
    (p3a ?c - constellation) ; State after modify-files (Path A)
    (p4a ?c - constellation) ; State after clean (Path A end)
    (p3b ?c - constellation) ; State after clean (Path B)
    (p4b ?c - constellation) ; State after gain-root (Path B)
    (p5b ?c - constellation) ; State after download-files (Path B end)
  )

  (:action recon
    :parameters (?c - constellation)
    :precondition (and (dummy)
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

  (:action break-into
    :parameters (?c - constellation)
    :precondition (p1 ?c)
    :effect (and (add (p2 ?c))
                 (del (p1 ?c))
            )
  )

  (:action modify-files
    :parameters (?c - constellation)
    :precondition (p2 ?c)
    :effect (and (add (p3a ?c))
                 (del (p2 ?c))
            )
  )

  (:action clean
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

  (:action gain-root
    :parameters (?c - constellation)
    :precondition (p3b ?c)
    :effect (and (add (p4b ?c))
                 (del (p3b ?c))
            )
  )

  (:action download-files
    :parameters (?c - constellation)
    :precondition (p4b ?c)
    :effect (and (add (p5b ?c))
                 (del (p4b ?c))
            )
  )
)
```