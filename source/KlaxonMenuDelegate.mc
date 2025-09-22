import Toybox.WatchUi;
import Toybox.Application;

class KlaxonMenuDelegate extends WatchUi.Menu2InputDelegate {
    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item) {
        var value = item.getId();
        try { Properties.setValue("Tone", value); } catch(e) {}
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
    }
}
