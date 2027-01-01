package cmattyy.lighterup;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	var grass:FlxSprite;

	override public function create()
	{
		super.create();

		add(grass = new FlxSprite().loadGraphic('assets/environment/grass.png'));
		grass.screenCenter();
		grass.y = FlxG.height - grass.height * 16;
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
