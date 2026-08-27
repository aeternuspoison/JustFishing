#region Verificar controlador

if (!instance_exists(fishing_controller))
{
    exit;
}

#endregion


#region Área de pesca

var area_top =
    fishing_controller.area_y;

var area_bottom =
    fishing_controller.area_y +
    fishing_controller.area_height;

#endregion


#region Temporizador

move_timer--;

if (move_timer <= 0)
{
    // Escolhe aleatoriamente
    // entre subir e descer

    speed_y = choose(-1, 1);


    // Pequena variação na velocidade

    move_speed =
        random_range(0.7, 1.5);


    // Tempo aleatório até decidir novamente

    move_timer =
        irandom_range(
            move_time_min,
            move_time_max
        );
}

#endregion


#region Movimento

y +=
    speed_y *
    move_speed;

#endregion


#region Limites

var half_height =
    sprite_height / 2;


if (y - half_height < area_top)
{
    y =
        area_top +
        half_height;
}


if (y + half_height > area_bottom)
{
    y =
        area_bottom -
        half_height;
}

#endregion