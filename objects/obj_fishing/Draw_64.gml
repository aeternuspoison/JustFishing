#region Janela de resultado

if (fishing_finished)
{
var window_width = 140;
var window_height = 130;

var window_x =
    (room_width - window_width) / 2;

var window_y =
    (room_height - window_height) / 2;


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
        room_width / 2,
        window_y + 17,
        "CAPTURADO!"
    );
}
else
{
    draw_text(
        room_width / 2,
        window_y + 17,
        "O PEIXE FUGIU!"
    );
}

#endregion


#region Peixe

if (fish_caught)
{
    if (sprite_exists(caught_sprite))
    {
        draw_sprite_ext(
            caught_sprite,
            caught_image,
            room_width / 2,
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


#region Mensagem

if (!fish_caught)
{
    draw_set_color(
        make_color_rgb(180, 180, 180)
    );

    draw_text(
        room_width / 2,
        window_y + 50,
        ""
    );
}

#endregion


#region Botão Pescar Novamente

var button_text = "PESCAR NOVAMENTE";

var button_padding = 8;

var button_width =
string_width(button_text) +
button_padding * 2;

var button_height = 22;

var button_x =
room_width / 2 -
button_width / 2;

var button_y =
window_y + 80;


var mouse_over_button =
mouse_x >= button_x &&
mouse_x <= button_x + button_width &&
mouse_y >= button_y &&
mouse_y <= button_y + button_height;


#region Borda

draw_set_color(
mouse_over_button
? make_color_rgb(180, 180, 180)
: c_white
);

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

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(
room_width / 2,
button_y + button_height / 2,
button_text
);

#endregion

#endregion

#region Fechar

var close_text = "FECHAR";

var close_padding = 8;

var close_width =
string_width(close_text) +
close_padding * 2;

var close_height = 22;

var close_x =
room_width / 2 -
close_width / 2;

var close_y =
button_y + button_height + 8;


var mouse_over_close =
mouse_x >= close_x &&
mouse_x <= close_x + close_width &&
mouse_y >= close_y &&
mouse_y <= close_y + close_height;


#region Borda

draw_set_color(
mouse_over_close
? make_color_rgb(180, 180, 180)
: c_white
);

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
room_width / 2,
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