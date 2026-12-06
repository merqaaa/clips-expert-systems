;; ---------- Шаблони вхідних фактів ----------
(deftemplate hardness (slot value))   ; твердість за шкалою Моса
(deftemplate density  (slot value))   ; густина, г/см3
(deftemplate color    (slot value))   ; колір

;; ---------- Функції ----------
;; Порівняння дійсних чисел з похибкою
(deffunction approx= (?a ?b)
   (< (abs (- ?a ?b)) 0.001))

;; Чи є колір допустимим для хризоберилу
(deffunction chrysoberyl-color-p (?c)
   (neq (member$ ?c (create$ yellow brown green)) FALSE))

;; Головна перевірка: усі три ознаки збігаються
(deffunction chrysoberyl-p (?h ?d ?c)
   (and (approx= ?h 8.5)
        (approx= ?d 3.72)
        (chrysoberyl-color-p ?c)))

;; Список ознак, що не збіглися
(deffunction mismatches (?h ?d ?c)
   (bind ?r (create$))
   (if (not (approx= ?h 8.5))
      then (bind ?r (create$ ?r hardness)))
   (if (not (approx= ?d 3.72))
      then (bind ?r (create$ ?r density)))
   (if (not (chrysoberyl-color-p ?c))
      then (bind ?r (create$ ?r color)))
   (return ?r))

;; Виведення вхідних даних
(deffunction describe-input (?h ?d ?c)
   (printout t "Input: hardness=" ?h ", density=" ?d
               ", color=" ?c crlf))

;; ---------- Вхідні факти (тест 1) ----------
(deffacts input-gem
   (hardness (value 8.5))
   (density  (value 3.72))
   (color    (value green)))

;; ---------- Правила ----------
(defrule is-chrysoberyl
   (hardness (value ?h))
   (density  (value ?d))
   (color    (value ?c))
   (test (chrysoberyl-p ?h ?d ?c))
   =>
   (describe-input ?h ?d ?c)
   (printout t "The gemstone is chrysoberyl." crlf))

(defrule is-not-chrysoberyl
   (hardness (value ?h))
   (density  (value ?d))
   (color    (value ?c))
   (test (not (chrysoberyl-p ?h ?d ?c)))
   =>
   (describe-input ?h ?d ?c)
   (printout t "The gemstone is NOT chrysoberyl." crlf)
   (printout t "Mismatched properties: "
               (implode$ (mismatches ?h ?d ?c)) crlf))
