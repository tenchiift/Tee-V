package com.unity3d.ads.core.domain;

import com.unity3d.ads.MediationInfo;
import gatewayprotocol.v1.MediationInfoOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public interface MediationInfoConverter {
    MediationInfoOuterClass.MediationInfo invoke(MediationInfo mediationInfo);
}
