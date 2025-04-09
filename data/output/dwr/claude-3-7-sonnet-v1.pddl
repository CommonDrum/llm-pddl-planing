(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    robot location crane pile container)
  
  (:predicates
    (adjacent ?l1 ?l2 - location)
    (at ?r - robot ?l - location)
    (belong ?k - crane ?l - location)
    (attached ?p - pile ?l - location)
    (occupied ?l - location)
    (unloaded ?r - robot)
    (loaded ?r - robot ?c - container)
    (in ?c - container ?p - pile)
    (on ?c1 - container ?c2 - container)
    (top ?c - container ?p - pile)
    (holding ?k - crane ?c - container)
    (empty ?k - crane))
  
  (:action move
    :parameters (?r - robot ?l1 ?l2 - location)
    :precondition (and
                    (at ?r ?l1)
                    (adjacent ?l1 ?l2)
                    (not (occupied ?l2)))
    :effect (and
              (at ?r ?l2)
              (not (at ?r ?l1))
              (occupied ?l2)
              (not (occupied ?l1))))
  
  (:action load
    :parameters (?c - container ?k - crane ?r - robot ?l - location)
    :precondition (and
                    (at ?r ?l)
                    (belong ?k ?l)
                    (holding ?k ?c)
                    (unloaded ?r))
    :effect (and
              (loaded ?r ?c)
              (not (unloaded ?r))
              (empty ?k)
              (not (holding ?k ?c))))
  
  (:action unload
    :parameters (?c - container ?k - crane ?r - robot ?l - location)
    :precondition (and
                    (at ?r ?l)
                    (belong ?k ?l)
                    (loaded ?r ?c)
                    (empty ?k))
    :effect (and
              (unloaded ?r)
              (not (loaded ?r ?c))
              (holding ?k ?c)
              (not (empty ?k))))
  
  (:action take
    :parameters (?k - crane ?c - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
                    (belong ?k ?l)
                    (attached ?p ?l)
                    (empty ?k)
                    (in ?c ?p)
                    (top ?c ?p)
                    (on ?c ?c2))
    :effect (and
              (holding ?k ?c)
              (not (empty ?k))
              (not (top ?c ?p))
              (top ?c2 ?p)
              (not (on ?c ?c2))
              (not (in ?c ?p))))
  
  (:action put
    :parameters (?k - crane ?c - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
                    (belong ?k ?l)
                    (attached ?p ?l)
                    (holding ?k ?c)
                    (top ?c2 ?p))
    :effect (and
              (empty ?k)
              (not (holding ?k ?c))
              (top ?c ?p)
              (not (top ?c2 ?p))
              (on ?c ?c2)
              (in ?c ?p))))