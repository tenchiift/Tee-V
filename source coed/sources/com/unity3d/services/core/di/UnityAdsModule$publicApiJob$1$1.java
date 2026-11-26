package com.unity3d.services.core.di;

import cc.r;
import com.unity3d.ads.core.data.repository.DiagnosticEventRepository;
import com.unity3d.services.core.log.DeviceLog;
import kotlin.jvm.internal.m;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityAdsModule$publicApiJob$1$1 extends m implements l<Throwable, r> {
    final /* synthetic */ DiagnosticEventRepository $diagnosticEventRepository;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UnityAdsModule$publicApiJob$1$1(DiagnosticEventRepository diagnosticEventRepository) {
        super(1);
        this.$diagnosticEventRepository = diagnosticEventRepository;
    }

    @Override // pc.l
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return r.f5602a;
    }

    public final void invoke(Throwable th2) {
        try {
            this.$diagnosticEventRepository.flush();
        } catch (Throwable th3) {
            DeviceLog.error("Failed to flush diagnostic events", th3);
        }
    }
}
