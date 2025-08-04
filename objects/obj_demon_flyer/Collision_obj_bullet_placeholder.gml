// Recebe dano da bala do jogador
hp -= other.damage; // 'other' se refere ao obj_bullet_placeholder

instance_destroy(other); // Destrói a bala do jogador após a colisão

// Opcional: Tocar som de hit, piscar o inimigo, etc.
// audio_play_sound(snd_enemy_hit, 1, false);