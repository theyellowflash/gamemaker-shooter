// Draw
draw_sprite_ext(playerSprite, 0, x + -40, y + 100, 1, 1, 0, $FFFFFFFF & $ffffff, ($FFFFFFFF >> 24) / $ff);

draw_sprite_ext(princessSprite, 0, x + 40, y + 100, -1, 1, 0, $FFFFFFFF & $ffffff, ($FFFFFFFF >> 24) / $ff);

// Draw GUI
draw_text(x + -30, y + 0, string("You are my hero!! Thank you ") + "");
