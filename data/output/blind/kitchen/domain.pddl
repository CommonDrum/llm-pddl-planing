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
		(predicate2 ?var2 - object)
		(predicate24 ?var2 - type2)
		(predicate1)
		(predicate21)
		(predicate9)
		(predicate14)
		(predicate23)
		(predicate15)
		(predicate22)
		(predicate10)
		(predicate17)
		(predicate7)
		(predicate4)
		(predicate20)
		(predicate5)
		(predicate8)
		(predicate11)
		(predicate12)
		(predicate6)
		(predicate19)
		(predicate18)
		(predicate16)
		(predicate3)
	)
	(:functions
		(predicate13-cost) - number
	)
	(:action action1
		:parameters (?var1 - object )
		:precondition (and (predicate3) )
		:effect ( and
				(predicate2 ?var1)
				(increase (predicate13-cost) 1)
			)
	)
	(:action action2
		:parameters (?var1 - type2 )
		:precondition (and (predicate3) )
		:effect (and
				(predicate24 ?var1)
				(increase (predicate13-cost) 1)
			)
	)
	(:action action3
		:parameters ()
		:precondition 	(and
					(predicate2 water_jug)
					(predicate2 keetle)
					(predicate2 cloth)
				)
		:effect		(and
					(predicate1)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action4
		:parameters ()
		:precondition	(and
					(predicate2 tea_bag)
					(predicate2 cup)
					(predicate2 sugar)
					(predicate1)
				)
		:effect		(and
					(predicate21)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action4
		:parameters ()
		:precondition	(and
					(predicate2 tea_bag)
					(predicate2 cup)
					(predicate2 sugar)
					(predicate2 milk)
					(predicate1)
				)
		:effect		(and
					(predicate21)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action4
		:parameters ()
		:precondition	(and
					(predicate2 tea_bag)
					(predicate2 cup)
					(predicate1)
				)
		:effect		(and
					(predicate21)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action7
		:parameters ()
		:precondition	(and
					(predicate2 bowl)
					(predicate2 cereal)
					(predicate2 milk)
				)
		:effect		(and
					(predicate9)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action8
		:parameters ()
		:precondition	(and
					(predicate2 cup)
					(predicate2 coffee)
					(predicate2 creamer)
					(predicate2 sugar)
					(predicate1)
				)
		:effect		(and
					(predicate14)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action8
		:parameters ()
		:precondition	(and
					(predicate2 cup)
					(predicate2 coffee)
					(predicate2 milk)
					(predicate2 sugar)
					(predicate1)
				)
		:effect		(and
					(predicate14)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action10
		:parameters ()
		:precondition	(and
					(predicate2 bread)
					(predicate2 cheese)
					(predicate2 plate)
				)
		:effect		(and
					(predicate23)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action11
		:parameters ()
		:precondition	(and
					(predicate2 bread)
					(predicate24 toaster)
				)
		:effect		(and
					(predicate15)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action12
		:parameters ()
		:precondition	(and
					(predicate15)
					(predicate2 butter)
					(predicate2 knife)
				)
		:effect		(and
					(predicate22)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action13
		:parameters ()
		:precondition	(and
					(predicate2 bread)
					(predicate2 peanut_butter)
					(predicate2 knife)
					(predicate2 plate)
				)
		:effect		(and
					(predicate10)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action14
		:parameters ()
		:precondition	(and
					(predicate2 lunch_bag)
					(predicate23)
				)
		:effect		(and
					(predicate17)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action14
		:parameters ()
		:precondition	(and
					(predicate2 lunch_bag)
					(predicate10)
				)
		:effect		(and
					(predicate17)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action16
		:parameters ()
		:precondition	(and
					(predicate21)
					(predicate2 spoon)
					(predicate9)
					(predicate22)
				)
		:effect		(and
					(predicate7)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action16
		:parameters ()
		:precondition	(and
					(predicate14)
					(predicate2 spoon)
					(predicate9)
					(predicate22)
				)
		:effect		(and
					(predicate7)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action18
		:parameters ()
		:precondition	(and
					(predicate2 bowl)
					(predicate2 plate)
					(predicate2 dressing)
					(predicate2 salad_tosser) 
				)
		:effect		(and
					(predicate4)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action18
		:parameters ()
		:precondition	(and
					(predicate2 bowl)
					(predicate2 plate)
					(predicate2 salad_tosser) 
				)
		:effect		(and
					(predicate4)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action20
		:parameters ()
		:precondition	(and
					(predicate4)
				)
		:effect		(and
					(predicate20)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action20
		:parameters ()
		:precondition	(and
					(predicate23)
				)
		:effect		(and
					(predicate20)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action20
		:parameters ()
		:precondition	(and
					(predicate4)
					(predicate23)
				)
		:effect		(and
					(predicate20)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action23
		:parameters ()
		:precondition	(and
					(predicate2 pill_box)
				)
		:effect		(and
					(predicate5)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action24
		:parameters ()
		:precondition	(and
					(predicate2 popcorn)
					(predicate24 microwave)
				)
		:effect		(and
					(predicate8)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action25
		:parameters ()
		:precondition	(and
					(predicate2 cloth)
				)
		:effect		(and
					(predicate12)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action26
		:parameters ()
		:precondition	(and
					(predicate2 water_jug)
					(predicate24 plants)
				)
		:effect		(and
					(predicate6)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action27
		:parameters ()
		:precondition	(and
					(predicate2 juice)
					(predicate2 cup)
				)
		:effect		(and
					(predicate19)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action28
		:parameters ()
		:precondition	(and
					(predicate7)
					(predicate17)
					(predicate6)
				)
		:effect		(and
					(predicate18)
					(increase (predicate13-cost) 1)
				)
	)
	(:action action29
		:parameters ()
		:precondition	(and
					(predicate20)
					(predicate5)
				)
		:effect		(and
					(predicate16)
					(increase (predicate13-cost) 1)
				)
	)
)
