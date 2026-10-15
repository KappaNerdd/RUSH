depth = -10000000;
kind = "cheer";
sprite_index = scr_GetCharLife("cheer");

repeat(15) {
	instance_create_depth(x + 25, y + 25, depth, obj_CheckpointPart);
}
