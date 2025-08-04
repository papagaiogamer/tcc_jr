// --- Variáveis de Movimentação e Física ---
hsp = 0; 
vsp = 0;

grav = 0.3; 
move_speed = 0.5; // Mais lento que o inimigo padrão

direction_h = 1; 

// --- Variáveis de Combate ---
hp = 80; // Mais vida que o inimigo padrão
can_shoot = false; // Este inimigo NÃO atira (simplificamos para ele apenas rastejar)
// shoot_cooldown = 60; // Não precisamos se can_shoot for false
// alarm[0] = -1; // Não precisamos do alarme se não atira
// ... (variáveis de movimento e HP existentes)

// --- Variáveis de Ataque de Colisão ---
contact_damage = 10; // Dano que o demônio rastejante causa ao jogador por contato
can_deal_contact_damage = true; // Booleana para controlar o cooldown do dano
contact_damage_cooldown = 30; // Cooldown em frames (0.5 segundos)

// ... (outras variáveis existentes, como can_shoot = false)