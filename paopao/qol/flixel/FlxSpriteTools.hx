package paopao.qol.flixel;

import flixel.FlxSprite;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

class FlxSpriteTools {
	public static inline function fadeIn(spr:FlxSprite, dur:Float, ?ease:Float->Float):FlxTween {
		spr.alpha = 0;
		return FlxTween.tween(spr, {alpha: 1}, dur, {ease: ease ?? FlxEase.linear});
	}

	public static inline function fadeOut(spr:FlxSprite, dur:Float, ?ease:Float->Float):FlxTween
		return FlxTween.tween(spr, {alpha: 0}, dur, {ease: ease ?? FlxEase.linear});

	public static inline function popIn(spr:FlxSprite, dur:Float = 0.25):FlxTween {
		spr.scale.set(0, 0);
		return FlxTween.tween(spr.scale, {x: 1, y: 1}, dur, {ease: FlxEase.backOut});
	}

	public static inline function setAlpha(spr:FlxSprite, a:Float):FlxSprite {
		spr.alpha = clamp(a, 0, 1);
		return spr;
	}

	// Repeating pulse — good for UI "press me" hints
	public static inline function pulse(spr:FlxSprite, scale:Float = 1.1, dur:Float = 0.4):FlxTween
		return FlxTween.tween(spr.scale, {x: scale, y: scale}, dur, {
			ease: FlxEase.sineInOut,
			type: FlxTweenType.PINGPONG
		});

	// Color flash — hit flash, pickups, etc.
	public static function flash(spr:FlxSprite, color:FlxColor = FlxColor.WHITE, dur:Float = 0.1):Void {
		spr.color = color;
		FlxTween.color(spr, dur, color, FlxColor.WHITE, {
			onComplete: _ -> spr.color = FlxColor.WHITE
		});
	}

	/** Shake sprite by randomly offsetting its position each frame for dur seconds */
	public static function shake(spr:FlxSprite, intensity:Float = 4, dur:Float = 1):FlxTween {
		var ox = spr.x, oy = spr.y;
		return FlxTween.num(0, 1, dur, {
			onUpdate: _ -> {
				spr.x = ox + randomRange(-intensity, intensity);
				spr.y = oy + randomRange(-intensity, intensity);
			},
			onComplete: _ -> {
				spr.x = ox;
				spr.y = oy;
			}
		});
	}

	/** Gentle vertical bob loop — idle animations, floating icons */
	public static inline function bob(spr:FlxSprite, amount:Float = 4, dur:Float = 1.0):FlxTween
		return FlxTween.tween(spr, {y: spr.y - amount}, dur, {
			ease: FlxEase.sineInOut,
			type: FlxTweenType.PINGPONG
		});

	/** Squash-and-stretch hit impact — squash wide then spring back */
	public static function squash(spr:FlxSprite, dur:Float = 0.2):FlxTween {
		spr.scale.set(1.4, 0.6);
		return FlxTween.tween(spr.scale, {x: 1, y: 1}, dur, {ease: FlxEase.elasticOut});
	}

	/** Reset scale and alpha to defaults */
	public static inline function resetTransform(spr:FlxSprite):FlxSprite {
		spr.scale.set(1, 1);
		spr.alpha = 1;
		spr.color = FlxColor.WHITE;
		return spr;
	}
}
