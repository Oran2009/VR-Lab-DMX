@import "ChuGUI"
@import "bulbOptions.ck"
@import "views/view.ck"
@import "views/saveView.ck"
@import "views/loadView.ck"
@import "views/layoutView.ck"
@import "views/masterView.ck"
@import "views/settingsView.ck"

public class Navbar {
    SaveView saveView;
    LoadView loadView;
    LayoutView layoutView;
    MasterView masterView;
    SettingsView settingsView;
    layoutView @=> View currentView;

    // single active view enum: 0 = save, 1 = load, 2 = layout, 3 = master, 4 = settings
    2 => int activeView;
    int saveState;
    int loadState;
    int layoutState;
    int masterState;
    int settingsState;

    0.025 => float padding;

    fun void update(ChuGUI gui) {
        render(gui);
        updateView();
    }

    fun void render(ChuGUI gui) {
        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushColor(UIStyle.COL_BUTTON_TEXT, Color.WHITE);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.75, 0.35));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.15);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);

        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.55, 0.35));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(0, 0.5));
        gui.toggleButton("Save", @(-0.95, 0.9), (activeView == 0) ? 1 : 0) => saveState;
        gui.toggleButton("Load", @(-0.825, 0.9), (activeView == 1 ? 1 : 0)) => loadState;
        UIStyle.popVar(2);

        UIStyle.pushVar(UIStyle.VAR_LABEL_CONTROL_POINTS, @(0, 0.5));
        UIStyle.pushVar(UIStyle.VAR_LABEL_SIZE, 0.15);
        gui.label(Global.filename + (Global.modified ? "*" : ""), @(-0.7, 0.9));
        UIStyle.popVar(2);

        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(1, 0.5));
        gui.toggleButton("Layout", @(0 - padding, 0.9), (activeView == 2) ? 1 : 0) => layoutState;
        UIStyle.popVar();

        // Master button
        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(0, 0.5));
        gui.toggleButton("Master", @(0 + padding, 0.9), (activeView == 3) ? 1 : 0) => masterState;
        UIStyle.popVar();

        UIStyle.popVar(3);
        UIStyle.popColor(2);

        UIStyle.pushColor(UIStyle.COL_BUTTON, @(0.05, 0.05, 0.05));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_SIZE, @(0.35, 0.35));
        UIStyle.pushVar(UIStyle.VAR_BUTTON_TEXT_SIZE, 0.25);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_BORDER_RADIUS, 0.5);
        UIStyle.pushVar(UIStyle.VAR_BUTTON_CONTROL_POINTS, @(1, 0.5));
        gui.toggleButton("", ChuGUI.GEAR, @(0.95, 0.9), (activeView == 4) ? 1 : 0) => settingsState;
        UIStyle.popVar(4);
        UIStyle.popColor();
    }

    fun void updateView() {
        if (saveState == 1 && activeView != 0) {
            saveView.init();
            saveView @=> currentView;
            0 => activeView;
        } else if (loadState == 1 && activeView != 1) {
            loadView.init();
            loadView @=> currentView;
            1 => activeView;
        } else if (layoutState == 1 && activeView != 2) {
            layoutView.init();
            layoutView @=> currentView;
            2 => activeView;
        } else if (masterState == 1 && activeView != 3) {
            masterView.init();
            masterView @=> currentView;
            3 => activeView;
        } else if (settingsState == 1 && activeView != 4) {
            settingsView.init();
            settingsView @=> currentView;
            4 => activeView;
        }
    }

    fun View view() {
        return currentView;
    }
}