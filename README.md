Time elapsed: ~23.1h

![required screenshot](assets/images/screenshot.png)

# Features
custom splash screen
you can jump onto the edge of a block and jump again due to the collisions of the player.
you have 3 lives, when you die you lose 3 points in exchange for another 3 lives, the aim of the game is to accumlate as many points as possible
you can collect salt shakers to gain points.


# Description
You're an egg who gained conciousnes from a failed crack, now you must escape the baker's house whilst being cautious of the rats, and any other dangers along your way.
WASD and arrow keys to move

# How i built the game
- Art: all art was drawn by hand in libresprite, and animations were made by creating multiple seperate animation frames, then adding them to a single sprite with layers, and exporting spritesheet through libresprite
- Sounds: all sounds are from copyright-free sources on google
- Splash screen: made the node fade in using changing the alpha property of the modulate property of the control node (splash), then changed position and rotation of the egg at different keframes
- Enemy patrol ai: the rat scene has a timer node which lasts 3.5s and then changes direction, pretty simple as the only physics calculation is sending a signal when the player touches the rat
- Player: used default movement script from godot, but checked changed direction of the player based on whether the direction is positive or negative 1.
- Moving platform: used animation player to animate moving keyframes for both the sprite and the collision shape
- Font: google font (pixelify sans)

# Ai use
None 

# credits
All artwork by me
all sounds are copyright-free, no ai
