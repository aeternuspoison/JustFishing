#region Área de pesca

area_width = 32;
area_height = 150;

area_x = room_width - 40;
area_y = (room_height - area_height) / 2;

#endregion


#region Barra do jogador

bar_width = 32;
bar_height = 32;

bar_x = area_x;

bar_y =
    area_y +
    (area_height - bar_height) / 2;

#endregion


#region Movimento

bar_speed = 0;

gravity = 0.22;
lift = 0.35;

max_speed = 4;

#endregion


#region Captura

capture = 50;
capture_max = 100;

capture_speed = 0.30;
lose_speed = 0.80;

difficulty = 2;

difficulty_color =
    make_color_rgb(230, 190, 50);

#endregion


#region Estado

fishing_finished = false;
fish_caught = false;

// Começa pausado
fishing_started = false;

#endregion


#region Peixe capturado

caught_sprite = -1;
caught_image = 0;

#endregion


#region Criar peixe

fish = instance_create_layer(
    area_x + area_width / 2,
    area_y + area_height / 2,
    "Instances",
    obj_fish
);

fish.fishing_controller = id;

#endregion


#region Dificuldade do peixe

if (instance_exists(fish))
{
    difficulty = fish.difficulty;

  switch (difficulty)
    {
        case 1:
            capture_speed = 0.45;
            lose_speed = 0.55;

            difficulty_color =
                make_color_rgb(80, 190, 90);
            break;

        case 2:
            capture_speed = 0.30;
            lose_speed = 0.80;

            difficulty_color =
                make_color_rgb(230, 190, 50);
            break;

        case 3:
            capture_speed = 0.25;
            lose_speed = 1.10;
            difficulty_color =
                make_color_rgb(220, 70, 70);
            break;
    }
}

#endregion


#region Botões

button_width = 110;
button_height = 20;

close_width = 55;
close_height = 20;

#endregion