if (instance_exists(other))
{
    // Mude o tipo de arma do jogador
    other.current_weapon = "heavy_machinegun";
    // Dê a munição ao jogador
    other.ammo_count = ammo_amount;
    // Destrói o power-up
    instance_destroy();
}