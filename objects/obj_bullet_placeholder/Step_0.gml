// --- 1. Movimento da Bala ---
// A direção da bala é definida na criação (pelo jogador)
// E a velocidade é definida aqui.
// O 'direction' é uma variável built-in do GML.
// Quando 'obj_player' cria a bala, ele deve definir 'other.direction = image_xscale * 90'
// ou simplesmente 'other.hspeed = speed * image_xscale;'
// Para simplificar, vamos fazer a bala se mover na direção 'image_xscale' do jogador
// que será 1 (direita) ou -1 (esquerda)
// --- 1. Movimento da Bala ---
x += hspeed; // Agora a bala se move usando seu hspeed (definido na criação)

// ... (restante do código de colisão permanece o mesmo)
// Para que a bala pegue a direção do jogador,
// o jogador deve passar a direção para a bala.
// Vamos ajustar o código do obj_player para isso depois.
// Por enquanto, vamos assumir que a bala tem uma 'direction_h' (horizontal)
// que foi definida na sua criação.

 // Move a bala horizontalmente

// --- 2. Colisão com Inimigos (obj_enemy_placeholder) ---
// Colidindo com o inimigo
if (place_meeting(x, y, obj_enemy_placeholder))
{
    // Se a bala colidir com um inimigo, o inimigo sofre dano
    with (instance_place(x, y, obj_enemy_placeholder))
    {
        hp -= other.damage; // 'other' aqui se refere à bala (obj_bullet_placeholder)
    }
    instance_destroy(); // Destrói a bala após a colisão
}

// --- 3. Colisão com Bloqueios (obj_block) ---
// Colidindo com um bloco (parede, chão)
if (place_meeting(x, y, obj_block))
{
    instance_destroy(); // Destrói a bala
}