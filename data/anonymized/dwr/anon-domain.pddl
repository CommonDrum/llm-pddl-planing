(define (domain dwr)
 (:requirements :strips :typing :negative-preconditions)
 (:types 
  type1
  type2
  type3
  type4
  type5)

 (:predicates
   (predicate6 ?l1  ?l2 - type1)
   (predicate1 ?p - type2 ?l - type1)
   (predicate5 ?k - type4 ?l - type1)
   (predicate9 ?r - type3 ?l - type1)
   (predicate10 ?l - type1)
   (predicate3 ?r - type3 ?c - type5)
   (predicate7 ?r - type3)
   (predicate8 ?k - type4 ?c - type5)
   (predicate2 ?k - type4)
   (predicate11 ?c - type5 ?p - type2)
   (predicate4 ?c - type5 ?p - type2)
   (predicate12 ?k1 - type5 ?k2 - type5)
)

(:action action1                                
  :parameters (?r - type3 ?from ?to - type1)
  :precondition (and (predicate6 ?from ?to)
                  (predicate9 ?r ?from) (not (predicate10 ?to)))
  :effect (and (predicate9 ?r ?to) (not (predicate10 ?from))
                (predicate10 ?to) (not (predicate9 ?r ?from)) ))

(:action action2
  :parameters (?k - type4 ?c - type5 ?r - type3 ?l - type1)
  :precondition (and (predicate9 ?r ?l) (predicate5 ?k ?l)
                  (predicate8 ?k ?c) (predicate7 ?r))
  :effect (and  (predicate3 ?r ?c) (not (predicate7 ?r))
              (predicate2 ?k) (not (predicate8 ?k ?c))))

(:action action3
  :parameters (?k - type4 ?c - type5 ?r - type3 ?l - type1)
  :precondition (and (predicate5 ?k ?l) (predicate9 ?r ?l)
                  (predicate3 ?r ?c) (predicate2 ?k))
  :effect (and (predicate7 ?r) (predicate8 ?k ?c)
            (not (predicate3 ?r ?c))(not (predicate2 ?k))))

(:action action4
  :parameters (?k - type4 ?c - type5 ?p - type2 ?else - type5 ?l - type1)
  :precondition (and (predicate5 ?k ?l)(predicate1 ?p ?l)
                   (predicate2 ?k) (predicate11 ?c ?p) 
                   (predicate4 ?c ?p) (predicate12 ?c ?else))
  :effect (and (predicate8 ?k ?c) (predicate4 ?else ?p)
            (not (predicate11 ?c ?p)) (not (predicate4 ?c ?p))
            (not (predicate12 ?c ?else)) (not (predicate2 ?k))))

(:action action5                                 
  :parameters (?k - type4 ?c - type5 ?p - type2 ?else - type5 ?l - type1)
  :precondition (and (predicate5 ?k ?l) (predicate1 ?p ?l)
                  (predicate8 ?k ?c) (predicate4 ?else ?p))
  :effect (and (predicate11 ?c ?p) (predicate4 ?c ?p) (predicate12 ?c ?else)
             (not (predicate4 ?else ?p)) (not (predicate8 ?k ?c))
             (predicate2 ?k)))
)