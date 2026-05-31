package paopao.qol.flixel;

import flixel.util.FlxColor;

import paopao.qol.haxe.FloatTools;

class FlxColorTools {
	public static function lerpColor(a:FlxColor, b:FlxColor, t:Float):FlxColor
		return FlxColor.fromRGBFloat(FloatTools.lerp(a.redFloat, b.redFloat, t), FloatTools.lerp(a.greenFloat, b.greenFloat, t), FloatTools.lerp(a.blueFloat, b.blueFloat, t),
			FloatTools.lerp(a.alphaFloat, b.alphaFloat, t));

	public static inline function withAlpha(color:FlxColor, alpha:Float):FlxColor {
		color.alphaFloat = clamp(alpha, 0, 1);
		return color;
	}

	public static inline function withBrightness(color:FlxColor, factor:Float):FlxColor
		return FlxColor.fromRGBFloat(clamp(color.redFloat * factor, 0, 1), clamp(color.greenFloat * factor, 0, 1), clamp(color.blueFloat * factor, 0, 1),
			color.alphaFloat);

	/** Invert RGB channels, keep alpha */
	public static inline function invert(color:FlxColor):FlxColor
		return FlxColor.fromRGB(255 - color.red, 255 - color.green, 255 - color.blue, color.alpha);

	/** Convert to greyscale using luminance weights */
	public static inline function toGreyscale(color:FlxColor):FlxColor {
		var lum = Std.int(color.red * 0.299 + color.green * 0.587 + color.blue * 0.114);
		return FlxColor.fromRGB(lum, lum, lum, color.alpha);
	}

	/** Complementary hue (180° rotation) */
	public static inline function complementary(color:FlxColor):FlxColor
		return FlxColor.fromHSB((color.hue + 180) % 360, color.saturation, color.brightness, color.alphaFloat);

	/** Shift hue by degrees */
	public static inline function shiftHue(color:FlxColor, degrees:Float):FlxColor
		return FlxColor.fromHSB((color.hue + degrees + 360) % 360, color.saturation, color.brightness, color.alphaFloat);
}
