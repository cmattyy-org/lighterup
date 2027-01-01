package cmattyy.lighterup;

import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	var grass:FlxSprite;

	var flier:FlxSprite;

	var flierProperties = {
		level: 1,
		oxygenRequired: true,
		vThrust: 10.0,
		lerp: 0.04,
	};
	var flierTargets = {
		yVel: 0.0,
	};

	var flierGroundY:Float;
	var flierHighestY:Float;

	var flierGroundYDifference(get, never):Float;

	function get_flierGroundYDifference():Float
		return Math.round(flierGroundY - flier.y);

	var timer:FlxText;
	var startingTime:Date;

	var flying = false;

	var shop:FlxSprite;

	override public function create()
	{
		super.create();

		add(grass = new FlxSprite().loadGraphic('assets/environment/grass.png'));
		grass.screenCenter();
		grass.y = FlxG.height - grass.height * 16;

		add(flier = new FlxSprite().loadGraphic('assets/fliers/hotballoon.png'));
		flier.screenCenter();
		flier.y = grass.y - flier.height + 1;

		FlxG.camera.follow(flier);

		add(timer = new FlxText(0, 0, FlxG.width, '0s\nScore: 0 / $flierHighestY\nLevel: ${flierProperties.level}'));
		timer.scrollFactor.set();
		timer.y = timer.size;
		timer.alignment = CENTER;

		add(shop = new FlxSprite().loadGraphic('assets/ui/shop.png'));
		shop.screenCenter(Y);
		shop.scrollFactor.set();

		flierGroundY = flier.y;
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (!flying && FlxG.keys.justPressed.SPACE)
			beginFlight();

		if (!flying && FlxG.mouse.justPressed && FlxG.mouse.overlaps(shop))
			upgrade();

		if (flying)
			flightUpdate();
	}

	function beginFlight()
	{
		startingTime = Date.now();

		flierTargets.yVel = flierProperties.vThrust;
		flier.velocity.y = -flierTargets.yVel;

		flying = true;
	}

	function flightUpdate()
	{
		flierTargets.yVel -= flierProperties.lerp;
		flier.velocity.y = FlxMath.lerp(flier.velocity.y, -flierTargets.yVel, flierProperties.lerp);

		if (flierGroundYDifference > flierHighestY)
			flierHighestY = flierGroundYDifference;

		timer.text = '${(Date.now().getTime() - startingTime.getTime()) / 1000}s';
		timer.text += '\nScore: $flierGroundYDifference / $flierHighestY';
		timer.text += '\nLevel: ${flierProperties.level}';

		if (flierTargets.yVel <= 0 && flier.y >= flierGroundY)
		{
			flying = false;
			flier.velocity.y = 0;
			flier.y = flierGroundY;
		}
	}

	function upgrade()
	{
		if (flierProperties.level == 1)
			flierProperties = {
				level: 2,
				oxygenRequired: true,
				vThrust: 20.0,
				lerp: 0.06,
			}
	}
}
