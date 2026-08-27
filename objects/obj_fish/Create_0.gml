#region Dificuldade

// 1 = Fácil
// 2 = Médio
// 3 = Difícil

difficulty = irandom_range(1, 3);

#endregion


#region Movimento

speed_y = choose(-1, 1);

move_speed = 1;

move_timer = 0;

move_time_min = 15;
move_time_max = 60;

#endregion


#region Referência

fishing_controller = noone;

#endregion