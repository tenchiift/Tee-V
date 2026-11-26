package ha;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.opendevice.open.IOaidManager;
import com.huawei.opendevice.open.PpsOaidManager;

/* JADX INFO: loaded from: classes3.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile androidx.appcompat.view.menu.c f23913a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final byte[] f23914b = new byte[0];

    public static IOaidManager a(Context context) {
        if (f23913a == null) {
            synchronized (f23914b) {
                try {
                    if (f23913a == null) {
                        boolean zB = com.huawei.openalliance.ad.ppskit.s.b(context);
                        boolean zC = com.huawei.openalliance.ad.ppskit.s.a(context).c();
                        lw.b("OaidManager", "inner device: %s, chinaRom: %s", Boolean.valueOf(zB), Boolean.valueOf(zC));
                        f23913a = (zB && zC) ? l.e(context) : PpsOaidManager.getInstance(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f23913a;
    }
}
