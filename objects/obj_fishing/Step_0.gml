#region Resultado

if (fishing_finished)
{
    var gui_width =
        display_get_gui_width();

    var gui_height =
        display_get_gui_height();


    #region Janela

    var window_width = 140;
    var window_height = 130;

    var window_x =
        (gui_width - window_width) / 2;

    var window_y =
        (gui_height - window_height) / 2;

    #endregion


    #region Mouse GUI

    var mouse_gui_x =
        device_mouse_x_to_gui(0);

    var mouse_gui_y =
        device_mouse_y_to_gui(0);

    #endregion


    #region Botão Pescar Novamente

    var button_text =
        "PESCAR NOVAMENTE";

    var button_padding = 8;

    var button_width =
        string_width(button_text) +
        button_padding * 2;

    var button_height = 22;

    var button_x =
        (gui_width - button_width) / 2;

    var button_y =
        window_y + 80;


    var mouse_over_button =
        mouse_gui_x >= button_x &&
        mouse_gui_x <= button_x + button_width &&
        mouse_gui_y >= button_y &&
        mouse_gui_y <= button_y + button_height;


    if (mouse_over_button)
    {
        if (mouse_check_button_pressed(mb_left))
        {
            room_restart();
        }
    }

    #endregion


    #region Botão Fechar

    var close_text =
        "FECHAR";

    var close_padding = 8;

    var close_width =
        string_width(close_text) +
        close_padding * 2;

    var close_height = 22;

    var close_x =
        (gui_width - close_width) / 2;

    var close_y =
        button_y +
        button_height +
        8;


    var mouse_over_close =
        mouse_gui_x >= close_x &&
        mouse_gui_x <= close_x + close_width &&
        mouse_gui_y >= close_y &&
        mouse_gui_y <= close_y + close_height;


    if (mouse_over_close)
    {
        if (mouse_check_button_pressed(mb_left))
        {
            fishing_finished = false;
        }
    }

    #endregion


    exit;
}

#endregion


#region Iniciar pesca

if (!fishing_started)
{
    if (mouse_check_button_pressed(mb_left))
    {
        fishing_started = true;
    }

    exit;
}

#endregion


#region Delta Time

var dt =
    delta_time / 1000000 * 60;

#endregion


#region Controle

var input = false;

if (keyboard_check(vk_space))
{
    input = true;
}

if (mouse_check_button(mb_left))
{
    input = true;
}

#endregion


#region Movimento da barra

if (input)
{
    bar_speed -= lift * dt;
}
else
{
    bar_speed += gravity * dt;
}


bar_speed = clamp(
    bar_speed,
    -max_speed,
    max_speed
);


bar_y += bar_speed * dt;

#endregion


#region Limites

if (bar_y < area_y)
{
    bar_y = area_y;
    bar_speed = 0;
}


if (bar_y + bar_height > area_y + area_height)
{
    bar_y =
        area_y +
        area_height -
        bar_height;

    bar_speed = 0;
}

#endregion


#region Verificar peixe

if (instance_exists(fish))
{
    var fish_top =
        fish.y -
        fish.sprite_height / 2;

    var fish_bottom =
        fish.y +
        fish.sprite_height / 2;


    var bar_top =
        bar_y;

    var bar_bottom =
        bar_y + bar_height;


    var fish_inside =
        bar_bottom >= fish_top &&
        bar_top <= fish_bottom;


    if (fish_inside)
    {
        capture +=
            capture_speed * dt;
    }
    else
    {
        capture -=
            lose_speed * dt;
    }
}

#endregion


#region Limitar captura

capture = clamp(
    capture,
    0,
    capture_max
);

#endregion


#region Vitória

if (capture >= capture_max)
{
    capture = capture_max;

    fishing_finished = true;
    fish_caught = true;


    if (instance_exists(fish))
    {
        caught_sprite =
            fish.sprite_index;

        caught_image =
            fish.image_index;

        instance_destroy(fish);
    }
}

#endregion


#region Derrota

if (capture <= 0)
{
    capture = 0;

    fishing_finished = true;
    fish_caught = false;


    if (instance_exists(fish))
    {
        instance_destroy(fish);
    }
}

#endregion