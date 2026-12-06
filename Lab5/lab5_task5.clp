(deftemplate person
   (slot name)
   (slot eye-color)
   (slot hair-color)
   (slot nationality))

(deffacts test-persons
   (person (name Anna)  (eye-color blue)  (hair-color brown) (nationality France))
   (person (name Pierre)(eye-color brown) (hair-color black) (nationality France))
   (person (name Hans)  (eye-color brown) (hair-color brown) (nationality Germany))
   (person (name Greta) (eye-color brown) (hair-color brown) (nationality Italy))
   (person (name Klaus) (eye-color blue)  (hair-color blond) (nationality Germany))
   (person (name Olga)  (eye-color brown) (hair-color red)   (nationality Russia))
   (person (name Lars)  (eye-color green) (hair-color blond) (nationality Sweden)))

;; а) блакитні або зелені очі, каштанове (brown) волосся, Франція
(defrule find-a
   (declare (salience 30))
   (person (name ?n)
           (eye-color blue|green)
           (hair-color brown)
           (nationality France))
   =>
   (printout t "A: " ?n " (blue or green eyes, brown hair, France)" crlf))

;; б) не блакитні очі, не темне волосся, а також очі та волосся
;;    не є одночасно світлими або одночасно темними
;;    світлі очі: blue green gray; темні очі та темне волосся: brown black
;;    світле волосся: blond
(defrule find-b
   (declare (salience 20))
   (person (name ?n)
           (eye-color ?e&~blue)
           (hair-color ?h&~brown&~black))
   (test (not (or (and (member$ ?e (create$ blue green gray))
                       (eq ?h blond))
                  (and (member$ ?e (create$ brown black))
                       (member$ ?h (create$ brown black))))))
   =>
   (printout t "B: " ?n " (eyes " ?e ", hair " ?h ")" crlf))

;; в) дві особи: перша - карі або блакитні очі, не світле волосся,
;;    Німеччина; друга - зелені очі (або карі, якщо волосся першої
;;    brown), те саме волосся, будь-яке громадянство
(defrule find-c
   (declare (salience 10))
   (person (name ?n1)
           (eye-color brown|blue)
           (hair-color ?h&~blond)
           (nationality Germany))
   (person (name ?n2&~?n1)
           (eye-color ?e2)
           (hair-color ?h)
           (nationality ?))
   (test (or (eq ?e2 green)
             (and (eq ?e2 brown) (eq ?h brown))))
   =>
   (printout t "C: " ?n1 " and " ?n2 " (same hair " ?h ")" crlf))
