package c5;

import android.os.Build;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class n0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashSet<String> f5146a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static String f5147b;

    static {
        String str = Build.VERSION.RELEASE;
        f5146a = new HashSet<>();
        f5147b = "goog.exo.core";
    }

    public static synchronized void a(String str) {
        if (f5146a.add(str)) {
            f5147b += ", " + str;
        }
    }
}
