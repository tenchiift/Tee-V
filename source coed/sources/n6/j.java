package n6;

import c5.c1;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final j f28875c = new j(0, -9223372036854775807L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f28876d = Pattern.compile("npt=([.\\d]+|now)\\s?-\\s?([.\\d]+)?");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f28877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f28878b;

    public j(long j, long j10) {
        this.f28877a = j;
        this.f28878b = j10;
    }

    public static j a(String str) throws c1 {
        long j;
        Matcher matcher = f28876d.matcher(str);
        d7.a.b(matcher.matches());
        String strGroup = matcher.group(1);
        strGroup.getClass();
        long j10 = strGroup.equals("now") ? 0L : (long) (Float.parseFloat(strGroup) * 1000.0f);
        String strGroup2 = matcher.group(2);
        if (strGroup2 != null) {
            try {
                j = (long) (Float.parseFloat(strGroup2) * 1000.0f);
                d7.a.b(j > j10);
            } catch (NumberFormatException e10) {
                throw c1.b(e10, strGroup2);
            }
        } else {
            j = -9223372036854775807L;
        }
        return new j(j10, j);
    }
}
