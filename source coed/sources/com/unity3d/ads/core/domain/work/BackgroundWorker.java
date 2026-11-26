package com.unity3d.ads.core.domain.work;

import android.content.Context;
import androidx.work.ListenableWorker;
import k2.m;
import k2.q;
import kotlin.jvm.internal.g;
import l2.j;

/* JADX INFO: loaded from: classes3.dex */
public final class BackgroundWorker {
    public static final Companion Companion = new Companion(null);
    public static final String TAG = "UnityAdsBackgroundWorker";
    private final q workManager;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public BackgroundWorker(Context context) {
        this.workManager = j.c(context);
    }

    public final q getWorkManager() {
        return this.workManager;
    }

    public final <T extends UniversalRequestJob> void invoke(UniversalRequestWorkerData universalRequestWorkerData) {
        m.a aVar = new m.a(ListenableWorker.class);
        aVar.f26199b.f34070e = universalRequestWorkerData.invoke();
        aVar.f26200c.add(TAG);
        getWorkManager().a(aVar.a());
    }
}
