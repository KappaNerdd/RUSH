y = powerY + lengthdir_y(3, powerAngle);
powerAngle += powerSpeed;

if active {
	homingAttackable = true;
	
	if !global.MIND {
		if global.Girly {
			sprite_index = spr_PowerCapsuleL;
		} else {
			sprite_index = spr_PowerCapsuleK;
		}
	} else {
		if global.Girly {
			sprite_index = spr_PowerCapsuleLHead;
		} else {
			sprite_index = spr_PowerCapsuleKHead;
		}
	}
} else {
	homingAttackable = false;
	
	if !global.MIND {
		if global.Girly {
			sprite_index = spr_PowerCapsuleLEmpty;
		} else {
			sprite_index = spr_PowerCapsuleKEmpty;
		}
	} else {
		sprite_index = spr_PowerCapsuleEmptyHead;
	}
}

