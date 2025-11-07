@import "ChuGUI"

public class View {
    fun void init() {
        // to be implemented by subclasses
    }

    fun void update(ChuGUI gui) {
        render(gui);
    }

    fun void render(ChuGUI gui) {
        // to be implemented by subclasses
    }
}