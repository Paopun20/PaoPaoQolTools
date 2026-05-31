package paopao.qol.flixel;

import flixel.math.FlxPoint;

class FlxPointTools {
    	public static inline function distanceTo(a:FlxPoint, b:FlxPoint):Float {
		var dx = a.x - b.x, dy = a.y - b.y;
		return Math.sqrt(dx * dx + dy * dy);
	}

	public static inline function lerpTo(a:FlxPoint, b:FlxPoint, t:Float):FlxPoint
		return FlxPoint.get(lerp(a.x, b.x, t), lerp(a.y, b.y, t));

	public static inline function angleTo(a:FlxPoint, b:FlxPoint):Float
		return Math.atan2(b.y - a.y, b.x - a.x) * (180 / Math.PI);

	public static inline function normalize(p:FlxPoint):FlxPoint {
		var len = Math.sqrt(p.x * p.x + p.y * p.y);
		return len > 0 ? FlxPoint.get(p.x / len, p.y / len) : FlxPoint.get(0, 0);
	}

	public static inline function dot(a:FlxPoint, b:FlxPoint):Float
		return a.x * b.x + a.y * b.y;

	/** Scale a point by a scalar */
	public static inline function scale(p:FlxPoint, factor:Float):FlxPoint
		return FlxPoint.get(p.x * factor, p.y * factor);

	/** Add two points */
	public static inline function add(a:FlxPoint, b:FlxPoint):FlxPoint
		return FlxPoint.get(a.x + b.x, a.y + b.y);

	/** Subtract b from a */
	public static inline function subtract(a:FlxPoint, b:FlxPoint):FlxPoint
		return FlxPoint.get(a.x - b.x, a.y - b.y);

	/** Perpendicular vector (rotated 90° CCW) */
	public static inline function perpendicular(p:FlxPoint):FlxPoint
		return FlxPoint.get(-p.y, p.x);

	/** Clamp magnitude to maxLen */
	public static function clampMagnitude(p:FlxPoint, maxLen:Float):FlxPoint {
		var len = Math.sqrt(p.x * p.x + p.y * p.y);
		return len > maxLen ? scale(normalize(p), maxLen) : FlxPoint.get(p.x, p.y);
	}

	/** Midpoint between two points */
	public static inline function midpoint(a:FlxPoint, b:FlxPoint):FlxPoint
		return FlxPoint.get((a.x + b.x) * 0.5, (a.y + b.y) * 0.5);

	/** Reflect a vector off a surface normal */
	public static function reflect(v:FlxPoint, normal:FlxPoint):FlxPoint {
		var d = dot(v, normal) * 2;
		return FlxPoint.get(v.x - d * normal.x, v.y - d * normal.y);
	}

	/** True if two points are within radius of each other */
	public static inline function withinRadius(a:FlxPoint, b:FlxPoint, radius:Float):Bool
		return distanceTo(a, b) <= radius;
}