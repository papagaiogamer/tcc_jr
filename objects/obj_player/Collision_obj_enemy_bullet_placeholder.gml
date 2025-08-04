// --- Lógica de Colisão com Bala Inimiga ---
if (!is_invulnerable) // Apenas sofre dano se NÃO estiver invulnerável
{
    hp -= other.damage; // CORREÇÃO: Usa 'other.damage' que é a variável da bala inimiga

    // Ativa o efeito de dano (piscar) e a invencibilidade
    image_alpha = 0.5; // Torna o jogador semi-transparente
    is_invulnerable = true; // Define o jogador como invulnerável
    alarm[1] = invulnerability_duration; // Inicia o alarme para o fim da invencibilidade

    // Opcional: Tocar som de dano
    // audio_play_sound(snd_player_hit, 1, false);
}

instance_destroy(other); // Destrói a bala inimiga após a colisão (sempre, mesmo se invulnerável)