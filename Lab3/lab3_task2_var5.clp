;; Шаблони вхідних фактів
(deftemplate hardness (slot value))   ; твердість за шкалою Моса
(deftemplate density  (slot value))   ; густина, г/см3
(deftemplate color    (slot value))   ; колір

;; Вхідні дані (тест 1)
(deffacts input-gem
   (hardness (value 8.5))
   (density  (value 3.72))
   (color    (value green)))

;; Хризоберил: твердість 8.5, густина 3.72,
;; колір жовтий, коричневий або зелений
(defrule is-chrysoberyl
   (hardness (value 8.5))
   (density  (value 3.72))
   (color    (value yellow|brown|green))
   =>
   (printout t "The gemstone is chrysoberyl." crlf))

;; Якщо хоча б одна ознака не збігається
(defrule is-not-chrysoberyl
   (hardness (value ?h))
   (density  (value ?d))
   (color    (value ?col))
   (test (not (and (= ?h 8.5)
                   (= ?d 3.72)
                   (member$ ?col (create$ yellow brown green)))))
   =>
   (printout t "The gemstone is NOT chrysoberyl." crlf))
