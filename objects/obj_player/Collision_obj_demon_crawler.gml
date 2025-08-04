// --- Lógica de Colisão com Demônio Rastejante (Ataque de Contato) ---
if (!is_invulnerable) // Apenas sofre dano se NÃO estiver invulnerável
{
    hp -= other.contact_damage; // Diminui a vida do jogador

    // Ativa o efeito de dano (piscar) e a invencibilidade
    image_alpha = 0.5;
    is_invulnerable = true;
    alarm[1] = invulnerability_duration; // Inicia o alarme para o fim da invencibilidade

    // Opcional: Tocar som de dano
    // audio_play_sound(snd_player_hit, 1, false);
}