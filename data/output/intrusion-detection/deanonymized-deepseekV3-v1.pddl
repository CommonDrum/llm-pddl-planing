```pddl
(define (domain intrusion-detection)
  (:requirements :strips :typing)
  (:types host)
  (:predicates
    (files-downloaded ?x - host)
    (information-gathered)
    (access-obtained ?x - host)
    (data-stolen-from ?x - host)
  )
  (:action break-into
    :parameters (?x - host)
    :precondition (files-downloaded ?x)
    :effect (and)
  )
  (:action clean
    :parameters (?x - host)
    :precondition (files-downloaded ?x)
    :effect (and)
  )
  (:action MODIFY-access-obtained
    :parameters (?x - host)
    :precondition (files-downloaded ?x)
    :effect (access-obtained ?x)
  )
  (:action DOWNLOAD-access-obtained
    :parameters (?x - host)
    :precondition (files-downloaded ?x)
    :effect (access-obtained ?x)
  )
  (:action GAIN-data-stolen-from
    :parameters (?x - host)
    :precondition (files-downloaded ?x)
    :effect (data-stolen-from ?x)
  )
)
```