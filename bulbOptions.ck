@import "ChuGUI"
@import "lib/global.ck"
@import "bulb.ck"

public class BulbOptions {
    int close;

    false => static int _shown;
    
    static Bulb @ _bulb;

    0 => int activeView;
    int colorState;
    int effectState;

    0.025 => float padding;

    fun void update(ChuGUI gui) {
        if (_shown) {
            render(gui);
        }

        if (close) {
            false => _shown;
            if (_bulb != null) {
                _bulb.selected(0);
                null => _bulb;
            }
        }
    }

    fun void render(ChuGUI gui) {
        UIStyle.pushColor(UIStyle.COL_RECT, @(0, 0, 0, 0.25));
        UIStyle.pushVar(UIStyle.VAR_RECT_SIZE, ChuGUI.NDCToWorldSize(@(1.5, 1.0)));
        UIStyle.pushVar(UIStyle.VAR_RECT_BORDER_RADIUS, 0.2);
        gui.rect(@(0, 0));
        UIStyle.popVar(2);
        UIStyle.popColor();

        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.75, 0.35));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.15);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);

        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(1, 0.5));
        gui.toggleButton("Color", @(0 - padding, 0.35), (activeView == 0) ? 1 : 0) => colorState;
        UIStyle.popVar();

        // Master button
        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(0, 0.5));
        gui.toggleButton("Effects", @(0 + padding, 0.35), (activeView == 1) ? 1 : 0) => effectState;
        UIStyle.popVar();

        UIStyle.popVar(3);
        UIStyle.popColor(2);

        if (colorState == 1 && activeView != 0) {
            0 => activeView;
        } else if (effectState == 1 && activeView != 1) {
            1 => activeView;
        }

        if (activeView == 0) {
            UIStyle.pushColor(UIStyle.COL_SLIDER_HANDLE, Color.WHITE);
            UIStyle.pushVar(UIStyle.VAR_COLOR_PICKER_SIZE, ChuGUI.NDCToWorldSize(@(1, 0.5)));
            UIStyle.pushVar(UIStyle.VAR_SLIDER_TRACK_BORDER_RADIUS, 0.5);
            UIStyle.pushVar(UIStyle.VAR_SLIDER_HANDLE_BORDER_RADIUS, 0.5);
            UIStyle.pushVar(UIStyle.VAR_SLIDER_HANDLE_BORDER_WIDTH, 0.2);
            UIStyle.pushVar(UIStyle.VAR_RECT_BORDER_RADIUS, 0.5);
            gui.colorPicker("Color Picker", @(0, 0), _bulb.color()) => vec3 color;
            UIStyle.popVar(5);
            UIStyle.popColor();

            if (color != _bulb.color()) {
                1 => Global.modified;
            }

            UIStyle.pushColor(UIStyle.COL_CHECKBOX, @(0.05, 0.05, 0.05));
            UIStyle.pushVar(UIStyle.VAR_CHECKBOX_CONTROL_POINTS, @(0, 0.5));
            UIStyle.pushVar(UIStyle.VAR_CHECKBOX_SIZE, @(0.2, 0.2));
            UIStyle.pushVar(UIStyle.VAR_CHECKBOX_BORDER_RADIUS, 0.5);
            gui.checkbox("overrideColor", @(-0.625, 0.35), _bulb.overrideColor()) => int overrideColor;
            UIStyle.popVar(3);
            UIStyle.popColor();

            if (overrideColor != _bulb.overrideColor()) {
                1 => Global.modified;
            }

            _bulb.overrideColor(overrideColor);

            UIStyle.pushVar(UIStyle.VAR_LABEL_SIZE, 0.15);
            UIStyle.pushVar(UIStyle.VAR_LABEL_CONTROL_POINTS, @(0, 0.5));
            gui.label("Override Master Color", @(-0.575, 0.35));
            UIStyle.popVar(2);

            _bulb.color(color);
        } else {
            UIStyle.pushColor(UIStyle.COL_CHECKBOX, @(0.05, 0.05, 0.05));
            UIStyle.pushVar(UIStyle.VAR_CHECKBOX_CONTROL_POINTS, @(0, 0.5));
            UIStyle.pushVar(UIStyle.VAR_CHECKBOX_SIZE, @(0.2, 0.2));
            UIStyle.pushVar(UIStyle.VAR_CHECKBOX_BORDER_RADIUS, 0.5);
            gui.checkbox("overrideEffect", @(-0.625, 0.35), _bulb.overrideEffect()) => int overrideEffect;
            UIStyle.popVar(3);
            UIStyle.popColor();

            if (overrideEffect != _bulb.overrideEffect()) {
                1 => Global.modified;
            }

            _bulb.overrideEffect(overrideEffect);

            UIStyle.pushVar(UIStyle.VAR_LABEL_SIZE, 0.15);
            UIStyle.pushVar(UIStyle.VAR_LABEL_CONTROL_POINTS, @(0, 0.5));
            gui.label("Override Master Effect", @(-0.575, 0.35));
            UIStyle.popVar(2);
        }

        UIStyle.pushVar(UIStyle.VAR_LABEL_CONTROL_POINTS, @(1, 1));
        gui.label("Bulb " + _bulb.id(), @(0.675, 0.475));
        UIStyle.popVar();

        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.3, 0.3));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(1, 1));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);
        gui.button("", ChuGUI.X, @(0.75, 0.5)) => close;
        UIStyle.popVar(3);
        UIStyle.popColor();
    }

    fun static void shown(int shown) {
        shown => _shown;
    }
    fun static int shown() {
        return _shown;
    }

    fun static void bulb(Bulb b) {
        b @=> _bulb;
    }
    fun static Bulb @ bulb() {
        return _bulb;
    }
}