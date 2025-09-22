import Toybox.Attention;
import Toybox.WatchUi;
import Toybox.Application;

class KlaxonDelegate extends WatchUi.BehaviorDelegate {

    var view as KlaxonView;

    function initialize(v as KlaxonView) {
        BehaviorDelegate.initialize();
        view = v;
    }

    function onMenu(){
        var menu = new WatchUi.Menu2({:title=> WatchUi.loadResource(Rez.Strings.TonesTitle) + ": " + Properties.getValue("Tone")});
        menu.addItem(new MenuItem(WatchUi.loadResource(Rez.Strings.Tone1), "", 1, {}));
        menu.addItem(new MenuItem(WatchUi.loadResource(Rez.Strings.Tone2), "", 2, {}));
        menu.addItem(new MenuItem(WatchUi.loadResource(Rez.Strings.Tone3), "", 3, {}));
        menu.setFocus(Properties.getValue("Tone") - 1);

        WatchUi.pushView(menu, new KlaxonMenuDelegate(), WatchUi.SLIDE_IMMEDIATE);
        return true;
    }

    function onTap(position) {
        view.startRing(900);

        if (Attention has :ToneProfile)
        {
            var toneId = 1;
            try {
                toneId = Properties.getValue("Tone");
            } catch(e) {}
            
            var toneProfile;
            if (toneId == 2) {
                toneProfile = getToneProfile2();
            } else if (toneId == 3) {
                toneProfile = getToneProfile3();
            } else {
                toneProfile = getToneProfile1();
            }

            Attention.playTone({:toneProfile=>toneProfile});
        }
        
        return true;
    }
 
}

function getToneProfile1() {
    return [
        new Attention.ToneProfile(3000,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(5000,50),
        new Attention.ToneProfile(10,100),
        new Attention.ToneProfile(3000,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(5000,50),
        new Attention.ToneProfile(10,100),
        new Attention.ToneProfile(3000,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(5000,100),
    ];
}

function getToneProfile2() {
    return [
        new Attention.ToneProfile(2000,50),
        new Attention.ToneProfile(3000,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(10,100),
        new Attention.ToneProfile(2000,50),
        new Attention.ToneProfile(3000,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(10,100),
        new Attention.ToneProfile(2000,50),
        new Attention.ToneProfile(3000,50),
        new Attention.ToneProfile(4000,100),
    ];
}

function getToneProfile3() {
    return [
        new Attention.ToneProfile(3500,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(4500,50),
        new Attention.ToneProfile(10,100),
        new Attention.ToneProfile(3500,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(4500,50),
        new Attention.ToneProfile(10,100),
        new Attention.ToneProfile(3500,50),
        new Attention.ToneProfile(4000,50),
        new Attention.ToneProfile(4500,100),
    ];
}