// Garante que temos a fonte criada na etapa anterior (fnt_game_text)
draw_set_font(fnt_game_text); 
draw_set_halign(fa_center); // Centraliza o texto horizontalmente
draw_set_valign(fa_middle); // Centraliza o texto verticalmente
draw_set_colour(c_white); // Cor do texto

// Desenha o título do jogo
draw_text(room_width / 2, room_height / 2 - 50, "METAL SLUG MINI");

// Desenha a opção de iniciar
draw_text(room_width / 2, room_height / 2 + 50, "Pressione ESPACO para Iniciar");