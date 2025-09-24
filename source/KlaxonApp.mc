import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class KlaxonApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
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
