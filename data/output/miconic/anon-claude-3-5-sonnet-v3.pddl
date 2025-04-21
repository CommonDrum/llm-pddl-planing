(define (domain miconic)
  (:requirements :strips :typing)
  (:types passenger floor)
  
  (:predicates
    (predicate1 ?p - passenger ?f - floor)
    (predicate2 ?f - floor)
    (predicate3 ?p - passenger)
    (predicate4 ?p - passenger ?f - floor)
    (predicate5 ?f1 - floor ?f2 - floor)
    (predicate8 ?f - floor)
  )

  (:action action1
    :parameters (?f - floor ?p - passenger)
    :precondition (and
      (predicate2 ?f)
      (predicate3 ?p)
      (predicate1 ?p ?f)
    )
    :effect (and)
  )

  (:action action2
    :parameters (?f - floor ?p - passenger)
    :precondition (and
      (predicate2 ?f)
      (predicate3 ?p)
      (predicate4 ?p ?f)
    )
    :effect (and)
  )

  (:action action3
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and
      (predicate2 ?f1)
      (predicate2 ?f2)
      (predicate5 ?f1 ?f2)
    )
    :effect (and)
  )

  (:action action4
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and
      (predicate2 ?f1)
      (predicate2 ?f2)
    )
    :effect (and)
  )
)