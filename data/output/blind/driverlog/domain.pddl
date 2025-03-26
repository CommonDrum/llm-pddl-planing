(define (domain driverlog)
  (:requirements :strips) 
  (:predicates 	(predicate11 ?var7)
	       	(predicate2 ?var5)
               	(predicate4 ?var10)
		(predicate3 ?var9)
		(predicate6 ?var7 ?var10)
		(predicate10 ?var3 ?var7)
		(predicate5 ?var9 ?var11)
		(predicate1 ?var6 ?var1) (predicate9 ?var6 ?var1)
		(predicate8 ?var11)
)


(:action LOAD-predicate2
  :parameters
   (?var7
    ?var5
    ?var10)
  :precondition
   (and (predicate11 ?var7) (predicate2 ?var5) (predicate4 ?var10)
   (predicate6 ?var5 ?var10) (predicate6 ?var7 ?var10))
  :effect
   (and (not (predicate6 ?var7 ?var10)) (predicate10 ?var7 ?var5)))

(:action UNLOAD-predicate2
  :parameters
   (?var7
    ?var5
    ?var10)
  :precondition
   (and (predicate11 ?var7) (predicate2 ?var5) (predicate4 ?var10)
        (predicate6 ?var5 ?var10) (predicate10 ?var7 ?var5))
  :effect
   (and (not (predicate10 ?var7 ?var5)) (predicate6 ?var7 ?var10)))

(:action BOARD-predicate2
  :parameters
   (?predicate3
    ?var5
    ?var10)
  :precondition
   (and (predicate7 ?predicate3) (predicate2 ?var5) (predicate4 ?var10)
   (predicate6 ?var5 ?var10) (predicate6 ?predicate3 ?var10) (predicate8 ?var5))
  :effect
   (and (not (predicate6 ?predicate3 ?var10)) (predicate5 ?predicate3 ?var5) (not (predicate8 ?var5))))

(:action DISEMBARK-predicate2
  :parameters
   (?predicate3
    ?var5
    ?var10)
  :precondition
   (and (predicate7 ?predicate3) (predicate2 ?var5) (predicate4 ?var10)
        (predicate6 ?var5 ?var10) (predicate5 ?predicate3 ?var5))
  :effect
   (and (not (predicate5 ?predicate3 ?var5)) (predicate6 ?predicate3 ?var10) (predicate8 ?var5)))

(:action DRIVE-predicate2
  :parameters
   (?var5
    ?var2
    ?var8
    ?predicate3)
  :precondition
   (and (predicate2 ?var5) (predicate4 ?var2) (predicate4 ?var8) (predicate7 ?predicate3) 
   (predicate6 ?var5 ?var2)
   (predicate5 ?predicate3 ?var5) (predicate1 ?var2 ?var8))
  :effect
   (and (not (predicate6 ?var5 ?var2)) (predicate6 ?var5 ?var8)))

(:action action6
  :parameters
   (?predicate3
    ?var2
    ?var8)
  :precondition
   (and (predicate7 ?predicate3) (predicate4 ?var2) (predicate4 ?var8)
	(predicate6 ?predicate3 ?var2) (predicate9 ?var2 ?var8))
  :effect
   (and (not (predicate6 ?predicate3 ?var2)) (predicate6 ?predicate3 ?var8)))

 
)
