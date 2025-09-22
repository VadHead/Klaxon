import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class KlaxonApp extends Application.AppBase {

    var glanceView as KlaxonGlanceView?;

    function initialize() {
        AppBase.initialize();
        glanceView = null;
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
        // Initialize glance view instance (used on platforms that support code-drawn glances)
        try { glanceView = new KlaxonGlanceView(); } catch(e) { glanceView = null; }
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view and input delegate for your application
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
