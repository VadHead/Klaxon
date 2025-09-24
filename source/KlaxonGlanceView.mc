import Toybox.Graphics;
import Toybox.WatchUi;

class KlaxonGlanceView extends WatchUi.GlanceView {

    var hornBitmap;

    function initialize() {
        GlanceView.initialize();
        hornBitmap = null;
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
        try {
            hornBitmap = WatchUi.loadResource(Rez.Drawables.HornSmall);
        } catch(e) {
            try { hornBitmap = WatchUi.loadResource(Rez.Drawables.Horn); } catch(e2) { hornBitmap = null; }
        }
    }

    function onUpdate(dc as Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();

        if (hornBitmap != null) {
            var bw = hornBitmap.getWidth();
            var bh = hornBitmap.getHeight();
            var xIcon = (w - bw) / 2;
            var yIcon = (h - bh) / 2;
            dc.drawBitmap(xIcon, yIcon, hornBitmap);
        }
    }
    

    function onHide() as Void {
        hornBitmap = null;
    }
}


