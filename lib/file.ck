@import "global.ck"
@import "dmx.ck"
@import "../bulb.ck"

public class FileManager {
    static FileIO fileSave;
    static FileIO fileLoad;

    fun static string[] dir(string dir) {
        fileLoad.open(dir, FileIO.READ);
        if( !fileLoad.good() )
        {
            cherr <= "can't open dir: " <= dir <= " for reading..."
                <= IO.newline();
            me.exit();
        }

        fileLoad.dirList() @=> string dirList[];
        fileLoad.close();

        return dirList;
    }

    fun static void save(string dir, string filename) {
        fileSave.open(dir + filename, FileIO.WRITE);
        if( !fileSave.good() )
        {
            cherr <= "can't open file: " <= dir + filename <= " for writing..."
                <= IO.newline();
            me.exit();
        }

        for (Bulb bulb : Global.bulbs) {
            fileSave.write("bulb " + bulb.id() + " " + bulb.color().x + " " + bulb.color().y + " " + bulb.color().z + " " + bulb.overrideColor() + " " + bulb.overrideEffect() + "\n");
        }
        fileSave.write("useMasterColor " + Global.useMasterColor + "\n");
        fileSave.write("useMasterEffect " + Global.useMasterEffect + "\n");
        fileSave.write("masterColor " + Global.masterColor.x + " " + Global.masterColor.y + " " + Global.masterColor.z + "\n");
        fileSave.write("masterIntensity " + Global.masterIntensity + "\n");
        fileSave.write("protocol " + DMXWrapper.protocol() + "\n");
        fileSave.write("universe " + DMXWrapper.universe() + "\n");
        fileSave.write("port " + DMXWrapper.port() + "\n");
        fileSave.write("rate " + DMXWrapper.rate() + "\n");

        0 => Global.modified;
        filename => Global.filename;
        fileSave.close();
    }

    fun static void load(string dir, string filename) {
        fileLoad.open(dir + filename, FileIO.READ);
        if (!fileLoad.good()) {
            cherr <= "can't open file: " <= dir + filename <= " for reading..." <= IO.newline();
            me.exit();
        }

        StringTokenizer tokenizer;
        string line;

        // Read file line by line until EOF
        while (!fileLoad.eof()) {
            fileLoad.readLine() => line;

            // Tokenize the line into words
            tokenizer.set(line);

            string tokens[0];
            while (tokenizer.more()) {
                tokenizer.next() => string token;
                tokens << token;
            }

            if (tokens.size() == 0) continue; // skip empty lines

            if (tokens[0] == "bulb") {
                tokens[1] => string bulbId;  // extract id after 'bulb'
                Std.atof(tokens[2]) => float r;
                Std.atof(tokens[3]) => float g;
                Std.atof(tokens[4]) => float b;
                Std.atoi(tokens[5]) => int overrideColor;
                Std.atoi(tokens[6]) => int overrideEffect;

                for (Bulb bulb : Global.bulbs) {
                    if (bulb.id() == bulbId) {
                        bulb.color(@(r, g, b));
                        bulb.overrideColor(overrideColor);
                        bulb.overrideEffect(overrideEffect);
                    }
                }
            } else if (tokens[0] == "useMasterColor") {
                Std.atoi(tokens[1]) => int useMasterColor;
                useMasterColor => Global.useMasterColor;
            } else if (tokens[0] == "useMasterEffect") {
                Std.atoi(tokens[1]) => int useMasterEffect;
                useMasterEffect => Global.useMasterEffect;
            } else if (tokens[0] == "masterColor") {
                if (tokens.size() >= 4) {
                    Std.atof(tokens[1]) => float r;
                    Std.atof(tokens[2]) => float g;
                    Std.atof(tokens[3]) => float b;
                    @(r, g, b) @=> Global.masterColor;
                }
            } else if (tokens[0] == "masterIntensity" && tokens.size() >= 2) {
                Std.atof(tokens[1]) => float intensity;
                intensity => Global.masterIntensity;
            } else if (tokens[0] == "protocol" && tokens.size() >= 2) {
                Std.atoi(tokens[1]) => int protocol;
                DMXWrapper.protocol(protocol);
            } else if (tokens[0] == "universe" && tokens.size() >= 2) {
                Std.atoi(tokens[1]) => int universe;
                DMXWrapper.universe(universe);
            } else if (tokens[0] == "port" && tokens.size() >= 2) {
                DMXWrapper.port(tokens[1]);
            } else if (tokens[0] == "rate" && tokens.size() >= 2) {
                Std.atoi(tokens[1]) => int rate;
                DMXWrapper.rate(rate);
            }
        }

        0 => Global.modified;
        filename => Global.filename;
        DMXWrapper.init();
        fileLoad.close();
    }
}