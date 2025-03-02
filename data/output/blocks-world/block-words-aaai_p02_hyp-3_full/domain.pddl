(:domain blocks
  (:objects 
    S T A R H C U K - block
  )
  (:init 
    (and
      (on-table H)
      (clear S)
      (not (on-table S))
      (not (stacked? H))
      (clear T)
      (ontable T)
      (clear U)
      (ontable U)
      (clear R)
      (ontable R)
      (clear K)
      (ontable K)
      (clear C)
    )
  )
  (:goal 
    (and
      (stacked? H)
      (not (on-table H))
      (clear S)
      (not (on-table S))
      (stacked? T)
      (not (on-table T))
      (clear U)
      (ontable U)
      (clear R)
      (ontable R)
      (clear K)
      (ontable K)
      (clear C)
    )
  )
)

(:pred stacked?
  :relation blocks
  :param ?block

)
(:pred on-table 
  :relation blocks
  :param ?table
  :pre (on ?table ?block)

)
(:pred clear 
  :relation blocks
  :param ?table

)
(:pred ontable 
  :relation blocks
  :param ?table
  :pre (clear ?table)
)
(:pred on 
  :relation blocks
  :param ?block
  :param ?table
  :pre (ontable ?table)

)
(:pred picked-up 
  :relation blocks
  :param ?block

)
(:pred put-down 
  :relation blocks
  :param ?block

)
(:pred stacked? 
  :relation blocks
  :param ?block
)