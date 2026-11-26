package x4;

import a1.h;
import android.text.TextUtils;
import androidx.appcompat.widget.x;
import androidx.appcompat.widget.y;
import b5.r;
import java.util.HashMap;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f36666a = Pattern.compile("^rgb\\((\\d{1,3}),(\\d{1,3}),(\\d{1,3})\\)$");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f36667b = Pattern.compile("^rgba\\((\\d{1,3}),(\\d{1,3}),(\\d{1,3}),(\\d{1,3})\\)$");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final HashMap f36668c;

    static {
        HashMap map = new HashMap();
        f36668c = map;
        x.f(0, map, "transparent", -16777216, "black");
        x.f(-4144960, map, "silver", -8355712, "gray");
        x.f(-1, map, "white", -8388608, "maroon");
        x.f(-65536, map, "red", -8388480, "purple");
        map.put("fuchsia", -65281);
        map.put("magenta", -65281);
        y.i(map, "green", -16744448, -16711936, "lime");
        x.f(-8355840, map, "olive", -256, "yellow");
        x.f(-16777088, map, "navy", -16776961, "blue");
        x.f(-16744320, map, "teal", 16777215, "aqua");
        map.put("cyan", -16711681);
    }

    public static int a(String str) {
        h.d(!TextUtils.isEmpty(str));
        String strReplace = str.replace(" ", "");
        if (strReplace.charAt(0) == '#') {
            int i10 = (int) Long.parseLong(strReplace.substring(1), 16);
            if (strReplace.length() == 7) {
                return i10 | (-16777216);
            }
            if (strReplace.length() == 9) {
                return ((i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 24) | (i10 >>> 8);
            }
            throw new IllegalArgumentException();
        }
        if (strReplace.startsWith("rgba")) {
            Matcher matcher = f36667b.matcher(strReplace);
            if (matcher.matches()) {
                return Integer.parseInt(matcher.group(3), 10) | ((255 - Integer.parseInt(matcher.group(4), 10)) << 24) | (Integer.parseInt(matcher.group(1), 10) << 16) | (Integer.parseInt(matcher.group(2), 10) << 8);
            }
        } else if (strReplace.startsWith("rgb")) {
            Matcher matcher2 = f36666a.matcher(strReplace);
            if (matcher2.matches()) {
                return Integer.parseInt(matcher2.group(3), 10) | (Integer.parseInt(matcher2.group(1), 10) << 16) | (-16777216) | (Integer.parseInt(matcher2.group(2), 10) << 8);
            }
        } else {
            int i11 = r.f4539a;
            Integer num = (Integer) f36668c.get(strReplace.toLowerCase(Locale.US));
            if (num != null) {
                return num.intValue();
            }
        }
        throw new IllegalArgumentException();
    }
}
