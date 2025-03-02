(:domain blocks
(:objects 
  D R A W O E P C - block
)
(:predicates 
  (put-down ?x ?y)  :parameter (?y)
  (pick-up ?x ?z)  :parameter (?y)
  (stack ?a ?b)    :parameter (?b)
  (unstack ?a ?c) :parameter (?b)
  (on ?x ?y)
)
(:init
  (on D A)
  (on P C)
  (clear E)
)
(:action unstack-1
  :parameters (?block ?box)
  :preconditions (and (on ?block ?box) (not (empty? ?box)))
  :effects (and (on ?box ?block) (not (on ?block ?box))))
)
(:action stack-1
  :parameters (?top ?bottom)
  :preconditions (and (stack ?top ?bottom) (not (empty? ?top)) (not (empty? ?bottom)))
  :effects (and (stack ?bottom ?top) (clear ?top) (on ?top ?bottom)))
)
(:action pick-up-1
  :parameters (?box ?block)
  :preconditions (and (pick-up ?box ?block) (not (on ?block ?box)) (empty? ?block))
  :effects (and (on ?block ?box) (clear ?block) (empty? ?box)))
)
(:action put-down-1
  :parameters (?top ?bottom)
  :preconditions (and (pick-up ?top ?bottom) (not (on ?bottom ?top)) (empty? ?bottom))
  :effects (and (stack ?top ?bottom) (clear ?bottom) (empty? ?bottom)))
)

(:action unstack-d
  :parameters (?block ?box)
  :preconditions (and (on D A) (on ?block ?box) (not (empty? ?box)))
  :effects (and (on ?box ?block) (clear D) (empty? A))
)
(:action put-down-d
  :parameters (?board ?block)
  :preconditions (and (on D A) (pick-up D ?board) (clear A) (not (on ?board D)) (empty? D))
  :effects (and (stack ?board A) (clear D) (empty? D)))
(:action unstack-a
  :parameters (?block ?box)
  :preconditions (and (on A C) (on ?block ?box) (not (empty? ?box)))
  :effects (and (on ?box ?block) (clear A) (empty? C))
)
(:action put-down-a
  :parameters (?board ?block)
  :preconditions (and (on A C) (pick-up A ?board) (clear C) (not (on ?board A)) (empty? A))
  :effects (and (stack ?board C) (clear A) (empty? A)))
(:action pick-up-c
  :parameters (?box ?block)
  :preconditions (and (on C O) (pick-up C ?block) (not (on ?block C)) (empty? C))
  :effects (and (on C ?block) (clear C) (empty? C)))
(:action put-down-c
  :parameters (?board ?block)
  :preconditions (and (on C O) (pick-up C ?board) (not (on ?board C)) (empty? C))
  :effects (and (stack ?board O) (clear C) (empty? C)))
(:action stack-o-w
  :parameters (?bottom ?top)
  :preconditions (and (on O W) (pick-up O ?bottom) (not (empty? ?bottom)) (not (empty? W)))
  :effects (and (stack ?top W) (clear O) (empty? W)))
(:action unstack-o-w
  :parameters (?board ?block)
  :preconditions (and (on O W) (pick-up O ?board) (not (empty? ?board)) (empty? W))
  :effects (and (on ?board O) (clear W) (empty? W)))
(:action pick-up-w
  :parameters (?box ?block)
  :preconditions (and (stack W E) (pick-up W ?block) (not (on ?block W)) (empty? E))
  :effects (and (on W ?block) (clear W) (empty? E)))
(:action put-down-w
  :parameters (?board ?block)
  :preconditions (and (stack W E) (pick-up W ?board) (not (on ?block W)) (empty? E))
  :effects (and (stack ?board E) (clear W) (empty? E)))
(:action pick-up-e
  :parameters (?box ?block)
  :preconditions (and (on E P) (pick-up E ?block) (not (on ?block E)) (empty? P))
  :effects (and (on E ?block) (clear P) (empty? E)))
(:action put-down-e
  :parameters (?board ?block)
  :preconditions (and (on E P) (pick-up E ?board) (not (on ?board E)) (empty? P))
  :effects (and (stack ?board P) (clear E) (empty? E)))
(:action pick-up-r
  :parameters (?box ?block)
  :preconditions (and (stack R D) (pick-up R ?block) (not (on ?block R)) (empty? D))
  :effects (and (on R ?block) (clear D) (empty? D)))
(:action put-down-r
  :parameters (?board ?block)
  :preconditions (and (stack R D) (pick-up R ?board) (not (on ?block R)) (empty? D))
  :effects (and (stack ?board D) (clear R) (empty? D)))
(:action unstack-r-d
  :parameters (?board ?block)
  :preconditions (and (on R D) (pick-up R ?board) (not (empty? D)) (empty? R))
  :effects (and (on ?board R) (clear D) (empty? R)))
(:action put-down-r-d
  :parameters (?board ?block)
  :preconditions (and (on R D) (pick-up R ?board) (not (on ?block R)) (empty? D))
  :effects (and (stack ?board D) (clear R) (empty? R)))
(:action pick-up-o
  :parameters (?box ?block)
  :preconditions (and (on O C) (pick-up O ?block) (not (on ?block O)) (empty? C))
  :effects (and (on O ?block) (clear C) (empty? C)))
(:action put-down-o
  :parameters (?board ?block)
  :preconditions (and (on O C) (pick-up O ?board) (not (on ?block O)) (empty? C))
  :effects (and (stack ?board C) (clear O) (empty? C)))