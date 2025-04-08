(define (domain kitchen)
	(:requirements :strips :typing :action-costs)
	(:types type1 type2)
	(:constants
		water_jug keetle cloth tea_bag bowl milk
		cereal creamer cup sugar coffee bread cheese plate
		butter knife peanut_butter spoon
		pill_box juice popcorn dressing salad_tosser 
		lunch_bag - object
		microwave phone toaster plants - type2 )
	(:predicates
		(predicate6 ?o - object)
		(predicate10 ?o - type2)
		(predicate18)
		(predicate25)
		(predicate3)
		(predicate4)
		(predicate9)
		(predicate17)
		(predicate23)
		(predicate21)
		(predicate22)
		(predicate8)
		(predicate7)
		(predicate12)
		(predicate13)
		(predicate2)
		(predicate19)
		(predicate15)
		(predicate24)
		(predicate20)
		(predicate11)
		(predicate1)
		(predicate14)
	)
	(:functions
		(predicate5-cost) - number
	)
	(:action action1
		:parameters (?obj - object )
		:precondition (and (predicate14) )
		:effect ( and
				(predicate6 ?obj)
				(increase (predicate5-cost) 1)
			)
	)
	(:action action2
		:parameters (?obj - type2 )
		:precondition (and (predicate14) )
		:effect (and
				(predicate10 ?obj)
				(increase (predicate5-cost) 1)
			)
	)
	(:action action3
		:parameters ()
		:precondition 	(and
					(predicate6 water_jug)
					(predicate6 keetle)
					(predicate6 cloth)
				)
		:effect		(and
					(predicate18)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action6
		:parameters ()
		:precondition	(and
					(predicate6 tea_bag)
					(predicate6 cup)
					(predicate6 sugar)
					(predicate18)
				)
		:effect		(and
					(predicate25)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action6
		:parameters ()
		:precondition	(and
					(predicate6 tea_bag)
					(predicate6 cup)
					(predicate6 sugar)
					(predicate6 milk)
					(predicate18)
				)
		:effect		(and
					(predicate25)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action6
		:parameters ()
		:precondition	(and
					(predicate6 tea_bag)
					(predicate6 cup)
					(predicate18)
				)
		:effect		(and
					(predicate25)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action7
		:parameters ()
		:precondition	(and
					(predicate6 bowl)
					(predicate6 cereal)
					(predicate6 milk)
				)
		:effect		(and
					(predicate3)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action9
		:parameters ()
		:precondition	(and
					(predicate6 cup)
					(predicate6 coffee)
					(predicate6 creamer)
					(predicate6 sugar)
					(predicate18)
				)
		:effect		(and
					(predicate4)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action9
		:parameters ()
		:precondition	(and
					(predicate6 cup)
					(predicate6 coffee)
					(predicate6 milk)
					(predicate6 sugar)
					(predicate18)
				)
		:effect		(and
					(predicate4)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action10
		:parameters ()
		:precondition	(and
					(predicate6 bread)
					(predicate6 cheese)
					(predicate6 plate)
				)
		:effect		(and
					(predicate9)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action11
		:parameters ()
		:precondition	(and
					(predicate6 bread)
					(predicate10 toaster)
				)
		:effect		(and
					(predicate17)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action12
		:parameters ()
		:precondition	(and
					(predicate17)
					(predicate6 butter)
					(predicate6 knife)
				)
		:effect		(and
					(predicate23)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action13
		:parameters ()
		:precondition	(and
					(predicate6 bread)
					(predicate6 peanut_butter)
					(predicate6 knife)
					(predicate6 plate)
				)
		:effect		(and
					(predicate21)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action15
		:parameters ()
		:precondition	(and
					(predicate6 lunch_bag)
					(predicate9)
				)
		:effect		(and
					(predicate22)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action15
		:parameters ()
		:precondition	(and
					(predicate6 lunch_bag)
					(predicate21)
				)
		:effect		(and
					(predicate22)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action17
		:parameters ()
		:precondition	(and
					(predicate25)
					(predicate6 spoon)
					(predicate3)
					(predicate23)
				)
		:effect		(and
					(predicate8)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action17
		:parameters ()
		:precondition	(and
					(predicate4)
					(predicate6 spoon)
					(predicate3)
					(predicate23)
				)
		:effect		(and
					(predicate8)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action19
		:parameters ()
		:precondition	(and
					(predicate6 bowl)
					(predicate6 plate)
					(predicate6 dressing)
					(predicate6 salad_tosser) 
				)
		:effect		(and
					(predicate7)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action19
		:parameters ()
		:precondition	(and
					(predicate6 bowl)
					(predicate6 plate)
					(predicate6 salad_tosser) 
				)
		:effect		(and
					(predicate7)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action22
		:parameters ()
		:precondition	(and
					(predicate7)
				)
		:effect		(and
					(predicate12)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action22
		:parameters ()
		:precondition	(and
					(predicate9)
				)
		:effect		(and
					(predicate12)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action22
		:parameters ()
		:precondition	(and
					(predicate7)
					(predicate9)
				)
		:effect		(and
					(predicate12)
					(increase (predicate5-cost) 1)
				)
	)
	(:action ACTIVITY-action1-Medicine
		:parameters ()
		:precondition	(and
					(predicate6 pill_box)
				)
		:effect		(and
					(predicate13)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action24
		:parameters ()
		:precondition	(and
					(predicate6 popcorn)
					(predicate10 microwave)
				)
		:effect		(and
					(predicate2)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action25
		:parameters ()
		:precondition	(and
					(predicate6 cloth)
				)
		:effect		(and
					(predicate15)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action26
		:parameters ()
		:precondition	(and
					(predicate6 water_jug)
					(predicate10 plants)
				)
		:effect		(and
					(predicate24)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action27
		:parameters ()
		:precondition	(and
					(predicate6 juice)
					(predicate6 cup)
				)
		:effect		(and
					(predicate20)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action28
		:parameters ()
		:precondition	(and
					(predicate8)
					(predicate22)
					(predicate24)
				)
		:effect		(and
					(predicate11)
					(increase (predicate5-cost) 1)
				)
	)
	(:action action29
		:parameters ()
		:precondition	(and
					(predicate12)
					(predicate13)
				)
		:effect		(and
					(predicate1)
					(increase (predicate5-cost) 1)
				)
	)
)
