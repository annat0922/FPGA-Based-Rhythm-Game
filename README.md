# FPGA-Based-Rhythm-Game
An interactive rhythm game developed in SystemVerilog using the DE1-SoC FPGA and a 16×16 RGB LED display, featuring pseudo-random block generation, scoring, and adjustable difficulty levels.

Dancing With Your Thumbs is a game similar to Dance Dance Revolution, where red, green, blue, and yellow blocks randomly fall down the board. There are 3 difficulty levels, easy (SW[0]), medium (SW[1]), and hard (SW[2]). The user can choose their preferred level before playing. If none of the switches are on, the default level is set to easy mode. To start the game, flip SW[9] on and off. To play, the player must press the correct button that corresponds to a specific colored block.

GAME CONTROLS:

KEY[3] = Red

KEY[2] = Green

KEY[1] = Blue

KEY[0] = Yellow


SCORING:

Hit: +2 points

Partial hit: +1 points

Miss: -2 points


To win, the player must earn 15 points. If the player presses the button when the block reaches the target position, it earns them a hit (+2 points). If they’re close, then they earn a partial hit (+1 points), and if they miss a block or press at the wrong time, it’s considered a miss (-2 points). The player’s score is shown on HEX0 and HEX1, and once the player reaches 15 points, the LED board displays the message, “WIN!” To play again, the player can flip SW[9] to restart the game. 
