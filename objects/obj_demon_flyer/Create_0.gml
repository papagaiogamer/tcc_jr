// --- Variáveis de Movimentação e Física (Ajustadas para Voar) ---
hsp = 0; 
vsp = 0;

// Gravidade não é mais necessária para um inimigo voador
// grav = 0.3; // Comente ou remova

move_speed = 1.5; // Velocidade de voo (ajuste conforme desejar)

// Para um movimento de patrulha horizontal simples
direction_h = 1; // 1 para direita, -1 para esquerda

// Altura máxima e mínima para patrulha vertical (opcional, para um voo mais dinâmico)
start_y = y; // Salva a posição Y inicial para patrulha vertical
flight_range_y = 30; // Distância vertical que ele flutua para cima e para baixo
flight_speed_y = 0.02; // Velocidade da flutuação vertical (um valor pequeno para suavidade)

// --- Variáveis de Combate ---
hp = 40; // Menos vida que o inimigo rastejante, mais fácil de abater
can_shoot = true; // Este inimigo ATIRA
shoot_cooldown = 90; // Atira a cada 1.5 segundos (90 frames)
alarm[0] = -1;