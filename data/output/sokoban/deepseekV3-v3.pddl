(define (domain sokoban)
  (:requirements :strips :typing)
  (:types
    DIR
    BOX
    LOC
  )
  (:constants
    up down left right - DIR
  )
  (:predicates
    (adjacent ?l1 ?l2 - LOC ?d - DIR)
    (at-robot ?l - LOC)
    (at ?b - BOX ?l - LOC)
    (clear ?l - LOC)
  )
  (:action move
    :parameters (?from ?to - LOC ?d - DIR)
    :precondition (and
      (adjacent ?from ?to ?d)
      (at-robot ?from)
      (clear ?to)
    )
    :effect (and
      (not (at-robot ?from))
      (at-robot ?to)
    )
  )
  (:action push
    :parameters (?robot ?box ?from ?to - LOC ?d - DIR ?b - BOX)
    :precondition (and
      (adjacent ?from ?to ?d)
      (at-robot ?robot)
      (adjacent ?robot ?from ?d)
      (at ?b ?from)
      (clear ?to)
    )
    :effect (and
      (not (at-robot ?robot))
      (at-robot ?from)
      (not (at ?b ?from))
      (at ?b ?to)
      (clear ?from)
      (not (clear ?to))
    )
  )
)