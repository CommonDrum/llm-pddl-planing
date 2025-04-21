(define (domain sokoban)
  (:requirements :strips :typing)
  (:types
    LOC ; cells
    DIR ; directions
    BOX ; boxes
  )
  (:predicates
    (at-robot ?f - LOC) ; goal positions
    (at ?b - BOX ?f - LOC) ; box at position
    (adjacent ?from - LOC ?to - LOC ?d - DIR) ; movement between cells
    (clear ?f - LOC) ; empty cell
  )
  (:action move
    :parameters (?from - LOC ?to - LOC)
    :precondition (and
                   (adjacent ?from ?to ?d)
                   (clear ?to)
                 )
    :effect (and
              (not (clear ?from))
              (clear ?to)
            )
  )
  (:action push
    :parameters (?from - LOC ?boxpos - LOC ?to - LOC ?d - DIR ?box - BOX)
    :precondition (and
                   (adjacent ?from ?boxpos ?d)
                   (adjacent ?boxpos ?to ?d)
                   (at ?box ?boxpos)
                   (clear ?to)
                   (clear ?from)
                 )
    :effect (and
              (not (at ?box ?boxpos))
              (at ?box ?to)
              (not (clear ?to))
            )
  )
)
