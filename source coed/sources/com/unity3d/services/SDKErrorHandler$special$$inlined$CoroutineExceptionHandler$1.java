package com.unity3d.services;

import com.unity3d.services.core.log.DeviceLog;
import gc.a;
import gc.f;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class SDKErrorHandler$special$$inlined$CoroutineExceptionHandler$1 extends a implements z {
    public SDKErrorHandler$special$$inlined$CoroutineExceptionHandler$1(z.a aVar) {
        super(aVar);
    }

    @Override // zc.z
    public void handleException(f fVar, Throwable th2) {
        DeviceLog.error("SDKErrorHandler encountered an exception: %s", th2);
    }
}
