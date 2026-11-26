package i4;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f24262c = Pattern.compile("^ [0-9a-fA-F]{8} ([0-9a-fA-F]{8}) ([0-9a-fA-F]{8})");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24263a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24264b;

    public i(int i10, int i11) {
        this.f24263a = i10;
        this.f24264b = i11;
    }

    public static i a(String str, String str2) {
        if (!"iTunSMPB".equals(str)) {
            return null;
        }
        Matcher matcher = f24262c.matcher(str2);
        if (matcher.find()) {
            try {
                int i10 = Integer.parseInt(matcher.group(1), 16);
                int i11 = Integer.parseInt(matcher.group(2), 16);
                if (i10 == 0 && i11 == 0) {
                    return null;
                }
                return new i(i10, i11);
            } catch (NumberFormatException unused) {
            }
        }
        return null;
    }
}
