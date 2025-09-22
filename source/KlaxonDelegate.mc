import Toybox.Attention;
import Toybox.WatchUi;
import Toybox.Application;

/**
 * Handles user input (tap) and plays an audible tone on each tap.
 * Also toggles the view's color inversion.
 */
class KlaxonDelegate extends WatchUi.InputDelegate {

    var view as KlaxonView;

    function initialize(v as KlaxonView) {
        InputDelegate.initialize();
        view = v;
    }

    // Called when the user taps the screen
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