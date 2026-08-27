#region Movimento

speed_y = 0;

direction_y = choose(-1, 1);

move_timer = 0;

move_time_min = 20;
move_time_max = 60;

#endregion


#region Dificuldade

difficulty =
    irandom_range(1, 3);

#endregion


#region Estado

fishing_controller = noone;

#endregion