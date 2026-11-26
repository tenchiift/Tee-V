package com.unity3d.ads.core.domain;

import com.google.protobuf.ByteString;
import gatewayprotocol.v1.AdDataRefreshResponseOuterClass;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface Refresh {
    Object invoke(ByteString byteString, ByteString byteString2, d<? super AdDataRefreshResponseOuterClass.AdDataRefreshResponse> dVar);
}
