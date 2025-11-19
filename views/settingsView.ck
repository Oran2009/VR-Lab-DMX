@import "ChuGUI"
@import "view.ck"
@import "../lib/global.ck"
@import "../lib/dmx.ck"

public class SettingsView extends View {
    44 => int rate;
    1 => int protocol;
    "COM5" => string port;
    int sacnUniverse;
    int artnetUniverse;

    int apply;

    fun void init() {
        DMXWrapper.rate() => rate;
        DMXWrapper.protocol() - 1  => protocol;
        DMXWrapper.port() => port;
        if (protocol == 1) {
            DMXWrapper.universe() => sacnUniverse;
        } else if (protocol == 2) {
            DMXWrapper.universe() => artnetUniverse;
        }
    }

    fun void update(ChuGUI gui) {
        render(gui);
        applySettings();
    }

    fun void applySettings() {
        if (apply) {
            DMXWrapper.rate(rate);
            DMXWrapper.protocol(protocol + 1);
            if (protocol == 0) {
                DMXWrapper.port(port);
            } else if (protocol == 1) {
                DMXWrapper.universe(sacnUniverse);
            } else if (protocol == 2) {
                DMXWrapper.universe(artnetUniverse);
            }

            DMXWrapper.init();
        }
    }

    fun void render(ChuGUI gui) {
        gui.label("Refresh Rate (Hz):", @(0.0, 0.6));

        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushVar(UIStyle.VAR_SPINNER_BUTTON_SIZE, @(0.35, 0.35));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.15);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.35);
        gui.spinner("rate", @(0.0, 0.5), 1, 44, rate) => int rateVal;
        UIStyle.popVar(3);
        UIStyle.popColor();

        if (rateVal != rate) {
            1 => Global.modified;
        }

        rateVal => rate;

        gui.label("Protocol:", @(0.0, 0.3));

        UIStyle.pushColor(UIStyle.COL_RADIO_OPTION, @(0.05, 0.05, 0.05));
        UIStyle.pushColor(UIStyle.COL_RADIO_SELECTED, Color.WHITE);
        UIStyle.pushColor(UIStyle.COL_RADIO_BORDER_PRESSED, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_RADIO_BORDER_RADIUS, 0.5);
        gui.radio("protocol", @(-0.05, 0.2), ["Serial", "sACN", "ArtNet"], protocol) => int protoIx;
        UIStyle.popVar();
        UIStyle.popColor(2);

        if (protoIx != protocol) {
            1 => Global.modified;
        }

        protoIx => protocol;

        if (protocol == 0) { // serial
            gui.label("Port:", @(0.0, -0.25));

            UIStyle.pushVar(UIStyle.VAR_INPUT_SIZE, @(0.75, 0.25));
            gui.input("port", @(0.0, -0.35), port) => string portname;
            UIStyle.popVar();

            if (portname != port) {
                1 => Global.modified;
            }

            portname => port;
        } else if (protocol == 1) { // sACN
            gui.label("Universe:", @(0.0, -0.25));

            UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
            UIStyle.pushVar(UIStyle.VAR_SPINNER_BUTTON_SIZE, @(0.35, 0.35));
            UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.15);
            UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.35);
            gui.spinner("sacnUniverse", @(0.0, -0.35), 1, 32768, sacnUniverse) => int sUni;
            UIStyle.popVar(3);
            UIStyle.popColor();

            if (sUni != sacnUniverse) {
                1 => Global.modified;
            }

            sUni => sacnUniverse;
        } else if (protocol == 2) { // ArtNet
            gui.label("Universe:", @(0.0, -0.25));

            UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
            UIStyle.pushVar(UIStyle.VAR_SPINNER_BUTTON_SIZE, @(0.35, 0.35));
            UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.15);
            UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.35);
            gui.spinner("artnetUniverse", @(0.0, -0.35), 0, 32768, artnetUniverse) => int aUni;
            UIStyle.popVar(3);
            UIStyle.popColor();

            if (aUni != artnetUniverse) {
                1 => Global.modified;
            }

            aUni => artnetUniverse;
        }

        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.9, 0.45));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.2);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);
        gui.button("Apply", @(0.0, -0.6)) => apply;
        UIStyle.popVar(3);
        UIStyle.popColor(2);
    }
}