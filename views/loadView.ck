@import "ChuGUI"
@import "view.ck"
@import "../lib/global.ck"
@import "../lib/file.ck"

public class LoadView extends View {
    FileManager.dir(me.dir() + "../scenes") @=> string files[];

    fun void init() {
        FileManager.dir(me.dir() + "../scenes") @=> files;
    }

    fun void update(ChuGUI gui) {
        render(gui);
    }

    fun void render(ChuGUI gui) {
        gui.label("Load", @(0, 0.7));

        if (files.size() == 0) {
            gui.label("No scenes have been saved.", @(0, 0.5));
            return;
        }

        0 => int i;
        for (string file : files) {
            UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
            UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.WHITE);
            UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(1.5, 0.5));
            UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.15);
            UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);
            gui.button(file, @(0, 0.5 - 0.2 * i)) => int clicked;
            UIStyle.popVar(3);
            UIStyle.popColor(2);

            if (clicked) {
                FileManager.load(me.dir() + "../scenes/", file);
            }

            1 +=> i;
        }
    }
}