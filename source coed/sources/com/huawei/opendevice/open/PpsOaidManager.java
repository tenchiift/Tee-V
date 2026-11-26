package com.huawei.opendevice.open;

import android.content.Context;
import androidx.appcompat.view.menu.c;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.b;
import ha.v;
import ha.y;

/* JADX INFO: loaded from: classes3.dex */
public final class PpsOaidManager extends c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final byte[] f20898d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static PpsOaidManager f20899e;

    @OuterVisible
    public static PpsOaidManager getInstance(Context context) {
        PpsOaidManager ppsOaidManager;
        synchronized (f20898d) {
            try {
                if (f20899e == null) {
                    f20899e = new PpsOaidManager(context, 1);
                }
                ppsOaidManager = f20899e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ppsOaidManager;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public final String getOpenAnonymousID(String str) {
        String strC;
        synchronized (this.f1549c) {
            try {
                try {
                    strC = ((y) this.f1548b).c();
                    v.b(this.f1547a, (y) this.f1548b, Boolean.FALSE, false);
                } catch (Throwable th2) {
                    lw.c("PpsOaidManager", "getOpenAnonymousID ".concat(th2.getClass().getSimpleName()));
                    return "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return strC;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public final boolean isLimitTracking(String str) {
        boolean zA;
        synchronized (this.f1549c) {
            try {
                try {
                    zA = ((y) this.f1548b).a();
                    v.b(this.f1547a, (y) this.f1548b, Boolean.FALSE, false);
                } catch (Throwable th2) {
                    lw.c("PpsOaidManager", "isLimitTracking ".concat(th2.getClass().getSimpleName()));
                    return true;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return zA;
    }

    @OuterVisible
    public boolean isLimitTrackingForShow() {
        boolean z10;
        synchronized (this.f1549c) {
            try {
                try {
                    y yVar = (y) this.f1548b;
                    Context context = yVar.f23933b;
                    z10 = (!s.b(context) || b.a(context)) ? true : yVar.d().getBoolean("oaid_track_limit", false);
                    v.b(this.f1547a, (y) this.f1548b, Boolean.FALSE, false);
                } catch (Throwable th2) {
                    lw.c("PpsOaidManager", "isLimitTrackingForShow ".concat(th2.getClass().getSimpleName()));
                    return false;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return z10;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public final String resetAnonymousId(Boolean bool) {
        String strB;
        synchronized (this.f1549c) {
            try {
                try {
                    strB = ((y) this.f1548b).b();
                    v.b(this.f1547a, (y) this.f1548b, bool, true);
                } catch (Throwable th2) {
                    lw.c("PpsOaidManager", "resetAnonymousId ".concat(th2.getClass().getSimpleName()));
                    return "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return strB;
    }
}
