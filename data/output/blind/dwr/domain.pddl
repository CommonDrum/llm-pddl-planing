(define (domain dwr)
 (:requirements :strips :typing :negative-preconditions)
 (:types 
  type1
  type2
  type3
  type4
  type5)

 (:predicates
   (predicate3 ?var7  ?var8 - type1)
   (predicate7 ?var6 - type2 ?var3 - type1)
   (predicate9 ?var2 - type4 ?var3 - type1)
   (predicate6 ?var4 - type3 ?var3 - type1)
   (predicate5 ?var3 - type1)
   (predicate10 ?var4 - type3 ?var5 - type5)
   (predicate4 ?var4 - type3)
   (predicate11 ?var2 - type4 ?var5 - type5)
   (predicate8 ?var2 - type4)
   (predicate12 ?var5 - type5 ?var6 - type2)
   (predicate1 ?var5 - type5 ?var6 - type2)
   (predicate2 ?var9 - type5 ?var12 - type5)
)

(:action action1                                
  :parameters (?var4 - type3 ?var10 ?var1 - type1)
  :precondition (and (predicate3 ?var10 ?var1)
                  (predicate6 ?var4 ?var10) (not (predicate5 ?var1)))
  :effect (and (predicate6 ?var4 ?var1) (not (predicate5 ?var10))
                (predicate5 ?var1) (not (predicate6 ?var4 ?var10)) ))

(:action action2
  :parameters (?var2 - type4 ?var5 - type5 ?var4 - type3 ?var3 - type1)
  :precondition (and (predicate6 ?var4 ?var3) (predicate9 ?var2 ?var3)
                  (predicate11 ?var2 ?var5) (predicate4 ?var4))
  :effect (and  (predicate10 ?var4 ?var5) (not (predicate4 ?var4))
              (predicate8 ?var2) (not (predicate11 ?var2 ?var5))))

(:action action3
  :parameters (?var2 - type4 ?var5 - type5 ?var4 - type3 ?var3 - type1)
  :precondition (and (predicate9 ?var2 ?var3) (predicate6 ?var4 ?var3)
                  (predicate10 ?var4 ?var5) (predicate8 ?var2))
  :effect (and (predicate4 ?var4) (predicate11 ?var2 ?var5)
            (not (predicate10 ?var4 ?var5))(not (predicate8 ?var2))))

(:action action4
  :parameters (?var2 - type4 ?var5 - type5 ?var6 - type2 ?var11 - type5 ?var3 - type1)
  :precondition (and (predicate9 ?var2 ?var3)(predicate7 ?var6 ?var3)
                   (predicate8 ?var2) (predicate12 ?var5 ?var6) 
                   (predicate1 ?var5 ?var6) (predicate2 ?var5 ?var11))
  :effect (and (predicate11 ?var2 ?var5) (predicate1 ?var11 ?var6)
            (not (predicate12 ?var5 ?var6)) (not (predicate1 ?var5 ?var6))
            (not (predicate2 ?var5 ?var11)) (not (predicate8 ?var2))))

(:action action5                                 
  :parameters (?var2 - type4 ?var5 - type5 ?var6 - type2 ?var11 - type5 ?var3 - type1)
  :precondition (and (predicate9 ?var2 ?var3) (predicate7 ?var6 ?var3)
                  (predicate11 ?var2 ?var5) (predicate1 ?var11 ?var6))
  :effect (and (predicate12 ?var5 ?var6) (predicate1 ?var5 ?var6) (predicate2 ?var5 ?var11)
             (not (predicate1 ?var11 ?var6)) (not (predicate11 ?var2 ?var5))
             (predicate8 ?var2)))
)