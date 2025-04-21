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

  (:action recon
    :parameters (?h - host)
    :precondition (and)
    :effect (and 
      (scanned ?h)
    )
  )

  (:action break-into
    :parameters (?h - host)
    :precondition (and
      (scanned ?h)
    )
    :effect (and 
      (exploited ?h)
    )
  )

  (:action modify-files
    :parameters (?h - host)
    :precondition (and
      (exploited ?h)
    )
    :effect (and
      (privilege-escalated ?h)
    )
  )

  (:action clean
    :parameters (?h - host)
    :precondition (and
      (exploited ?h)
    )
    :effect (and
      (data-exfiltrated ?h)
    )
  )

  (:action gain-root
    :parameters (?h - host)
    :precondition (and
      (data-exfiltrated ?h)
    )
    :effect (and
      (lateral-movement ?h)
    )
  )

  (:action download-files
    :parameters (?h - host)
    :precondition (and
      (lateral-movement ?h)
    )
    :effect (and
      (persistence-achieved ?h)
    )
  )
)