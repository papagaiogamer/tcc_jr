// --- 1. Movimento da Bala ---
// O movimento já é tratado pelas variáveis built-in 'speed' e 'direction'
// que serão definidas quando o inimigo criar esta bala.
x += hspeed; // hspeed e vspeed são calculadas automaticamente pelo GML a partir de speed e direction
y += vspeed;

// --- 2. Colisão com o Jogador (obj_player) ---
if (place_meeting(x, y, obj_player))
{
    // Se a bala colidir com o jogador, o jogador sofre dano
    with (instance_place(x, y, obj_player))
    {
        hp -= other.damage; // 'other' aqui se refere à bala inimiga
    }
    instance_destroy(); // Destrói a bala inimiga após a colisão
}

// --- 3. Colisão com Bloqueios (obj_block) ---
if (place_meeting(x, y, obj_block))
{
    instance_destroy(); // Destrói a bala se colidir com uma parede ou chão
}