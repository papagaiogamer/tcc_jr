// --- Variáveis de Movimentação e Física ---
hsp = 0; // Velocidade horizontal atual
vsp = 0; // Velocidade vertical atual

grav = 0.3; // Gravidade (igual ao jogador para consistência, se o inimigo não voar)
move_speed = 1; // Velocidade de caminhada do inimigo

// Para um movimento simples de ida e volta
direction_h = 1; // 1 para direita, -1 para esquerda. Inicialmente vai para a direita.

// --- Variáveis de Combate ---
hp = 50; // Pontos de vida do inimigo
can_shoot = true;
shoot_cooldown = 60; // Inimigo atira a cada 1 segundo (60 frames)
alarm[0] = -1;