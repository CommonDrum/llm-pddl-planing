(define (domain intrusion-detection)
  (:requirements :typing :equality)
  
  (:types
    host - object
  )

  (:predicates
    (compromised ?h - host)
    (scanned ?h - host)
    (exploited ?h - host)
    (privilege-escalated ?h - host)
    (data-exfiltrated ?h - host)
    (lateral-movement ?h - host)
    (persistence-achieved ?h - host)
    (command-control ?h - host)
  )

  (:action action1
    :parameters (?h - host)
    :precondition (and)
    :effect (and 
      (scanned ?h)
    )
  )

  (:action action3
    :parameters (?h - host)
    :precondition (and
      (scanned ?h)
    )
    :effect (and 
      (exploited ?h)
    )
  )

  (:action action4
    :parameters (?h - host)
    :precondition (and
      (exploited ?h)
    )
    :effect (and
      (privilege-escalated ?h)
    )
  )

  (:action action5
    :parameters (?h - host)
    :precondition (and
      (exploited ?h)
    )
    :effect (and
      (data-exfiltrated ?h)
    )
  )

  (:action action7
    :parameters (?h - host)
    :precondition (and
      (data-exfiltrated ?h)
    )
    :effect (and
      (lateral-movement ?h)
    )
  )

  (:action action8
    :parameters (?h - host)
    :precondition (and
      (lateral-movement ?h)
    )
    :effect (and
      (persistence-achieved ?h)
    )
  )
)