// --- 1. Movimentação Horizontal (Patrulha) ---
hsp = move_speed * direction_h; // Define a velocidade horizontal

// --- 2. Movimentação Vertical (Flutuação) ---
// Usa a função seno para criar um movimento suave de flutuação para cima e para baixo
y = start_y + sin(current_time * flight_speed_y) * flight_range_y;

// --- 3. Lógica para Virar o Inimigo (Patrulha) ---
// Este inimigo voador simplesmente vira quando atinge a borda da room ou uma parede invisível
// Para simplicidade, vamos fazê-lo virar ao atingir as bordas da Room visível.
// Ou você pode colocar obj_block invisíveis para delimitar seu voo.

// Se ele for além da borda direita ou esquerda da room
if (x + hsp > room_width || x + hsp < 0)
{
    direction_h *= -1; // Inverte a direção horizontal
}

// Se você preferir que ele vire ao atingir um obj_block (como uma parede invisível):
/*
if (place_meeting(x + hsp, y, obj_block))
{
    direction_h *= -1; // Inverte a direção
}
*/

// --- 4. Aplica Movimento ---
x += hsp; // Aplica o movimento horizontal

// --- 5. Verificação de Vida (Mantida) ---
if (hp <= 0)
{
    global.score += 100; 
    instance_create_layer(x, y, "Instances", obj_explosion_placeholder);
     // Se você adicionou o som
    instance_destroy();
    show_debug_message("Demônio Voador Destruído! Pontos: " + string(global.score));
}

// --- 6. Tiro do Inimigo (Mantido, mas ajustado para atirar de uma forma mais apropriada) ---
if (can_shoot)
{
    if (instance_exists(obj_player))
    {
        var _dir_to_player = point_direction(x, y, obj_player.x, obj_player.y);
        var _enemy_bullet_inst = instance_create_layer(x, y, "Instances", obj_enemy_bullet_placeholder);
        _enemy_bullet_inst.direction = _dir_to_player;
        _enemy_bullet_inst.speed = _enemy_bullet_inst.speed; 

        can_shoot = false;
        alarm[0] = shoot_cooldown;
    }
}

// --- 7. Animação de Sprites (Mantida) ---
image_xscale = direction_h;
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