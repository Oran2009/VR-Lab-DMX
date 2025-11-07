@import "ChuGUI"
@import "lib/global.ck"
@import "lib/dmx.ck"
@import "navbar.ck"
@import "bulbOptions.ck"
@import "views/view.ck"

public class Console {
    Global.init();

    ChuGUI gui --> GG.scene();

    Navbar navbar;

    BulbOptions colorPicker;

    DMXWrapper.protocol(2);
    DMXWrapper.init();

    fun void launch() {
        while(true) {
            GG.nextFrame() => now;

            pushStyles();

            navbar.update(gui);
            navbar.view() @=> View view;
            view.update(gui);

            popStyles();

            updateBulbs();
        }
    }

    fun void updateBulbs() {
        for (Bulb bulb : Global.bulbs) {
            vec3 color;
            if (bulb.overrideColor()) {
                // Use this bulb's own color
                bulb.color() * Global.masterIntensity => color;
            } else if (Global.useMasterColor) {
                // Use master color for all bulbs
                Global.masterColor * Global.masterIntensity => color;
            } else {
                // Use the bulb's own color
                bulb.color() * Global.masterIntensity => color;
            }
            DMXWrapper.setBulb(bulb.id().toInt(), color);
        }
        DMXWrapper.send();
    }

    fun void pushStyles() { // global styles
        UIStyle.pushColor(UIStyle.COL_LABEL, Color.WHITE);
        UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.WHITE);
        UIStyle.pushColor(UIStyle.COL_RADIO_LABEL, Color.WHITE);
        UIStyle.pushColor(UIStyle.COL_SPINNER_TEXT, Color.WHITE);

        UIStyle.pushVar(UIStyle.VAR_LABEL_FONT, Global.font);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_FONT, Global.font);
        UIStyle.pushVar(UIStyle.VAR_DROPDOWN_FONT, Global.font);
        UIStyle.pushVar(UIStyle.VAR_RADIO_FONT, Global.font);
    }

    fun void popStyles() { // global styles
        UIStyle.popColor(4);
        UIStyle.popVar(4);
    }
}