@import "console.ck"

GG.camera().orthographic();

GG.scene().backgroundColor(@(0.005, 0.005, 0.005));

GWindow.center();
GWindow.sizeLimits(0, 0, 0, 0, @(16, 9));
GWindow.title("VR Lab DMX Console");
GWindow.fullscreen();
GWindow.snooze(true, 0);

Console console;

spork ~ console.launch();

while(true) {
    GG.nextFrame() => now;
}