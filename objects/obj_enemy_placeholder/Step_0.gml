// --- 1. Movimentação Horizontal (IA Simples) ---
hsp = move_speed * direction_h; // Define a velocidade horizontal baseada na direção

// --- 2. Gravidade ---
vsp += grav; // Aplica a gravidade à velocidade vertical

// --- 3. Lógica para Virar o Inimigo ---
// Verifica se há um bloco na direção que o inimigo está andando
// OU se não há mais chão para ele andar (bordas de plataforma)

// Ponto de verificação para a borda da plataforma:
// Um pouco para a frente do inimigo e um pouco para baixo
var check_x = x + (sprite_width / 2) * direction_h; // Metade da largura do sprite na direção do movimento
var check_y = y + (sprite_height / 2); // Mais ou menos no meio ou um pouco abaixo do sprite

// Verifica se colidiu com uma "parede" (obj_block) OU
// Se não há um obj_block abaixo na direção do movimento (fim da plataforma)
if (place_meeting(x + hsp, y, obj_block) || !place_meeting(check_x, y + 1, obj_block))
{
    direction_h *= -1; // Inverte a direção do movimento
}

// --- 4. Colisão e Movimentação Final ---
// Colisão Horizontal
if (place_meeting(x + hsp, y, obj_block))
{
    while (!place_meeting(x + sign(hsp), y, obj_block))
    {
        x += sign(hsp);
    }
    hsp = 0; // Para o movimento horizontal
}
x += hsp; // Aplica o movimento horizontal

// Colisão Vertical
if (place_meeting(x, y + vsp, obj_block))
{
    while (!place_meeting(x, y + sign(vsp), obj_block))
    {
        y += sign(vsp);
    }
    vsp = 0; // Para o movimento vertical
}
y += vsp; // Aplica o movimento vertical

// --- 5. Verificação de Vida ---
if (hp <= 0)
{
    global.score += 100; // Adiciona 100 pontos ao jogador (você pode ajustar este valor)

    instance_create_layer(x, y, "Instances", obj_explosion_placeholder);
    instance_destroy();
    show_debug_message("Inimigo Destruído! Pontos: " + string(global.score));
}

// --- 6. Tiro do Inimigo (mantido da etapa anterior) ---
if (can_shoot)
{
    if (instance_exists(obj_player))
    {
        var _dir_to_player = point_direction(x, y, obj_player.x, obj_player.y);
        var _enemy_bullet_inst = instance_create_layer(x, y-15, "Instances", obj_enemy_bullet_placeholder);
        _enemy_bullet_inst.direction = _dir_to_player;
        _enemy_bullet_inst.speed = _enemy_bullet_inst.speed; // Garante que a bala usa sua própria velocidade

        can_shoot = false;
        alarm[0] = shoot_cooldown;
    }
}

// --- 7. Animação de Sprites ---
image_xscale = direction_h; // Vira o sprite do inimigo para a direção que ele está andando