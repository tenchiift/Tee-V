package u2;

import android.content.ComponentName;
import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class f {
    static {
        k2.k.e("PackageManagerHelper");
    }

    public static void a(Context context, Class<?> cls, boolean z10) {
        try {
            context.getPackageManager().setComponentEnabledSetting(new ComponentName(context, cls.getName()), z10 ? 1 : 2, 1);
            k2.k.c().a(new Throwable[0]);
        } catch (Exception e10) {
            k2.k.c().a(e10);
        }
    }
}
