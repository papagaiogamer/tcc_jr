// --- 1. Entrada do Usuário e Movimentação Horizontal ---
var move_input = keyboard_check(vk_right) - keyboard_check(vk_left);
hsp = move_input * move_speed;

// --- 2. Gravidade ---
vsp += grav; // Aplica a gravidade à velocidade vertical

// --- 3. Pulo ---
if (keyboard_check_pressed(vk_space)) // Verifica se a barra de espaço foi pressionada
{
    // Precisamos verificar se o jogador está no chão antes de pular
    // image_xscale é a direção do sprite (1 ou -1)
    // Isso é crucial para verificar colisões de forma precisa
    if (place_meeting(x, y + 1, obj_block)) // Verifica se há um obj_block 1 pixel abaixo
    {
        vsp = jump_speed; // Aplica a força do pulo
    }
}

// --- 4. Tiro ---

if (keyboard_check(ord("X")))
{
    if (can_shoot)
    {
        var _bullet_dir = 0; // Direção padrão (direita ou esquerda)
        var _bullet_offset_y = 0;
		var _bullet_obj;
        var _cooldown;
		if (current_weapon == "heavy_machinegun" && ammo_count > 0)
        {
            _bullet_obj = obj_heavy_bullet;
            _cooldown = 5; // A metralhadora atira mais rápido
            ammo_count--; // Gasta 1 de munição
        }
        else // Se não tiver arma especial ou a munição acabar, usa a normal
        {
            _bullet_obj = obj_bullet_placeholder;
            _cooldown = shoot_cooldown; // Usa o cooldown normal
            if (current_weapon != "normal") { // Se a munição da arma especial acabou...
                current_weapon = "normal"; // Volta para a arma normal
            }
        }

		// Offset vertical para a posição da bala

        // Verifica se está segurando a tecla "para cima" (W)
        if (keyboard_check(vk_up))
        {
            _bullet_dir = 90; // Atirar para cima
            _bullet_offset_y = -30; // Ajusta a posição Y da bala para sair de cima do jogador

            // Atirar diagonalmente para cima (esquerda/direita)
            if (image_xscale == 1) // Virado para a direita
            {
                _bullet_dir = 45; // Diagonal para cima e direita
            }
            else // Virado para a esquerda
            {
                _bullet_dir = 135; // Diagonal para cima e esquerda
            }
        }
        // Verifica se está segurando a tecla "para baixo" (S)
        else if (keyboard_check(vk_down))
        {
            _bullet_dir = 270; // Atirar para baixo
            _bullet_offset_y = 30; // Ajusta a posição Y da bala para sair de baixo do jogador

            // Atirar diagonalmente para baixo (esquerda/direita)
            if (image_xscale == 1) // Virado para a direita
            {
                _bullet_dir = 315; // Diagonal para baixo e direita
            }
            else // Virado para a esquerda
            {
                _bullet_dir = 225; // Diagonal para baixo e esquerda
            }
        }
        else // Se não está segurando para cima ou para baixo, atira reto
        {
            if (image_xscale == 1) // Virado para a direita
            {
                _bullet_dir = 0; // Reto para a direita
            }
            else // Virado para a esquerda
            {
                _bullet_dir = 180; // Reto para a esquerda
            }
        }

        // Cria a bala
        var _bullet_inst = instance_create_layer(x + (20 * image_xscale), (y-15) + _bullet_offset_y, "Instances", obj_bullet_placeholder);
        _bullet_inst.direction = _bullet_dir; // Define a direção da bala
        _bullet_inst.speed = _bullet_inst.speed; // Garante que a bala usa sua própria velocidade
        _bullet_inst.image_angle = _bullet_dir; // Rota o sprite da bala para a direção do tiro

        // Opcional: tocar som de tiro
        // audio_play_sound(snd_shoot, 1, false); 

        can_shoot = false;
        alarm[0] = _cooldown;
    }
}

// --- 5. Animação de Sprites (Minimalista) ---
// Mesmo com blocos, podemos simular direção.
// --- 5. Animação de Sprites (Ajuste para garantir image_xscale correto) ---
// 'move_input' é 1, -1 ou 0.
if (move_input != 0) // Apenas atualiza a direção se houver entrada de movimento real
{
    image_xscale = sign(move_input); // Vira o sprite para a direção do input
}
// Se move_input for 0 (jogador parado), image_xscale mantém seu último valor (1 ou -1),
// o que é o comportamento desejado.

// --- 6. Colisão e Movimentação Final ---
// Colisão Horizontal
if (place_meeting(x + hsp, y, obj_block)) // Se for colidir horizontalmente com um bloco
{
    while (!place_meeting(x + sign(hsp), y, obj_block)) // Move pixel por pixel até a colisão
    {
        x += sign(hsp);
    }
    hsp = 0; // Para o movimento horizontal
}
x += hsp; // Aplica o movimento horizontal

// Colisão Vertical
if (place_meeting(x, y + vsp, obj_block)) // Se for colidir verticalmente com um bloco
{
    while (!place_meeting(x, y + sign(vsp), obj_block)) // Move pixel por pixel até a colisão
    {
        y += sign(vsp);
    }
    vsp = 0; // Para o movimento vertical
}
y += vsp; // Aplica o movimento vertical


// --- 7. Morte do Jogador e Sistema de Vidas ---
if (hp <= 0)
{
    global.lives -= 1; // Decrementa uma vida

    if (global.lives <= 0) // Se as vidas acabaram, é Game Over
    {
        show_debug_message("Game Over! Sem Vidas Restantes.");
        room_goto(rm_game_over); // Vai para a tela de Game Over
    }
    else // Se ainda há vidas, reinicia o jogador na fase
    {
        show_debug_message("Jogador Perdeu uma Vida. Vidas Restantes: " + string(global.lives));

        // Reinicia a vida do jogador
        hp = 100; 

        // Recoloca o jogador na posição inicial salva
        x = start_x; 
        y = start_y;

        // Opcional: Remover todos os inimigos existentes para um "reset" limpo da fase
        with (obj_enemy_placeholder)
        {
            instance_destroy();
        }
        // Opcional: Recriar inimigos (se eles foram destruídos e você quer que reapareçam)
        // Isso geralmente requer um sistema de gerenciamento de inimigos que os cria novamente.
        // Se você quer que todos os inimigos e pickups voltem ao estado inicial da room, use room_restart().
        // Mas, lembre-se que room_restart() vai reiniciar *todas* as variáveis não persistentes,
        // incluindo os inimigos que você arrastou para a Room.
        // Cuidado: room_restart() reiniciaria global.score e global.lives se o obj_hud não fosse persistente.
        // Como obj_hud É persistente, global.score e global.lives não seriam zerados por room_restart().
        // Se você quer um "reset" completo da fase, incluindo todos os inimigos e pickups,
        // e quer manter score/lives, room_restart() é a melhor opção,
        // desde que obj_hud seja o único objeto persistente controlando score/lives.
    }
}