(define (domain sokoban)
  (:requirements :strips :typing)
  (:types
    type1 ; cells
    type2 ; directions
    type3 ; boxes
  )
  (:predicates
    (predicate1 ?f - type1) ; goal positions
    (predicate2 ?b - type3 ?f - type1) ; box at position
    (predicate3 ?from - type1 ?to - type1 ?d - type2) ; movement between cells
    (predicate4 ?f - type1) ; empty cell
  )
  (:action action1
    :parameters (?from - type1 ?to - type1)
    :precondition (and
                   (predicate3 ?from ?to ?d)
                   (predicate4 ?to)
                 )
    :effect (and
              (not (predicate4 ?from))
              (predicate4 ?to)
            )
  )
  (:action action2
    :parameters (?from - type1 ?boxpos - type1 ?to - type1 ?d - type2 ?box - type3)
    :precondition (and
                   (predicate3 ?from ?boxpos ?d)
                   (predicate3 ?boxpos ?to ?d)
                   (predicate2 ?box ?boxpos)
                   (predicate4 ?to)
                   (predicate4 ?from)
                 )
    :effect (and
              (not (predicate2 ?box ?boxpos))
              (predicate2 ?box ?to)
              (not (predicate4 ?to))
            )
  )
)
