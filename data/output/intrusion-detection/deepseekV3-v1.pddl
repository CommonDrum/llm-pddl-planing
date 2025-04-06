```pddl
(define (domain intrusion-detection)
  (:requirements :strips :typing)
  (:types host)
  (:predicates 
    (dummy)
    (recon ?h - host)
    (break-into ?h - host)
    (modify-files ?h - host)
    (clean ?h - host)
    (gain-root ?h - host)
    (download-files ?h - host)
  )
  (:action RECON
    :parameters (?h - host)
    :effect (recon ?h)
  )
  (:action BREAK-INTO
    :parameters (?h - host)
    :precondition (recon ?h)
    :effect (break-into ?h)
  )
  (:action MODIFY-FILES
    :parameters (?h - host)
    :precondition (break-into ?h)
    :effect (modify-files ?h)
  )
  (:action CLEAN
    :parameters (?h - host)
    :precondition (or (break-into ?h) (modify-files ?h) (gain-root ?h) (download-files ?h))
    :effect (clean ?h)
  )
  (:action GAIN-ROOT
    :parameters (?h - host)
    :precondition (break-into ?h)
    :effect (gain-root ?h)
  )
  (:action DOWNLOAD-FILES
    :parameters (?h - host)
    :precondition (gain-root ?h)
    :effect (download-files ?h)
  )
)
```