package mf;

import android.content.Context;
import android.net.Uri;
import java.io.File;
import ru.ok.tracer.minidump.Minidump;

/* JADX INFO: loaded from: classes.dex */
public final class q {
    public static boolean a() {
        try {
            Minidump.getInstance();
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static File b(Context context) {
        String str;
        String strA = jf.a.a();
        if (strA.equals(context.getPackageName())) {
            str = "tracer";
        } else {
            str = "tracer-" + Uri.encode(strA.replace(':', '-'));
        }
        return nc.d.B(new File(context.getCacheDir(), str), "minidump");
    }

    public static void c(Context context) {
        try {
            File fileB = b(context);
            gf.a.b(fileB);
            Minidump.getInstance().installMinidumpWriter(fileB.getPath());
        } catch (Throwable unused) {
        }
    }
}
