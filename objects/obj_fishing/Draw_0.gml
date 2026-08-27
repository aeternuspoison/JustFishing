#region Cores

var black = c_black;
var white = c_white;

var guide_color =
    make_color_rgb(45, 45, 45);

#endregion


#region Pesca pausada

if (!fishing_started && !fishing_finished)
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_white);

    draw_text(
        room_width / 2,
        room_height / 2,
        "" //deixando o jogo pausado antes iniciar
    );

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

#endregion


#region Área de pesca

draw_set_alpha(1);

draw_set_color(black);

draw_rectangle(
    area_x,
    area_y,
    area_x + area_width,
    area_y + area_height,
    true
);

#endregion


#region Guia do peixe

draw_set_color(guide_color);

draw_rectangle(
    area_x,
    area_y,
    area_x + area_width,
    area_y + area_height,
    true
);

#endregion


#region Peixe

if (instance_exists(fish))
{
    draw_sprite_ext(
        fish.sprite_index,
        fish.image_index,
        fish.x,
        fish.y,
        fish.image_xscale,
        fish.image_yscale,
        fish.image_angle,
        white,
        1
    );
}

#endregion


#region Barra do jogador

draw_set_color(white);

draw_rectangle(
    bar_x,
    bar_y,
    bar_x + bar_width,
    bar_y + bar_height,
    true
);

#endregion


#region Barra de captura

var meter_width = 6;

var meter_x =
    area_x - 12;

var meter_y =
    area_y;

var meter_height =
    area_height;


draw_set_color(guide_color);

draw_rectangle(
    meter_x,
    meter_y,
    meter_x + meter_width,
    meter_y + meter_height,
    true
);


var meter_fill =
    meter_height *
    (capture / capture_max);


draw_set_color(
    difficulty_color
);


draw_rectangle(
    meter_x,
    meter_y + meter_height - meter_fill,
    meter_x + meter_width,
    meter_y + meter_height,
    true
);

#endregion