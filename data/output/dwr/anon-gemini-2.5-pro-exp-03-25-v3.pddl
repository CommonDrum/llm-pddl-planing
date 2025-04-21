```pddl
(define (domain dwr)
  (:requirements :typing :equality :conditional-effects)

  (:types
    crane robot block location stack - object
    type1 - location
    type2 - stack
    type3 - crane
    type4 - robot
    type5 - block
  )

  (:constants
    object16 - block ;; Represents the table or base for stacks
  )

  (:predicates
    (crane-at ?c - crane ?l - location)
    (robot-at ?r - robot ?l - location)
    (stack-at ?s - stack ?l - location)
    (adjacent ?l1 - location ?l2 - location)

    (crane-empty ?c - crane)
    (holding-crane ?c - crane ?b - block)

    (robot-empty ?r - robot)
    (holding-robot ?r - robot ?b - block)

    (on ?b1 - block ?b2 - block) ;; b1 is on b2. b2 can be object16 (table)
    (clear ?b - block) ;; True if block b has nothing on it (and b is not object16)
    (stack-clear ?s - stack) ;; True if stack s is empty (i.e., top is object16)

    (belongs-to-stack ?b - block ?s - stack) ;; Associates a block with a stack
  )

  ;; Crane moves between adjacent locations if empty
  (:action action1 ;; move-crane
    :parameters (?c - crane ?from - location ?to - location)
    :precondition (and
      (crane-at ?c ?from)
      (adjacent ?from ?to)
      (crane-empty ?c)
    )
    :effect (and
      (not (crane-at ?c ?from))
      (crane-at ?c ?to)
    )
  )

  ;; Robot gives a block it is holding to the crane at the same location
  (:action action2 ;; robot-give-to-crane
    :parameters (?r - robot ?b - block ?c - crane ?l - location)
    :precondition (and
      (robot-at ?r ?l)
      (crane-at ?c ?l)
      (holding-robot ?r ?b)
      (crane-empty ?c)
    )
    :effect (and
      (not (holding-robot ?r ?b))
      (robot-empty ?r)
      (holding-crane ?c ?b)
      (not (crane-empty ?c))
    )
  )

  ;; Robot takes a block from the crane at the same location
  (:action action3 ;; robot-take-from-crane
    :parameters (?r - robot ?b - block ?c - crane ?l - location)
    :precondition (and
      (robot-at ?r ?l)
      (crane-at ?c ?l)
      (holding-crane ?c ?b)
      (robot-empty ?r)
    )
    :effect (and
      (not (holding-crane ?c ?b))
      (crane-empty ?c)
      (holding-robot ?r ?b)
      (not (robot-empty ?r))
    )
  )

  ;; Robot unstacks block b1 from block b2 on stack s at location l
  ;; b2 can be the table (object16) or another block
  (:action action4 ;; robot-unstack
    :parameters (?r - robot ?b1 - block ?s - stack ?b2 - block ?l - location)
    :precondition (and
      (robot-at ?r ?l)
      (stack-at ?s ?l)
      (on ?b1 ?b2)
      (clear ?b1)
      (belongs-to-stack ?b1 ?s)
      (robot-empty ?r)
    )
    :effect (and
      (holding-robot ?r ?b1)
      (not (robot-empty ?r))
      (not (on ?b1 ?b2))
      (not (clear ?b1))
      (not (belongs-to-stack ?b1 ?s))
      ;; If unstacking from a normal block, that block becomes clear
      (when (not (= ?b2 object16))
        (clear ?b2)
      )
      ;; If unstacking from the table, the stack becomes clear
      (when (= ?b2 object16)
        (stack-clear ?s)
      )
    )
  )

  ;; Robot stacks block b1 (that it is holding) onto block b2 on stack s at location l
  ;; b2 can be the table (object16) or another block
  (:action action5 ;; robot-stack
    :parameters (?r - robot ?b1 - block ?s - stack ?b2 - block ?l - location)
    :precondition (and
      (robot-at ?r ?l)
      (stack-at ?s ?l)
      (holding-robot ?r ?b1)
      ;; EITHER stacking on a clear block b2 belonging to stack s
      ;; OR stacking on the table (object16) for an empty stack s
      (or
          (and (not (= ?b2 object16)) (clear ?b2) (belongs-to-stack ?b2 ?s))
          (and (= ?b2 object16) (stack-clear ?s))
      )
    )
    :effect (and
      (not (holding-robot ?r ?b1))
      (robot-empty ?r)
      (on ?b1 ?b2)
      (clear ?b1)
      (belongs-to-stack ?b1 ?s)
      ;; If stacking on a normal block, that block is no longer clear
      (when (not (= ?b2 object16))
        (not (clear ?b2))
      )
      ;; If stacking on the table, the stack is no longer clear
      (when (= ?b2 object16)
        (not (stack-clear ?s))
      )
    )
  )
)
```