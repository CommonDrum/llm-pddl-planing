(define (problem driverLogProblem)
	(:domain driverlog)
	(:objects
	driver1
	driver2
	truck1
	truck2
	package1
	package2
	s0
	s1
	s2
	p1type160
	p1type162
	)
	(:init
	(predicate9 driver1 s2)
	(predicate5 driver1)
	(predicate9 driver2 s2)
	(predicate5 driver2)
	(predicate9 truck1 s0)
	(predicate4 truck1)
	(type9 truck1)
	(predicate9 truck2 s0)
	(predicate4 truck2)
	(type9 truck2)
	(predicate9 package1 s0)
	(predicate10 package1)
	(predicate9 package2 s0)
	(predicate10 package2)
	(predicate3 s0)
	(predicate3 s1)
	(predicate3 s2)
	(predicate3 p1type160)
	(predicate3 p1type162)
	(predicate12 s1 p1type160)
	(predicate12 p1type160 s1)
	(predicate12 s0 p1type160)
	(predicate12 p1type160 s0)
	(predicate12 s1 p1type162)
	(predicate12 p1type162 s1)
	(predicate12 s2 p1type162)
	(predicate12 p1type162 s2)
	(predicate8 s0 s1)
	(predicate8 s1 s0)
	(predicate8 s0 s2)
	(predicate8 s2 s0)
	(predicate8 s2 s1)
	(predicate8 s1 s2)
)
	(:goal (and
		<HYPOTHESIS>
	))
)