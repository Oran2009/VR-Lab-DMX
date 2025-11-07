@import "ChuGUI"
@import "view.ck"
@import "../lib/global.ck"

public class MasterView extends View {
    vec3 color;
    1.0 => float intensity;

    int useMasterColor;
    int useMasterEffect;

    fun void init() {
        Global.useMasterColor => useMasterColor;
        Global.useMasterEffect => useMasterEffect;
        Global.masterColor => color;
        Global.masterIntensity => intensity;
    }

    fun void update(ChuGUI gui) {
        render(gui);

        useMasterColor => Global.useMasterColor;
        useMasterEffect => Global.useMasterEffect;
        color => Global.masterColor;
        intensity => Global.masterIntensity;
    }

    fun void render(ChuGUI gui) {
        UIStyle.pushVar(UIStyle.VAR_LABEL_SIZE, 0.15);
        UIStyle.pushVar(UIStyle.VAR_LABEL_CONTROL_POINTS, @(0, 0.5));

        UIStyle.pushColor(UIStyle.COL_CHECKBOX, @(0.05, 0.05, 0.05));
        UIStyle.pushVar(UIStyle.VAR_CHECKBOX_CONTROL_POINTS, @(0, 0.5));
        UIStyle.pushVar(UIStyle.VAR_CHECKBOX_SIZE, @(0.2, 0.2));
        UIStyle.pushVar(UIStyle.VAR_CHECKBOX_BORDER_RADIUS, 0.5);
        gui.checkbox("masterColor", @(-0.875, 0.7), useMasterColor) => int checked;
        UIStyle.popVar(3);
        UIStyle.popColor();

        if (checked != useMasterColor) {
            1 => Global.modified;
        }

        checked => useMasterColor;

        gui.label("Use Master Color", @(-0.825, 0.7));

        UIStyle.pushColor(UIStyle.COL_SLIDER_HANDLE, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_COLOR_PICKER_SIZE, ChuGUI.NDCToWorldSize(@(0.5, 0.25)));
        UIStyle.pushVar(UIStyle.VAR_COLOR_PICKER_CONTROL_POINTS, @(0, 0.5));
        UIStyle.pushVar(UIStyle.VAR_SLIDER_TRACK_BORDER_RADIUS, 0.5);
        UIStyle.pushVar(UIStyle.VAR_SLIDER_HANDLE_BORDER_RADIUS, 0.5);
        UIStyle.pushVar(UIStyle.VAR_SLIDER_HANDLE_BORDER_WIDTH, 0.2);
        UIStyle.pushVar(UIStyle.VAR_RECT_BORDER_RADIUS, 0.5);
        gui.colorPicker("Color Picker", @(-0.9, 0.5), color) => vec3 col;
        UIStyle.popVar(6);
        UIStyle.popColor();

        if (col != color) {
            1 => Global.modified;
        }

        col => color;

        gui.label("Master Intensity: " + intensity, @(-0.875, 0.2));

        UIStyle.pushColor(UIStyle.COL_SLIDER_HANDLE, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_SLIDER_CONTROL_POINTS, @(0, 0.5));
        UIStyle.pushVar(UIStyle.VAR_SLIDER_TRACK_BORDER_RADIUS, 0.5);
        UIStyle.pushVar(UIStyle.VAR_SLIDER_HANDLE_BORDER_RADIUS, 0.5);
        UIStyle.pushVar(UIStyle.VAR_SLIDER_HANDLE_BORDER_WIDTH, 0.2);
        gui.slider("intensitySlider", @(-0.875, 0.1), 0, 1, intensity) => float intVal;
        UIStyle.popVar(4);
        UIStyle.popColor();

        if (intVal != intensity) {
            1 => Global.modified;
        }

        intVal => intensity;

        // Effects

        UIStyle.pushColor(UIStyle.COL_CHECKBOX, @(0.05, 0.05, 0.05));
        UIStyle.pushVar(UIStyle.VAR_CHECKBOX_CONTROL_POINTS, @(0, 0.5));
        UIStyle.pushVar(UIStyle.VAR_CHECKBOX_SIZE, @(0.2, 0.2));
        UIStyle.pushVar(UIStyle.VAR_CHECKBOX_BORDER_RADIUS, 0.5);
        gui.checkbox("masterEffect", @(0, 0.7), useMasterEffect) => checked;
        UIStyle.popVar(3);
        UIStyle.popColor();

        gui.label("Use Master Effect", @(0.05, 0.7));

        if (checked != useMasterEffect) {
            1 => Global.modified;
        }

        checked => useMasterEffect;

        UIStyle.popVar(2);
    }
}