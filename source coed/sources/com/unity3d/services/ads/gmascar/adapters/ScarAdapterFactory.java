package com.unity3d.services.ads.gmascar.adapters;

import a0.a;
import com.unity3d.scar.adapter.common.b;
import com.unity3d.scar.adapter.common.c;
import com.unity3d.scar.adapter.common.d;
import com.unity3d.scar.adapter.common.e;
import com.unity3d.scar.adapter.common.i;
import com.unity3d.services.ads.gmascar.finder.ScarAdapterVersion;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.properties.SdkProperties;

/* JADX INFO: loaded from: classes3.dex */
public class ScarAdapterFactory {

    /* JADX INFO: renamed from: com.unity3d.services.ads.gmascar.adapters.ScarAdapterFactory$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$unity3d$services$ads$gmascar$finder$ScarAdapterVersion;

        static {
            int[] iArr = new int[ScarAdapterVersion.values().length];
            $SwitchMap$com$unity3d$services$ads$gmascar$finder$ScarAdapterVersion = iArr;
            try {
                iArr[ScarAdapterVersion.V21.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$unity3d$services$ads$gmascar$finder$ScarAdapterVersion[ScarAdapterVersion.V23.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$unity3d$services$ads$gmascar$finder$ScarAdapterVersion[ScarAdapterVersion.NA.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private void reportAdapterFailure(ScarAdapterVersion scarAdapterVersion, d<i> dVar) {
        String strB = a.b("SCAR version ", scarAdapterVersion.name(), " is not supported.");
        dVar.handleError(new b(c.f21183g, strB, new Object[0]));
        DeviceLog.debug(strB);
    }

    public e createScarAdapter(ScarAdapterVersion scarAdapterVersion, d<i> dVar) {
        int i10 = AnonymousClass1.$SwitchMap$com$unity3d$services$ads$gmascar$finder$ScarAdapterVersion[scarAdapterVersion.ordinal()];
        if (i10 == 1) {
            String versionName = SdkProperties.getVersionName();
            mb.a aVar = new mb.a(dVar);
            jb.a aVar2 = new jb.a(versionName, 0);
            nb.a aVar3 = new nb.a();
            aVar3.f28958a = aVar2;
            aVar.f28270e = aVar3;
            pb.b bVar = new pb.b();
            bVar.f30931a = aVar3;
            aVar.f21203a = bVar;
            return aVar;
        }
        if (i10 != 2) {
            reportAdapterFailure(scarAdapterVersion, dVar);
            return null;
        }
        String versionName2 = SdkProperties.getVersionName();
        qb.a aVar4 = new qb.a(dVar);
        jb.a aVar5 = new jb.a(versionName2, 0);
        rb.a aVar6 = new rb.a();
        aVar6.f32132a = aVar5;
        aVar4.f31625e = aVar6;
        tb.b bVar2 = new tb.b();
        bVar2.f34417a = aVar6;
        aVar4.f21203a = bVar2;
        return aVar4;
    }
}
