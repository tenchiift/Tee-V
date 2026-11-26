package com.unity3d.ads.core.domain;

import com.unity3d.ads.TokenConfiguration;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface GetHeaderBiddingToken {

    public static final class DefaultImpls {
        public static /* synthetic */ Object invoke$default(GetHeaderBiddingToken getHeaderBiddingToken, int i10, TokenConfiguration tokenConfiguration, d dVar, int i11, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: invoke");
            }
            if ((i11 & 2) != 0) {
                tokenConfiguration = null;
            }
            return getHeaderBiddingToken.invoke(i10, tokenConfiguration, dVar);
        }
    }

    Object invoke(int i10, TokenConfiguration tokenConfiguration, d<? super String> dVar);
}
