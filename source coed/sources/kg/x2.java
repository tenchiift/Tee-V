package kg;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class x2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final CopyOnWriteArrayList<String> f26973a = new CopyOnWriteArrayList<>();

    public static void a(Activity activity, String str, cg.z zVar, pc.a aVar) {
        sh.h hVar = new sh.h(str, aVar, 4);
        for (Map.Entry entry : ((Map) d3.f26536g.getValue()).entrySet()) {
            d3.a.C0266a c0266a = (d3.a.C0266a) entry.getValue();
            boolean zA = kotlin.jvm.internal.l.a(zVar.c(), entry.getKey());
            sh.h.d(hVar, c0266a.f26541a, null, null, false, false, null, null, null, null, Integer.valueOf((int) (((long) c0266a.f26544d) | 4278190080L)), Boolean.valueOf(zA), zA, null, null, false, new b0(zVar, entry, aVar, 1), 61950);
        }
        hVar.g(activity);
    }

    public static void b(Activity activity) {
        int i10;
        if (a.f26501h && g3.f26701k3.l(false) && (i10 = Build.VERSION.SDK_INT) >= 23) {
            CopyOnWriteArrayList<String> copyOnWriteArrayList = f26973a;
            if (copyOnWriteArrayList.addIfAbsent("android.permission.RECEIVE_BOOT_COMPLETED") && j0.a.a(activity, "android.permission.RECEIVE_BOOT_COMPLETED") == -1) {
                h0.a.f(activity, new String[]{"android.permission.RECEIVE_BOOT_COMPLETED"}, Comparator.UNDECIDABLE);
                return;
            }
            if (i10 < 29 || !copyOnWriteArrayList.addIfAbsent("android.permission.SYSTEM_ALERT_WINDOW") || Settings.canDrawOverlays(activity)) {
                return;
            }
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                activity.startActivityForResult(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + studio.scillarium.ottnavigator.b.a.a().getPackageName())), Comparator.UNDECIDABLE);
            } catch (ActivityNotFoundException unused) {
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static int c(int i10, int i11) {
        return (int) (((long) i10) | (((long) (((int) (((double) i11) * 2.55d)) << 24)) & 4278190080L));
    }
}
