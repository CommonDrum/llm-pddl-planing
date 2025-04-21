(define (domain constellation_domain)
  (:requirements :strips :typing :negative-preconditions)
  
  (:types
    constellation - object
  )

  (:predicates
    (ready ?c - constellation)
    (action1_done ?c - constellation)
    (action3_done ?c - constellation)
    (action4_done ?c - constellation)
    (action5_done ?c - constellation)
    (action7_done ?c - constellation)
    (action8_done ?c - constellation)
  )

  (:action recon
    :parameters (?c - constellation)
    :precondition (and 
      (ready ?c)
      (not (action1_done ?c))
    )
    :effect (and
      (action1_done ?c)
    )
  )

  (:action break-into
    :parameters (?c - constellation)
    :precondition (and 
      (action1_done ?c)
      (not (action3_done ?c))
    )
    :effect (and
      (action3_done ?c)
    )
  )

  (:action modify-files
    :parameters (?c - constellation)
    :precondition (and 
      (action3_done ?c)
      (not (action4_done ?c))
    )
    :effect (and
      (action4_done ?c)
    )
  )

  (:action clean
    :parameters (?c - constellation)
    :precondition (and 
      (or (action3_done ?c) (action4_done ?c))
      (not (action5_done ?c))
    )
    :effect (and
      (action5_done ?c)
    )
  )

  (:action gain-root
    :parameters (?c - constellation)
    :precondition (and 
      (action5_done ?c)
      (not (action7_done ?c))
    )
    :effect (and
      (action7_done ?c)
    )
  )

  (:action download-files
    :parameters (?c - constellation)
    :precondition (and 
      (action7_done ?c)
      (not (action8_done ?c))
    )
    :effect (and
      (action8_done ?c)
    )
  )
)