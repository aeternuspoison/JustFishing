#region Janela de resultado

if (fishing_finished)
{
    #region Dimensões

    var gui_width =
        display_get_gui_width();

    var gui_height =
        display_get_gui_height();


    var window_width = 140;
    var window_height = 130;


    var window_x =
        (gui_width - window_width) / 2;

    var window_y =
        (gui_height - window_height) / 2;

    #endregion


    #region Fundo

    draw_set_alpha(0.9);

    draw_set_color(c_black);

    draw_rectangle(
        window_x,
        window_y,
        window_x + window_width,
        window_y + window_height,
        true
    );

    draw_set_alpha(1);

    #endregion


    #region Título

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_white);


    if (fish_caught)
    {
        draw_text(
            gui_width / 2,
            window_y + 17,
            "CAPTURADO!"
        );
    }
    else
    {
        draw_text(
            gui_width / 2,
            window_y + 17,
            "O PEIXE FUGIU!"
        );
    }

    #endregion


    #region Peixe capturado

    if (fish_caught)
    {
        if (sprite_exists(caught_sprite))
        {
            draw_sprite_ext(
                caught_sprite,
                caught_image,
                gui_width / 2,
                window_y + 50,
                1.5,
                1.5,
                0,
                c_white,
                1
            );
        }
    }

    #endregion


    #region Mensagem de fuga

    if (!fish_caught)
    {
        draw_set_color(
            make_color_rgb(180, 180, 180)
        );

        draw_text(
            gui_width / 2,
            window_y + 50,
            ""
        );
    }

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
        gui_width / 2 -
        button_width / 2;

    var button_y =
        window_y + 80;


    var mouse_gui_x =
        device_mouse_x_to_gui(0);

    var mouse_gui_y =
        device_mouse_y_to_gui(0);


    var mouse_over_button =
        mouse_gui_x >= button_x &&
        mouse_gui_x <= button_x + button_width &&
        mouse_gui_y >= button_y &&
        mouse_gui_y <= button_y + button_height;


    #region Borda

    if (mouse_over_button)
    {
        draw_set_color(
            make_color_rgb(180, 180, 180)
        );
    }
    else
    {
        draw_set_color(c_white);
    }


    draw_rectangle(
        button_x,
        button_y,
        button_x + button_width,
        button_y + button_height,
        false
    );

    #endregion


    #region Texto

    draw_set_color(c_black);

    draw_text(
        gui_width / 2,
        button_y + button_height / 2,
        button_text
    );

    #endregion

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
        gui_width / 2 -
        close_width / 2;

    var close_y =
        button_y +
        button_height +
        8;


    var mouse_over_close =
        mouse_gui_x >= close_x &&
        mouse_gui_x <= close_x + close_width &&
        mouse_gui_y >= close_y &&
        mouse_gui_y <= close_y + close_height;


    #region Borda

    if (mouse_over_close)
    {
        draw_set_color(
            make_color_rgb(180, 180, 180)
        );
    }
    else
    {
        draw_set_color(c_white);
    }


    draw_rectangle(
        close_x,
        close_y,
        close_x + close_width,
        close_y + close_height,
        false
    );

    #endregion


    #region Texto

    draw_set_color(c_black);

    draw_text(
        gui_width / 2,
        close_y + close_height / 2,
        close_text
    );

    #endregion

    #endregion


    #region Restaurar

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    #endregion
}

#endregion