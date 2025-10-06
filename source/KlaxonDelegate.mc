import Toybox.Attention;
import Toybox.WatchUi;
import Toybox.Application;
import Toybox.Application.Properties;
import Toybox.Lang;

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
        menu.addItem(new MenuItem(WatchUi.loadResource(Rez.Strings.Tone4), "", 4, {}));
        menu.addItem(new MenuItem(WatchUi.loadResource(Rez.Strings.Tone5), "", 5, {}));
        menu.addItem(new MenuItem(WatchUi.loadResource(Rez.Strings.Tone6), "", 6, {}));
        menu.setFocus(Properties.getValue("Tone") - 1);

        WatchUi.pushView(menu, new KlaxonMenuDelegate(), WatchUi.SLIDE_IMMEDIATE);
        return true;
    }

    function onTap(position) {
        return playTone();
    }

    function onSelect() {
       return playTone();
    }

     function playTone() {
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
             } else if (toneId == 4) {
                 toneProfile = getToneProfile4();
             } else if (toneId == 5) {
                 toneProfile = getToneProfile5();
             } else if (toneId == 6) {
                 toneProfile = getToneProfile6();
             } else {
                 toneProfile = getToneProfile1();
             }
 
             Attention.playTone({:toneProfile=>toneProfile});
         } else {
             // Fallback for devices without custom tone support
             Attention.playTone({:tone=>Attention.TONE_LOUD_BEEP});
             Attention.playTone({:tone=>Attention.TONE_LOUD_BEEP});
             Attention.playTone({:tone=>Attention.TONE_LOUD_BEEP});
         }
 
         return true;
     }
 
}

// Optimized tone profile generation with reduced code duplication
function createTonePattern(freq1, freq2, freq3) {
    return [
        new Attention.ToneProfile(freq1, 50),
        new Attention.ToneProfile(freq2, 50),
        new Attention.ToneProfile(freq3, 50),
        new Attention.ToneProfile(10, 100),
        new Attention.ToneProfile(freq1, 50),
        new Attention.ToneProfile(freq2, 50),
        new Attention.ToneProfile(freq3, 50),
        new Attention.ToneProfile(10, 100),
        new Attention.ToneProfile(freq1, 50),
        new Attention.ToneProfile(freq2, 50),
        new Attention.ToneProfile(freq3, 100),
    ];
}

function getToneProfile1() {
    return createTonePattern(3000, 4000, 5000);
}

function getToneProfile2() {
    return createTonePattern(2000, 3000, 4000);
}

function getToneProfile3() {
    return createTonePattern(1000, 2000, 3000);
}

function getToneProfile4() {
    return createTonePattern(800, 1500, 2000);
}

function getToneProfile5() {
    return createTonePattern(1000, 1500, 1000);
}

function getToneProfile6() {
    return createTonePattern(2000, 2500, 2000);
}