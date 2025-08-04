// Garante que temos a fonte criada (fnt_game_text)
draw_set_font(fnt_game_text); 

// Desenha a Vida do Jogador (se ele existir)
if (instance_exists(obj_player))
{
    draw_set_halign(fa_left); // Alinhamento horizontal: esquerda
    draw_set_valign(fa_top);  // Alinhamento vertical: topo
    draw_set_colour(c_white); // Cor do texto: branco

    draw_text(10, 10, "VIDA: " + string(obj_player.hp));
	if (obj_player.current_weapon != "normal")
    {
        draw_set_halign(fa_left); // Alinhamento à esquerda
        draw_set_valign(fa_top);
        draw_text(10, 40, "MUNICAO: " + string(obj_player.ammo_count));
    }
}

// --- Desenha a Pontuação ---
draw_set_halign(fa_right);
draw_set_valign(fa_top);// Alinhamento horizontal: direita (para o canto direito)
draw_text(room_width / 2, 10, "PONTOS: " + string(global.score));

// --- Desenha as Vidas ---
draw_set_halign(fa_right); // Alinhamento horizontal: direita
draw_text(room_width/2, 40, "VIDAS: " + string(global.lives)); // Posiciona abaixo da pontuação