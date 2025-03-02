(:domain blocks
  (:objects 
    block - block
  )
  (:init 
    (on table H)
    (on table T C)
    (on table U R)
    (on table K S)
  )
)

(:action pick-up :param ?block :pre (clear ?block) :effect (on ?table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
              (and (clear ?block1) (clear ?block2)) 
              :effect ((stack !?block2 ?block1) 
                       (clear ?block1)))
(:action pick-up :param ?block :pre (clear table ?block) :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
              (and (clear table ?block1) (clear table ?block2)) 
              :effect ((stack !?block2 ?block1) 
                       (clear table ?block1)))
(:action pick-up :param ?block :pre (clear S ?block) :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
              (and (clear S ?block1) (clear S ?block2)) 
              :effect ((stack !?block2 ?block1) 
                       (clear S ?block1)))

(:goal (or
         (on table H)
         (on table T C)
         (on table U R)
         (on table K S)))
(:action pick-up :param ?block :pre true :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))

(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action pick-up :param ?block :pre (not (clear ?block)) :effect true)
(:action stack :param ?block1 :param ?block2 :pre 
                 (and (not (clear ?block1)) (not (clear ?block2))) 
                 :effect ((stack !?block2 ?block1) 
                          (clear ?block1)))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))

(:action pick-up :param ?block :pre true :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))

(:action pick-up :param ?block :pre true :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))

(:action pick-up :param ?block :pre true :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))

(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               (not (clear S ?block1)) (not (clear S ?block2)) 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action pick-up :param ?block :pre true :effect (on table H))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action stack :param ?block1 :param ?block2 :pre 
                 true 
                 :effect ((stack !?block2 ?block1) 
                          (clear ?block1)))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))

(:action pick-up :param ?block :pre true :effect (on table H))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))

(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action pick-up :param ?block :pre true :effect (on table H))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))

(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action pick-up :param ?block :pre true :effect (on table H))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on table H))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))

(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

(:action pick-up :param ?block :pre true :effect (on H ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))
(:action clear :param ?table :pre (on table ?table) :effect (clear table ?table))
(:action pick-up :param ?block :pre true :effect (on S ?block))
(:action stack :param ?block1 :param ?block2 :pre 
               true 
               :effect ((stack !?block2 ?block1) 
                        (clear S ?block1)))
(:action move-to-table :param ?block :pre (not (on table ?block)) :effect (on table ?block))

The final answer is: $\boxed{12}$