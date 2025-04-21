(define (domain intrusion-detection)
  (:requirements :strips :typing)
  
  (:types
    host
  )

  (:predicates
    (dummy)
    (reconned ?h - host)
    (compromised ?h - host)
    (files-modified ?h - host)
    (cleaned ?h - host)
    (has-root ?h - host)
    (files-downloaded ?h - host)
  )

  (:action recon
    :parameters (?h - host)
    :precondition (dummy)
    :effect (reconned ?h)
  )

  (:action break-into
    :parameters (?h - host)
    :precondition (reconned ?h)
    :effect (compromised ?h)
  )

  (:action modify-files
    :parameters (?h - host)
    :precondition (compromised ?h)
    :effect (files-modified ?h)
  )

  (:action clean
    :parameters (?h - host)
    :precondition (compromised ?h)
    :effect (cleaned ?h)
  )

  (:action gain-root
    :parameters (?h - host)
    :precondition (and
      (compromised ?h)
      (cleaned ?h)
    )
    :effect (has-root ?h)
  )

  (:action download-files
    :parameters (?h - host)
    :precondition (and
      (has-root ?h)
    )
    :effect (files-downloaded ?h)
  )
)