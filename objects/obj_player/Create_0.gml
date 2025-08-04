// --- Variáveis de Movimentação ---
hsp = 0; // Velocidade horizontal atual (horizontal speed)
vsp = 0; // Velocidade vertical atual (vertical speed)

grav = 0.3; // Gravidade (quanto maior, mais rápido o jogador cai)
jump_speed = -7; // Força do pulo (negativo para ir para cima)
move_speed = 3; // Velocidade de caminhada do jogador

// --- Posição Inicial do Jogador ---
// Armazena a posição onde o jogador foi criado na Room
start_x = x; // 'x' e 'y' aqui se referem à posição da instância no momento da criação
start_y = y;

// --- Variáveis de Combate ---
can_shoot = true; // Booleana para controlar o tempo entre tiros
shoot_cooldown = 15; // Tempo de espera entre tiros (em frames. 60 frames = 1 segundo)
alarm[0] = -1; // Usaremos o Alarm[0] para o cooldown do tiro
 // Pontos de vida do jogador

// --- Inicializa a direção do sprite ---
image_xscale = 1;
// --- Variáveis Globais de Jogo (ideal para pontuação e vidas) ---
global.score = 0; // Inicializa a pontuação do jogador
global.lives = 3; // Opcional: Adicionar um sistema de vidas para o jogador
// --- Variáveis de Vida e Invencibilidade ---
hp = 100; // Pontos de vida do jogador
invulnerability_duration = 50; // Duração da invencibilidade em frames (30 frames = 0.5 segundos)
is_invulnerable = false; // Flag para controlar se o jogador está invulnerável
alarm[1] = -1; // Alarme para controlar o fim da invencibilidade
// Garante que o jogador começa virado para a direita
// --- Variáveis de Arma ---
current_weapon = "normal"; // Começa com a arma normal
ammo_count = 0; // Começa sem munição para armas especiais

// ... (resto do código)