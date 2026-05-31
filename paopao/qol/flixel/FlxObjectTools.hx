package paopao.qol.flixel;

import flixel.FlxG;
import flixel.FlxObject;

class FlxObjectTools {
	public static inline function centerOnScreen(obj:FlxObject):FlxObject {
		obj.x = (FlxG.width - obj.width) * 0.5;
		obj.y = (FlxG.height - obj.height) * 0.5;
		return obj;
	}

	public static inline function centerX(obj:FlxObject):FlxObject {
		obj.x = (FlxG.width - obj.width) * 0.5;
		return obj;
	}

	public static inline function centerY(obj:FlxObject):FlxObject {
		obj.y = (FlxG.height - obj.height) * 0.5;
		return obj;
	}

	public static inline function setPos(obj:FlxObject, x:Float, y:Float):FlxObject {
		obj.x = x;
		obj.y = y;
		return obj;
	}

	public static inline function nudge(obj:FlxObject, dx:Float, dy:Float):FlxObject {
		obj.x += dx;
		obj.y += dy;
		return obj;
	}

	/** True if the object's bounds are fully within the screen */
	public static inline function isFullyOnScreen(obj:FlxObject):Bool
		return obj.x >= 0 && obj.y >= 0 && obj.x + obj.width <= FlxG.width && obj.y + obj.height <= FlxG.height;

	/** True if any part of the object overlaps the screen */
	public static inline function isPartlyOnScreen(obj:FlxObject):Bool
		return obj.x + obj.width > 0 && obj.y + obj.height > 0 && obj.x < FlxG.width && obj.y < FlxG.height;

	/** Snap position to a pixel grid of size n */
	public static inline function snapToGrid(obj:FlxObject, gridSize:Float):FlxObject {
		obj.x = Math.round(obj.x / gridSize) * gridSize;
		obj.y = Math.round(obj.y / gridSize) * gridSize;
		return obj;
	}

	/** Set both width and height at once */
	public static inline function setSize(obj:FlxObject, w:Float, h:Float):FlxObject {
		obj.width = w;
		obj.height = h;
		return obj;
	}

	/** Place obj so its right edge aligns to x */
	public static inline function alignRight(obj:FlxObject, x:Float):FlxObject {
		obj.x = x - obj.width;
		return obj;
	}

	/** Place obj so its bottom edge aligns to y */
	public static inline function alignBottom(obj:FlxObject, y:Float):FlxObject {
		obj.y = y - obj.height;
		return obj;
	}
}
