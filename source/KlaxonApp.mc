import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class KlaxonApp extends Application.AppBase {

    var glanceView as KlaxonGlanceView?;

    function initialize() {
        AppBase.initialize();
        glanceView = null;
    }

    function onStart(state as Dictionary?) as Void {
        try { glanceView = new KlaxonGlanceView(); } catch(e) { glanceView = null; }
    }

    function onStop(state as Dictionary?) as Void {
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        var view = new KlaxonView();
        var delegate = new KlaxonDelegate(view);
        return [ view, delegate ];
    }

    function getGlanceView()  {
        return [new KlaxonGlanceView()];
    }

}

function getApp() as KlaxonApp {
    return Application.getApp() as KlaxonApp;
}
