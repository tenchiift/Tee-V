package com.unity3d.ads.core.domain.work;

import androidx.work.b;
import java.util.HashMap;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class UniversalRequestWorkerData {
    public static final Companion Companion = new Companion(null);
    public static final String KEY_UNIVERSAL_REQUEST_ID = "universalRequestId";
    private final String universalRequestId;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public UniversalRequestWorkerData(String str) {
        this.universalRequestId = str;
    }

    public final b invoke() throws Throwable {
        HashMap map = new HashMap();
        map.put(KEY_UNIVERSAL_REQUEST_ID, this.universalRequestId);
        b bVar = new b(map);
        b.d(bVar);
        return bVar;
    }
}
