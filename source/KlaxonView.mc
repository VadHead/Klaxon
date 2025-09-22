import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Application;
import Toybox.Timer;
import Toybox.Lang;

class KlaxonView extends WatchUi.View {

    // True while the tone is playing; used to invert colors temporarily
    var isRinging;
    var ringTimer; // Timer.Timer used to end the ring state
    var hornBitmap; // Loaded from Rez.Drawables.Horn

    function initialize() {
        View.initialize();
        isRinging = false; // Default colors
        ringTimer = null;
    }

    // No layout is needed; we draw everything ourselves
    function onLayout(dc as Dc) as Void {
    }

    // Called when this View is brought to the foreground
    function onShow() as Void {
        // Load horn bitmap resource for drawing
        try { hornBitmap = WatchUi.loadResource(Rez.Drawables.Horn); } catch(e) { hornBitmap = null; }
    }

    // Draw the horn inside a circle; fill changes color while ringing
    function onUpdate(dc as Dc) as Void {
        // Keep outside background constant (white) and no inversion
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_WHITE);
        dc.clear();

        var w = dc.getWidth();
        var h = dc.getHeight();

        // Fill inner circle with state color, then draw thicker outline
        var radius = ((w < h) ? w : h) / 3;
        var cx = w/2;
        var cy = h/2;
        // Choose fill color: light blue idle, light red while ringing
        var fillColor = isRinging 
            ? Graphics.createColor(255, 255, 160, 160) 
            : Graphics.createColor(160, 210, 255, 255);
        dc.setColor(fillColor, Graphics.COLOR_WHITE);
        dc.fillCircle(cx, cy, radius - 2);
        // Outline in black
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_WHITE);
        dc.drawCircle(cx, cy, radius);
        dc.drawCircle(cx, cy, radius - 1);
        dc.drawCircle(cx, cy, radius - 2);

        // Draw horn icon centered if available
        if (hornBitmap != null) {
            var bw = hornBitmap.getWidth();
            var bh = hornBitmap.getHeight();
            dc.drawBitmap(cx - bw/2, cy - bh/2, hornBitmap);
        }
    }

    // Called when this View is removed from the screen
    function onHide() as Void {
        hornBitmap = null;
    }

    // Enter ring state for durationMs, then revert and update UI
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

    function onMenu() {
        var menu = new WatchUi.Menu2({:title=>"Select Tone"});
        menu.addItem(new MenuItem("tone1", "Tone 1", 1, {}));
        menu.addItem(new MenuItem("tone2", "Tone 2", 2, {}));
        menu.addItem(new MenuItem("tone3", "Tone 3", 3, {}));

        var delegate = new ToneMenuDelegate();
        WatchUi.pushView(menu, delegate, WatchUi.SLIDE_IMMEDIATE);
        return true;
    }
}

class ToneMenuDelegate extends WatchUi.Menu2InputDelegate {
    function initialize() {
        Menu2InputDelegate.initialize();
    }
    function onSelect(item) {
        var value = item.getId();
        try { Properties.setValue("Tone", value); } catch(e) {}
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
    }
}
