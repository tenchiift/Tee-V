package com.unity3d.ads.core.domain;

import com.unity3d.ads.core.data.model.InitializationState;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface AwaitInitialization {

    public static final class DefaultImpls {
        public static /* synthetic */ Object invoke$default(AwaitInitialization awaitInitialization, long j, d dVar, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: invoke");
            }
            if ((i10 & 1) != 0) {
                j = Long.MAX_VALUE;
            }
            return awaitInitialization.invoke(j, dVar);
        }
    }

    Object invoke(long j, d<? super InitializationState> dVar);
}
