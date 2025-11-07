@import "ChuGUI"
@import "view.ck"
@import "../lib/global.ck"
@import "../lib/file.ck"

public class SaveView extends View {
    string filename;
    int saveClicked;
    int overwrite;

    fun void update(ChuGUI gui) {
        render(gui);
        if (saveClicked) {
            save();
        }
    }

    fun void save() {
        FileManager.dir(me.dir() + "../scenes") @=> string files[];

        int exists;
        for (string f : files) {
            if (f == filename + ".scene") {
                1 => exists;
                break;
            }
        }

        if (exists) {
            true => overwrite;
        } else {
            FileManager.save(me.dir() + "../scenes/", filename + ".scene");
        }
    }

    fun void render(ChuGUI gui) {
        gui.label("Save", @(0, 0.7));

        gui.input("filename", @(0, 0.5), filename) => filename;

        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.9, 0.45));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.2);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);


        if (overwrite) {
            gui.label("The scene with name " + filename + " already exists. Overwrite?", @(0, 0));

            UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(1, 0.5));
            gui.button("Yes", @(-0.05, -0.6)) => int yesClicked;
            UIStyle.popVar();

            UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(0, 0.5));
            gui.button("No", @(0.05, -0.6)) => int noClicked;
            UIStyle.popVar();

            if (yesClicked) {
                FileManager.save(me.dir() + "../scenes/", filename + ".scene");
                false => overwrite;
                false => saveClicked;
            }
            if (noClicked) {
                false => overwrite;
                false => saveClicked;
            }
        } else {
            gui.button("Save", @(0.0, -0.6)) => saveClicked;
        }

        UIStyle.popVar(3);
        UIStyle.popColor(2);
    }
}