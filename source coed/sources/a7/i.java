package a7;

import c5.c1;
import d7.j0;
import d7.x;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f461a = Pattern.compile("^NOTE([ \t].*)?$");

    public static float a(String str) throws NumberFormatException {
        if (str.endsWith("%")) {
            return Float.parseFloat(str.substring(0, str.length() - 1)) / 100.0f;
        }
        throw new NumberFormatException("Percentages must end with %");
    }

    public static long b(String str) throws NumberFormatException {
        int i10 = j0.f21513a;
        String[] strArrSplit = str.split("\\.", 2);
        long j = 0;
        for (String str2 : strArrSplit[0].split(":", -1)) {
            j = (j * 60) + Long.parseLong(str2);
        }
        long j10 = j * 1000;
        if (strArrSplit.length == 2) {
            j10 += Long.parseLong(strArrSplit[1]);
        }
        return j10 * 1000;
    }

    public static void c(x xVar) throws c1 {
        int i10 = xVar.f21582b;
        String strE = xVar.e();
        if (strE == null || !strE.startsWith("WEBVTT")) {
            xVar.A(i10);
            throw c1.a(null, "Expected WEBVTT. Got " + xVar.e());
        }
    }
}
