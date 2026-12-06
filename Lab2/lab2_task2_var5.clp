;; Зв'язок AKO (a kind of): клас -> більш загальний клас
(deftemplate ako
   (slot sub-class)
   (slot super-class))

;; Зв'язок IS-A: конкретний екземпляр -> клас
(deftemplate is-a
   (slot individual)
   (slot class-name))

;; Зв'язок has-shape: об'єкт/клас -> форма
(deftemplate has-shape
   (slot object)
   (slot shape))

(deffacts air-vehicle-network
   ;; --- AKO ---
   (ako (sub-class balloon)     (super-class air-vehicle))
   (ako (sub-class propeller)   (super-class air-vehicle))
   (ako (sub-class jet)         (super-class air-vehicle))
   (ako (sub-class airship)     (super-class balloon))
   (ako (sub-class airship)     (super-class propeller))
   (ako (sub-class special)     (super-class propeller))
   (ako (sub-class douglas-dc-3) (super-class propeller))
   (ako (sub-class boeing-747)  (super-class jet))
   (ako (sub-class airbus)      (super-class jet))
   ;; --- IS-A ---
   (is-a (individual goodyear-airship)  (class-name airship))
   (is-a (individual spirit-of-st-louis) (class-name special))
   (is-a (individual air-force-one)     (class-name boeing-747))
   ;; --- has-shape ---
   (has-shape (object balloon) (shape round))
   (has-shape (object airship) (shape ellipsoidal)))
