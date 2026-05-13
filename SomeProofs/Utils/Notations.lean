import SomeProofs.ConsumerTheory.Basic

/-- Weak preference: `x ≽ y` means `x` is at least as good as `y`. -/
notation:50 x " ≽ " y => PreferenceRelation.weak x y

/-- Strict preference: `x ≻ y` means `x` is strictly better than `y`. -/
notation:50 x " ≻ " y => PreferenceRelation.strict x y

/-- Indifference: `x ∼ y` means `x` is as good as `y`. -/
notation:50 x " ∼ " y => PreferenceRelation.indiff x y
