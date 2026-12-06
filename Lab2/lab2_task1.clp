(deftemplate parent-of
   "Зв'язок \"батько/мати\" між дитиною та одним із батьків"
   (slot child)
   (slot role (allowed-symbols father mother))
   (slot parent))

(deftemplate parents-of
   "Обидва батьки дитини"
   (slot child)
   (multislot parents))

(deftemplate role-of
   "Роль особи в родині"
   (slot name)
   (slot role (allowed-symbols father mother son)))

(deftemplate gender-of
   "Стать особи"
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
