@import "../bulb.ck"

public class Global {
    static string font;
    
    static int modified;

    "Untitled.scene" => static string filename;

    static int useMasterColor;
    static vec3 masterColor;
    1.0 @=> static float masterIntensity;

    static int useMasterEffect;

    5 => static int numChannels;

    static Bulb @ bulbs[0];

    fun static void init() {
        me.dir() + "../assets/SpaceGrotesk.ttf" => font;
        initBulbs();
    }

    fun static void initBulbs() {
        bulbs << (Bulb bulb1("1", @(0.75, 0.7)));
        bulbs << (Bulb bulb2("2", @(-0.75, 0.7)));
        bulbs << (Bulb bulb3("3", @(-0.9, 0)));
        bulbs << (Bulb bulb4("4", @(-0.75, -0.7)));
        bulbs << (Bulb bulb5("5", @(0.75, -0.7)));
        bulbs << (Bulb bulb6("6", @(0.9, 0)));
    }
}