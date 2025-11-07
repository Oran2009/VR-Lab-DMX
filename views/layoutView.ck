@import "ChuGUI"
@import "view.ck"
@import "../lib/global.ck"
@import "../bulb.ck"
@import "../bulbOptions.ck"

public class LayoutView extends View {
    BulbOptions colorPicker;

    fun void update(ChuGUI gui) {
        updateBulbs(gui);
        updateColorPicker(gui);
    }

    fun void updateBulbs(ChuGUI gui) {
        for (Bulb bulb : Global.bulbs) {
            bulb.update(gui);
        }
    }

    fun void updateColorPicker(ChuGUI gui) {
        colorPicker.update(gui);
        
        for (Bulb bulb : Global.bulbs) {
            if (bulb.selected()) {
                BulbOptions.bulb(bulb);
                BulbOptions.shown(true);
            }
        }
    }
}