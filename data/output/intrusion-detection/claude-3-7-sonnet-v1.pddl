(define (domain intrusion-detection)
  (:predicates
    (dummy)
    (compromised ?h - host)
    (modified ?h - host)
    (root-access ?h - host)
    (data-stolen ?h - host)
    (cleaned ?h - host)
  )

  (:action RECON
    :parameters (?h - host)
    :precondition (dummy)
    :effect (dummy)
  )

  (:action BREAK-INTO
    :parameters (?h - host)
    :precondition (dummy)
    :effect (compromised ?h)
  )

  (:action MODIFY-FILES
    :parameters (?h - host)
    :precondition (compromised ?h)
    :effect (modified ?h)
  )

  (:action CLEAN
    :parameters (?h - host)
    :precondition (compromised ?h)
    :effect (cleaned ?h)
  )

  (:action GAIN-ROOT
    :parameters (?h - host)
    :precondition (and (compromised ?h) (cleaned ?h))
    :effect (root-access ?h)
  )

  (:action DOWNLOAD-FILES
    :parameters (?h - host)
    :precondition (root-access ?h)
    :effect (data-stolen ?h)
  )
)