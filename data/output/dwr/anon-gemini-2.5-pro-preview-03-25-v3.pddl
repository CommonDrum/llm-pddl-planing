```pddl
(define (domain domain_name)
  (:requirements :strips :typing)

  (:types
    object ; Default supertype

    location - object
    type1 - location ; Subtype for object2, object3
    l - location ; Type for l3, l4, l5, l6

    stack_loc - object
    type2 - stack_loc ; Subtype for object6, object7, object8, object9
    p - stack_loc ; Type for p3, p4

    carrier - object
    type4 - carrier ; Subtype for object4, object5
    k - carrier ; Type for k3, k4

    type3 - object ; Agent type for object1
    type5 - object ; Item type for object10..object16 (object16 is base)
  )

  (:predicates
    ; Location connectivity
    (prediobject10te1 ?loc1 - location ?loc2 - location) ; Connects loc1 to loc2

    ; Entity locations
    (prediobject10te2 ?sl - stack_loc ?loc - location) ; Stack location ?sl is at location ?loc
    (prediobject10te3 ?c - carrier ?loc - location) ; Carrier ?c is at location ?loc
    (prediobject10te4 ?ag - type3 ?loc - location) ; Agent ?ag is at location ?loc

    ; Location/Agent/Item states
    (prediobject10te5 ?loc - location) ; Location ?loc has property 5 (e.g., is processing station)
    (prediobject10te7 ?ag - type3) ; Agent ?ag has property 7 (e.g., ready/available)
    (prediobject10te8 ?item - type5) ; Item ?item has property 8 (e.g., processed)

    ; Carrier states
    (prediobject10te6 ?item - type5 ?c - carrier) ; Carrier ?c holds item ?item
    (prediobject10te9 ?c - carrier) ; Carrier ?c has property 9 (e.g., is empty)

    ; Stack states
    (prediobject10te10 ?item - type5 ?sl - stack_loc) ; Item ?item belongs to stack ?sl (dynamic)
    (prediobject10te11 ?item - type5 ?sl - stack_loc) ; Item ?item is accessible (top) on stack ?sl (object16 means stack base/empty)
    (prediobject10te12 ?item_above - type5 ?item_below - type5) ; Item ?item_above is directly on ?item_below
  )

  (:action action1 ; Agent moves between connected locations
    :parameters (?agent - type3 ?from - location ?to - location)
    :precondition (and
      (prediobject10te4 ?agent ?from) ; Agent is at the starting location
      (prediobject10te1 ?from ?to)    ; The locations are connected
    )
    :effect (and
      (not (prediobject10te4 ?agent ?from)) ; Agent is no longer at the starting location
      (prediobject10te4 ?agent ?to)       ; Agent is now at the destination location
    )
  )

  (:action action4 ; Carrier unstacks an item from a stack at a location
    :parameters (?carrier - carrier ?item_top - type5 ?stack - stack_loc ?item_below - type5 ?loc - location)
    :precondition (and
      (prediobject10te3 ?carrier ?loc)       ; Carrier is at the location
      (prediobject10te2 ?stack ?loc)         ; Stack is at the location
      (prediobject10te11 ?item_top ?stack)   ; The item to pick is accessible on the stack
      (prediobject10te12 ?item_top ?item_below) ; We know what's below the item
      (prediobject10te9 ?carrier)           ; The carrier must be empty
      (prediobject10te10 ?item_top ?stack)   ; The item belongs to this stack
      (not (= ?item_top object16))          ; Cannot pick up the base object (object16)
    )
    :effect (and
      (not (prediobject10te11 ?item_top ?stack)) ; The item is no longer accessible on the stack
      (prediobject10te11 ?item_below ?stack)   ; The item below it becomes accessible
      (not (prediobject10te9 ?carrier))       ; The carrier is no longer empty
      (prediobject10te6 ?item_top ?carrier)   ; The carrier now holds the item
      (not (prediobject10te10 ?item_top ?stack)) ; The item no longer belongs to the original stack
    )
  )

  (:action action5 ; Carrier stacks a held item onto another item/base on a stack
    :parameters (?carrier - carrier ?item_held - type5 ?stack - stack_loc ?item_dest - type5 ?loc - location)
    :precondition (and
      (prediobject10te3 ?carrier ?loc)       ; Carrier is at the location
      (prediobject10te2 ?stack ?loc)         ; Stack is at the location
      (prediobject10te6 ?item_held ?carrier) ; Carrier is holding the item to stack
      (prediobject10te11 ?item_dest ?stack)   ; The destination item/base is accessible on the stack
    )
    :effect (and
      (not (prediobject10te6 ?item_held ?carrier)) ; Carrier no longer holds the item
      (prediobject10te9 ?carrier)               ; Carrier becomes empty
      (not (prediobject10te11 ?item_dest ?stack)) ; Destination item/base is no longer accessible
      (prediobject10te11 ?item_held ?stack)       ; The held item is now accessible on the stack
      (prediobject10te12 ?item_held ?item_dest)   ; Establishes the 'on' relationship
      (prediobject10te10 ?item_held ?stack)       ; The item now belongs to this stack
    )
  )

  (:action action2 ; Agent uses carrier to process/deliver an item at a specific location type
    :parameters (?carrier - carrier ?item - type5 ?agent - type3 ?loc - location)
    :precondition (and
      (prediobject10te3 ?carrier ?loc) ; Carrier is at the location
      (prediobject10te4 ?agent ?loc)   ; Agent is at the location
      (prediobject10te6 ?item ?carrier) ; Carrier holds the item
      (prediobject10te7 ?agent)       ; Agent has property 7 (ready/available)
      (prediobject10te5 ?loc)         ; Location has property 5 (is a processing station)
    )
    :effect (and
      (not (prediobject10te6 ?item ?carrier)) ; Carrier no longer holds the item
      (prediobject10te9 ?carrier)           ; Carrier becomes empty
      (not (prediobject10te7 ?agent))       ; Agent loses property 7 (becomes busy/unavailable?)
      (prediobject10te8 ?item)              ; Item gains property 8 (processed)
    )
  )

  (:action action3 ; Agent uses carrier to pick up a processed item from a specific location type
    :parameters (?carrier - carrier ?item - type5 ?agent - type3 ?loc - location)
    :precondition (and
      (prediobject10te3 ?carrier ?loc) ; Carrier is at the location
      (prediobject10te4 ?agent ?loc)   ; Agent is at the location
      (prediobject10te8 ?item)         ; Item has property 8 (is processed)
      (prediobject10te9 ?carrier)      ; Carrier is empty
      (not (prediobject10te5 ?loc))    ; Location does NOT have property 5 (is not a processing station)
      (not (prediobject10te7 ?agent))  ; Agent does NOT have property 7 (is busy/unavailable?)
    )
    :effect (and
      (not (prediobject10te8 ?item))    ; Item loses property 8 (no longer processed state at location)
      (not (prediobject10te9 ?carrier)) ; Carrier is no longer empty
      (prediobject10te6 ?item ?carrier) ; Carrier now holds the item
      (prediobject10te7 ?agent)         ; Agent gains property 7 (becomes ready/available?)
    )
  )
)
```