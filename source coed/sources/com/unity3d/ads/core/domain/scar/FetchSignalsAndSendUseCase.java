package com.unity3d.ads.core.domain.scar;

import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.TokenConfiguration;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface FetchSignalsAndSendUseCase {
    Object invoke(int i10, ByteString byteString, TokenConfiguration tokenConfiguration, d<? super r> dVar);
}
