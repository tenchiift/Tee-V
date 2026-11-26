package tf;

import android.content.Context;
import android.net.Uri;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class e {
    public static File a(Context context) {
        String str;
        String strA = jf.a.a();
        if (strA.equals(context.getPackageName())) {
            str = "tracer";
        } else {
            str = "tracer-" + Uri.encode(strA.replace(':', '-'));
        }
        return new File(context.getCacheDir(), str);
    }
}
