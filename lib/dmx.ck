@import "global.ck"
@import "DMX.chug"

public class DMXWrapper {
    static DMX dmx;

    fun static int protocol() {
        return dmx.protocol();
    }
    fun static void protocol(int protocol) {
        dmx.protocol(protocol);
    }

    fun static int universe() {
        return dmx.universe();
    }
    fun static void universe(int universe) {
        dmx.universe(universe);
    }

    fun static string port() {
        return dmx.port();
    }
    fun static void port(string port) {
        dmx.port(port);
    }

    fun static int rate() {
        return dmx.rate();
    }
    fun static void rate(int rate) {
        dmx.rate(rate);
    }

    fun static void setBulb(int bulb, vec3 color) {
        255 * color => vec3 dmxColor;
        dmx.channel((bulb - 1) * Global.numChannels + 1, dmxColor.x $ int);
        dmx.channel((bulb - 1) * Global.numChannels + 2, dmxColor.y $ int);
        dmx.channel((bulb - 1) * Global.numChannels + 3, dmxColor.z $ int);
    }

    fun static void init() {
        dmx.init();
    }
    
    fun static void send() {
        dmx.send();
    }
}