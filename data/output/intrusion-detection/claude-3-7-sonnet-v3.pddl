(define (domain intrusion-detection)
  (:requirements :strips :typing)
  
  (:types
    host - oobbjj
  )
  
  (:predicates
    (dummy)
    (reconned ?h - host)
    (compromised ?h - host)
    (files-modified ?h - host)
    (cleaned ?h - host)
    (root-access ?h - host)
    (files-downloaded ?h - host)
  )
  
  (:action recon
    :parameters (?h - host)
    :precondition (and (dummy))
    :effect (and (reconned ?h))
  )
  
  (:action break-into
    :parameters (?h - host)
    :precondition (and (reconned ?h))
    :effect (and (compromised ?h))
  )
  
  (:action modify-files
    :parameters (?h - host)
    :precondition (and (compromised ?h))
    :effect (and (files-modified ?h))
  )
  
  (:action clean
    :parameters (?h - host)
    :precondition (and (compromised ?h))
    :effect (and (cleaned ?h))
  )
  
  (:action gain-root
    :parameters (?h - host)
    :precondition (and (compromised ?h) (cleaned ?h))
    :effect (and (root-access ?h))
  )
  
  (:action download-files
    :parameters (?h - host)
    :precondition (and (root-access ?h))
    :effect (and (files-downloaded ?h))
  )
)