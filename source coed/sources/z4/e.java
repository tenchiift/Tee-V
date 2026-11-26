package z4;

import androidx.appcompat.widget.y;
import b5.m;
import c4.b0;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f37367a = Pattern.compile("^\ufeff?WEBVTT(( |\t).*)?$");

    public static float a(String str) throws NumberFormatException {
        if (str.endsWith("%")) {
            return Float.parseFloat(str.substring(0, str.length() - 1)) / 100.0f;
        }
        throw new NumberFormatException("Percentages must end with %");
    }

    public static long b(String str) throws NumberFormatException {
        String[] strArrSplit = str.split("\\.", 2);
        long j = 0;
        for (String str2 : strArrSplit[0].split(":")) {
            j = (j * 60) + Long.parseLong(str2);
        }
        return (Long.parseLong(strArrSplit[1]) + (j * 1000)) * 1000;
    }

    public static void c(m mVar) throws b0 {
        String strF = mVar.f();
        if (strF == null || !f37367a.matcher(strF).matches()) {
            throw new b0(y.e("Expected WEBVTT. Got ", strF));
        }
    }
}
