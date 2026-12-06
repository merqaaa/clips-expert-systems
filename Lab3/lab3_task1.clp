(deftemplate parent-of
   (slot child)
   (slot role (allowed-symbols father mother))
   (slot parent))

(deftemplate parents-of
   (slot child)
   (multislot parents))

(deftemplate role-of
   (slot name)
   (slot role (allowed-symbols father mother son)))

(deftemplate gender-of
   (slot name)
   (slot gender (allowed-symbols male female)))

(deffacts family-facts
   (parent-of (child John) (role father) (parent Tom))
   (parent-of (child John) (role mother) (parent Susan))
   (parents-of (child John) (parents Tom Susan))
   (role-of (name Tom) (role father))
   (role-of (name Susan) (role mother))
   (role-of (name John) (role son))
   (gender-of (name Tom) (gender male))
   (gender-of (name Susan) (gender female))
   (gender-of (name John) (gender male)))

;; Пріоритет (salience) задає порядок виведення рядків
(defrule print-father
   (declare (salience 90))
   (parent-of (child ?c) (role father) (parent ?p))
   =>
   (printout t "The father of " ?c " is " ?p "." crlf))

(defrule print-mother
   (declare (salience 80))
   (parent-of (child ?c) (role mother) (parent ?p))
   =>
   (printout t "The mother of " ?c " is " ?p "." crlf))

(defrule print-parents
   (declare (salience 70))
   (parents-of (child ?c) (parents ?p1 ?p2))
   =>
   (printout t "The parents of " ?c " are " ?p1 " and " ?p2 "." crlf))

(defrule print-role-father
   (declare (salience 60))
   (role-of (name ?n) (role father))
   =>
   (printout t ?n " is a father." crlf))

(defrule print-role-mother
   (declare (salience 50))
   (role-of (name ?n) (role mother))
   =>
   (printout t ?n " is a mother." crlf))

(defrule print-role-son
   (declare (salience 40))
   (role-of (name ?n) (role son))
   =>
   (printout t ?n " is a son." crlf))

(defrule print-gender-tom
   (declare (salience 30))
   (gender-of (name ?n&Tom) (gender male))
   =>
   (printout t ?n " is a male." crlf))

(defrule print-gender-susan
   (declare (salience 20))
   (gender-of (name ?n&Susan) (gender female))
   =>
   (printout t ?n " is a female." crlf))

(defrule print-gender-john
   (declare (salience 10))
   (gender-of (name ?n&John) (gender male))
   =>
   (printout t ?n " is a male." crlf))
