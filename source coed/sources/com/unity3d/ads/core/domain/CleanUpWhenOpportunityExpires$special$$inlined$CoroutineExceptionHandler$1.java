package com.unity3d.ads.core.domain;

import com.unity3d.services.core.log.DeviceLog;
import gc.f;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1 extends gc.a implements z {
    public CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1(z.a aVar) {
        super(aVar);
    }

    @Override // zc.z
    public void handleException(f fVar, Throwable th2) {
        DeviceLog.debug("CleanUpExpiredOpportunity: " + th2.getMessage());
    }
}
