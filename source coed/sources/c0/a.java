package c0;

import android.content.Context;
import androidx.appcompat.view.menu.r;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.lang.String] */
    public static String a(int i10, Context context) {
        if (i10 == -1) {
            return "UNKNOWN";
        }
        try {
            i10 = context.getResources().getResourceEntryName(i10);
            return i10;
        } catch (Exception unused) {
            return r.f(i10, aw.f3do);
        }
    }
}
