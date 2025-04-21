```pddl
(define (domain sokoban)
  (:requirements :strips :typing)
  (:types
    loc - object ;; Represents a location on the grid
    box - object ;; Represents a box that can be pushed
    dir - object ;; Represents a direction (up, down, left, right)
  )

  (:predicates
    ;; Static predicates defining the grid structure
    (adjacent ?loc1 - loc ?loc2 - loc ?dir - dir) ;; ?loc2 is adjacent to ?loc1 in direction ?dir

    ;; Dynamic predicates defining the state
    (at-robot ?l - loc) ;; The robot is at location ?l
    (at ?b - box ?l - loc) ;; Box ?b is at location ?l
    (clear ?l - loc) ;; Location ?l is clear (no robot, no box)

    ;; (Optional) Predicate for goal locations, if needed for goal specification
    ;; (is-goal ?l - loc)
  )

  ;; Action to move the robot to an adjacent clear square
  (:action move
    :parameters (?from - loc ?to - loc ?dir - dir)
    :precondition (and
      (at-robot ?from) ;; Robot must be at the starting location
      (adjacent ?from ?to ?dir) ;; The destination must be adjacent in the specified direction
      (clear ?to) ;; The destination location must be clear
    )
    :effect (and
      (not (at-robot ?from)) ;; Robot is no longer at the starting location
      (at-robot ?to) ;; Robot is now at the destination location
      (clear ?from) ;; The starting location is now clear
      (not (clear ?to)) ;; The destination location is no longer clear
    )
  )

  ;; Action to push a box to an adjacent clear square
  (:action push
    :parameters (?b - box ?from - loc ?boxloc - loc ?to - loc ?dir - dir)
    :precondition (and
      (at-robot ?from) ;; Robot must be at the location from which the push starts
      (at ?b ?boxloc) ;; The box must be at the location adjacent to the robot
      (adjacent ?from ?boxloc ?dir) ;; The box location must be adjacent to the robot in the push direction
      (adjacent ?boxloc ?to ?dir) ;; The destination for the box must be adjacent to the box's current location in the push direction
      (clear ?to) ;; The destination location for the box must be clear
    )
    :effect (and
      (not (at-robot ?from)) ;; Robot is no longer at its starting location
      (at-robot ?boxloc) ;; Robot moves to the location where the box was
      (not (at ?b ?boxloc)) ;; Box is no longer at its original location
      (at ?b ?to) ;; Box is now at the destination location
      (clear ?from) ;; The robot's starting location is now clear
      ;; (clear ?boxloc) is false before (box was there) and false after (robot is there) - no change needed
      (not (clear ?to)) ;; The box's destination location is no longer clear
    )
  )
)
```