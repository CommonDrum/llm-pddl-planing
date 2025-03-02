(:domain blocks
(:objects 
block block - block
table table - table
)
(:predicates
(handle block &optional (holder block) &rest (holders block))
(set-block-on-table block table)
(stack block block)
(unstack block block)
(pick-up block &rest (objects block))
(put-down block)
(move-to-table block table)
(move-from-table block table)
)
(:init 
(handle block)
)
(:action clear-table :parameters ((block block)) :preconditions ((not (on-table block)))
:effects ((clear-on-table block)))
(:action handle-table :parameters ((block block) (holder block))
:preconditions ((on-table block))
:effects ((handle block)))

(:action pick-up :parameters ((block block))
:preconditions ((clear object block))
:effects ((pick-up block)))

(:action put-down :parameters ((block block))
:preconditions ((pick-up block))
:effects ((put-down block)))

(:action stack :parameters ((block block) (stack block))
:preconditions ((on-table block))
:effects ((stack block block)))

(:action unstack :parameters ((block block) (stacked-block block))
:preconditions ((stack block))
:effects ((unstack block))

(:action move-to-table :parameters ((block block) (table table))
:preconditions ((clear object block))
:effects ((move-from-table block table)))

(:action handle :parameters ((block block) (holder block))
:preconditions ((handle block))
:effects ((handle block)))

(:action move-from-table :parameters ((block block) (table table))
:preconditions ((on-table block))
:effects ((clear object block)))

(:action clear-object :parameters ((object object))
:preconditions ((clear object))
:effects ((clear object)))