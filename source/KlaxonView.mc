import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Application;
import Toybox.Timer;
import Toybox.Lang;

class KlaxonView extends WatchUi.View {

    var isRinging;
    var ringTimer;
    var hornBitmap;

    function initialize() {
        View.initialize();
        isRinging = false;
        ringTimer = null;
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
        try { hornBitmap = WatchUi.loadResource(Rez.Drawables.Horn); } catch(e) { hornBitmap = null; }
    }

    function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_WHITE);
        dc.clear();

        var w = dc.getWidth();
        var h = dc.getHeight();

        var radius = ((w < h) ? w : h) / 3;
        var cx = w/2;
        var cy = h/2;
        var fillColor = getFillColor();
        dc.setColor(fillColor, Graphics.COLOR_WHITE);
        dc.fillCircle(cx, cy, radius - 2);
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_WHITE);
        dc.drawCircle(cx, cy, radius);
        dc.drawCircle(cx, cy, radius - 1);
        dc.drawCircle(cx, cy, radius - 2);

        if (hornBitmap != null) {
            var bw = hornBitmap.getWidth();
            var bh = hornBitmap.getHeight();
            dc.drawBitmap(cx - bw/2, cy - bh/2, hornBitmap);
        }
    }

    function onHide() as Void {
        hornBitmap = null;
    }

    // Graphics.createColor (RGBA with alpha) isn't present on all firmware
    // versions (e.g. Edge 1030 Plus on older firmware throws "Symbol Not
    // Found Error: createColor"). Fall back to plain color constants when
    // unavailable, same pattern already used for Attention.ToneProfile below.
    function getFillColor() {
        if (Graphics has :createColor) {
            return isRinging
                ? Graphics.createColor(255, 255, 160, 160)
                : Graphics.createColor(160, 210, 255, 255);
        }
        return isRinging ? Graphics.COLOR_RED : Graphics.COLOR_BLUE;
    }

    function startRing(durationMs as Lang.Number) as Void {
        isRinging = true;
        WatchUi.requestUpdate();

        if (ringTimer != null) {
            try { ringTimer.stop(); } catch(e) {}
        }
        ringTimer = new Timer.Timer();
        ringTimer.start(method(:onRingEnd), durationMs, false);
    }

    function onRingEnd() as Void {
        isRinging = false;
        WatchUi.requestUpdate();
    }
}