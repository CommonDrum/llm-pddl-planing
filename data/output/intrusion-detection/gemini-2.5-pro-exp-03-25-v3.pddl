```pddl
(define (domain intrusion-detection)
  (:requirements :strips)
  (:types
    host - object
  )

  (:predicates
    (reconned ?h - host)          ; Host has been reconnoitered
    (compromised ?h - host)       ; User-level access gained on host
    (root-access ?h - host)       ; Root-level access gained on host
    (files-modified ?h - host)    ; Files have been modified on host
    (files-downloaded ?h - host)  ; Files have been downloaded from host
    (traces-present ?h - host)    ; Malicious activity traces are present on host
  )

  (:action RECON
    :parameters (?h - host)
    :precondition (and ) ; No specific precondition observed, can always recon
    :effect (and
      (reconned ?h)
    )
  )

  (:action BREAK-INTO
    :parameters (?h - host)
    :precondition (and
      (reconned ?h)
      (not (compromised ?h)) ; Can only break-in if not already compromised
    )
    :effect (and
      (compromised ?h)
      (traces-present ?h)
    )
  )

  (:action MODIFY-FILES
    :parameters (?h - host)
    :precondition (and
      (compromised ?h) ; Need at least user access to modify files
    )
    :effect (and
      (files-modified ?h)
      (traces-present ?h) ; Modifying files leaves traces
    )
  )

  (:action CLEAN
    :parameters (?h - host)
    :precondition (and
      (traces-present ?h) ; Can only clean if traces are present
    )
    :effect (and
      (not (traces-present ?h))
    )
  )

  (:action GAIN-ROOT
    :parameters (?h - host)
    :precondition (and
      (compromised ?h) ; Need user access to escalate privileges
      (not (root-access ?h)) ; Can only gain root if not already root
    )
    :effect (and
      (root-access ?h)
      ; Gaining root itself might not leave immediate traces in this model,
      ; subsequent actions like download will.
    )
  )

  (:action DOWNLOAD-FILES
    :parameters (?h - host)
    :precondition (and
      (root-access ?h) ; Need root access to download sensitive files
    )
    :effect (and
      (files-downloaded ?h)
      (traces-present ?h) ; Downloading files leaves traces
    )
  )
)
```