```pddl
(define (domain sokoban-generated)
  (:requirements :strips :typing)

  (:types
    location ; Represents grid cells like f0-0f, f1-2f, etc.
    direction ; Represents up, down, left, right
    box ; Represents the boxes box0, box1
  )

  (:predicates
    ; Static predicate defining grid connectivity
    (adjacent ?loc1 - location ?loc2 - location ?dir - direction) ; ?loc2 is adjacent to ?loc1 in direction ?dir

    ; Dynamic predicates representing the state
    (agent-at ?l - location)         ; The agent (player/robot) is at location ?l
    (box-at ?b - box ?l - location)  ; Box ?b is at location ?l
    (clear ?l - location)            ; Location ?l is clear (contains neither the agent nor any box)
  )

  ; Action for the agent to move to an adjacent clear cell
  (:action move
    :parameters (?from - location ?to - location ?dir - direction)
    :precondition (and
      (agent-at ?from)            ; Agent must be at the starting location
      (adjacent ?from ?to ?dir)   ; The target location must be adjacent in the specified direction
      (clear ?to)                 ; The target location must be clear
    )
    :effect (and
      (not (agent-at ?from))      ; Agent is no longer at the starting location
      (agent-at ?to)              ; Agent is now at the target location
      (clear ?from)               ; The starting location becomes clear
      (not (clear ?to))           ; The target location is no longer clear (occupied by agent)
    )
  )

  ; Action for the agent to push a box to an adjacent clear cell
  (:action push
    :parameters (?agent-loc - location ?box-loc - location ?next-loc - location ?dir - direction ?box - box)
    :precondition (and
      (agent-at ?agent-loc)       ; Agent must be at its location
      (box-at ?box ?box-loc)      ; The specified box must be at the adjacent location
      (adjacent ?agent-loc ?box-loc ?dir) ; The box location must be adjacent to the agent in the push direction
      (adjacent ?box-loc ?next-loc ?dir)  ; The target location for the box must be adjacent to the box's current location in the same direction
      (clear ?next-loc)           ; The target location for the box must be clear
    )
    :effect (and
      (not (agent-at ?agent-loc)) ; Agent is no longer at its starting location
      (agent-at ?box-loc)         ; Agent moves into the box's original location
      (not (box-at ?box ?box-loc)); Box is no longer at its original location
      (box-at ?box ?next-loc)     ; Box is now at the target location
      (clear ?agent-loc)          ; The agent's original location becomes clear
      ; Note: ?box-loc is now occupied by the agent, so it is not clear. This is implicitly handled by (agent-at ?box-loc).
      (not (clear ?next-loc))     ; The box's target location is no longer clear (occupied by the box)
    )
  )
)
```