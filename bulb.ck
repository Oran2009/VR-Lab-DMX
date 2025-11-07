@import "ChuGUI"

public class Bulb {
    string _id;
    vec2 _pos;

    int _selected;

    int _overrideColor;
    int _overrideEffect;

    Color.WHITE => vec3 _color;

    fun Bulb(string id, vec2 pos) {
        id => _id;
        pos => _pos;
    }

    fun void update(ChuGUI gui) {
        render(gui);
    }

    fun void render(ChuGUI gui) {
        UIStyle.pushColor(UIStyle.COL_BUTTON, _color);
        UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.BLACK);
        UIStyle.pushColor(UIStyle.COL_BUTTON_BORDER, Color.BLACK);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 1.0);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_WIDTH, 0.1);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.4, 0.4));
        gui.button(_id, _pos) => _selected;
        UIStyle.popVar(3);
        UIStyle.popColor(3);
    }

    fun string id() {
        return _id;
    }

    fun void selected(int selected) {
        selected => _selected;
    }
    fun int selected() {
        return _selected;
    }
    
    fun void overrideColor(int overrideColor) {
        overrideColor => _overrideColor;
    }
    fun int overrideColor() {
        return _overrideColor;
    }

    fun void overrideEffect(int overrideEffect) {
        overrideEffect => _overrideEffect;
    }
    fun int overrideEffect() {
        return _overrideEffect;
    }

    fun void color(vec3 color) {
        color => _color;
    }
    fun vec3 color() {
        return _color;
    }
}