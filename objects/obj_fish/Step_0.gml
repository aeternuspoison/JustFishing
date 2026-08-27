#region Verificar controlador

if (!instance_exists(fishing_controller))
{
    exit;
}

#endregion


#region Pesca pausada

if (!fishing_controller.fishing_started)
{
    speed_y = 0;

    exit;
}

#endregion


#region Movimento

var dt =
    delta_time / 1000000 * 60;


#region Temporizador

move_timer -= dt;

if (move_timer <= 0)
{
    direction_y =
        choose(-1, 1);

    move_timer =
        irandom_range(
            move_time_min,
            move_time_max
        );
}

#endregion


#region Velocidade

switch (difficulty)
{
    case 1:
        speed_y = 0.7;
        break;

    case 2:
        speed_y = 1.2;
        break;

    case 3:
        speed_y = 1.8;
        break;
}

#endregion


#region Movimento

y +=
    direction_y *
    speed_y *
    dt;

#endregion


#region Limites

var area_top =
    fishing_controller.area_y;

var area_bottom =
    fishing_controller.area_y +
    fishing_controller.area_height;


var half_height =
    sprite_height / 2;


if (y - half_height < area_top)
{
    y =
        area_top +
        half_height;

    direction_y = 1;
}


if (y + half_height > area_bottom)
{
    y =
        area_bottom -
        half_height;

    direction_y = -1;
}

#endregion

#endregion