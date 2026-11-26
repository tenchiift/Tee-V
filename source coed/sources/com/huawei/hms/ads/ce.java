package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.media.IMultiMediaPlayingManager;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ce extends com.huawei.hms.ads.uiengine.b.AbstractBinderC0135b {
    private static final byte[] D = new byte[0];
    private static ce F = null;
    private static final String S = "MultiMPlayingManagerPro";
    private Context L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private IMultiMediaPlayingManager f12697a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map<Long, cd> f12698b = new HashMap();

    private ce(Context context) {
        this.L = context;
    }

    public static ce Code(Context context) {
        return V(context);
    }

    private Long I(com.huawei.hms.ads.uiengine.a aVar) {
        if (aVar == null) {
            return null;
        }
        try {
            return Long.valueOf(aVar.Code());
        } catch (Throwable th2) {
            ex.V(S, "get id err: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    private static ce V(Context context) {
        ce ceVar;
        synchronized (D) {
            try {
                if (F == null) {
                    F = new ce(context);
                }
                ceVar = F;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ceVar;
    }

    private cd Z(com.huawei.hms.ads.uiengine.a aVar) {
        cd cdVar;
        try {
            long jCode = aVar.Code();
            if (this.f12698b.containsKey(Long.valueOf(jCode))) {
                cdVar = this.f12698b.get(Long.valueOf(jCode));
            } else {
                cd cdVar2 = new cd(this.L, aVar);
                this.f12698b.put(Long.valueOf(jCode), cdVar2);
                cdVar = cdVar2;
            }
            if (ex.Code()) {
                ex.Code(S, "getProxy = %s, proxy = %s", Long.valueOf(jCode), cdVar);
            }
            return cdVar;
        } catch (Throwable th2) {
            ex.V(S, "getProxy err: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    @Override // com.huawei.hms.ads.uiengine.b
    public void Code(com.huawei.hms.ads.uiengine.a aVar) {
        Long lI = I(aVar);
        ex.V(S, "removeAgent %s", lI);
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.f12697a;
        if (iMultiMediaPlayingManager != null) {
            iMultiMediaPlayingManager.Code(Z(aVar));
        }
        if (lI != null) {
            this.f12698b.remove(lI);
        }
    }

    public void Code(IMultiMediaPlayingManager iMultiMediaPlayingManager) {
        this.f12697a = iMultiMediaPlayingManager;
    }

    @Override // com.huawei.hms.ads.uiengine.b
    public void Code(String str, com.huawei.hms.ads.uiengine.a aVar) {
        ex.V(S, "autoPlay %s", I(aVar));
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.f12697a;
        if (iMultiMediaPlayingManager != null) {
            iMultiMediaPlayingManager.Code(str, Z(aVar));
        }
    }

    @Override // com.huawei.hms.ads.uiengine.b
    public void I(String str, com.huawei.hms.ads.uiengine.a aVar) {
        ex.V(S, "stop %s", I(aVar));
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.f12697a;
        if (iMultiMediaPlayingManager != null) {
            iMultiMediaPlayingManager.I(str, Z(aVar));
        }
    }

    @Override // com.huawei.hms.ads.uiengine.b
    public void V(com.huawei.hms.ads.uiengine.a aVar) {
        ex.V(S, "removeListeners %s", I(aVar));
        cd cdVarZ = Z(aVar);
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.f12697a;
        if (iMultiMediaPlayingManager != null) {
            iMultiMediaPlayingManager.V(cdVarZ);
        }
    }

    @Override // com.huawei.hms.ads.uiengine.b
    public void V(String str, com.huawei.hms.ads.uiengine.a aVar) {
        ex.V(S, "manualPlay %s", I(aVar));
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.f12697a;
        if (iMultiMediaPlayingManager != null) {
            iMultiMediaPlayingManager.V(str, Z(aVar));
        }
    }

    @Override // com.huawei.hms.ads.uiengine.b
    public void Z(String str, com.huawei.hms.ads.uiengine.a aVar) {
        ex.V(S, "pause %s", I(aVar));
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.f12697a;
        if (iMultiMediaPlayingManager != null) {
            iMultiMediaPlayingManager.Z(str, Z(aVar));
        }
    }
}
