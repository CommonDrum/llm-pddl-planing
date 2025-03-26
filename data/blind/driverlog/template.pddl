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
	p1-0
	p1-2
	)
	(:init
	(predicate5 driver1 s2)
	(predicate7 driver1)
	(predicate5 driver2 s2)
	(predicate7 driver2)
	(predicate5 truck1 s0)
	(predicate1 truck1)
	(predicate9 truck1)
	(predicate5 truck2 s0)
	(predicate1 truck2)
	(predicate9 truck2)
	(predicate5 package1 s0)
	(predicate6 package1)
	(predicate5 package2 s0)
	(predicate6 package2)
	(predicate2 s0)
	(predicate2 s1)
	(predicate2 s2)
	(predicate2 p1-0)
	(predicate2 p1-2)
	(predicate3 s1 p1-0)
	(predicate3 p1-0 s1)
	(predicate3 s0 p1-0)
	(predicate3 p1-0 s0)
	(predicate3 s1 p1-2)
	(predicate3 p1-2 s1)
	(predicate3 s2 p1-2)
	(predicate3 p1-2 s2)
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