// --- Lógica de Colisão com o Jogador (Ataque de Contato) ---
if (can_deal_contact_damage)
{
    if (instance_exists(other)) // Garante que o jogador (other) ainda existe
    {
        // Causa dano ao jogador
        other.hp -= contact_damage;

        // Opcional: Tocar um som de dano no jogador (se você tiver um snd_player_hit)
        // audio_play_sound(snd_player_hit, 1, false);

        // Ativa o cooldown para evitar dano repetido instantaneamente
        can_deal_contact_damage = false;
        alarm[1] = contact_damage_cooldown; // Usaremos Alarm 1 para o cooldown de dano de contato
    }
}