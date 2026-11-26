package com.unity3d.ads.core.domain;

import com.unity3d.ads.core.data.datasource.AndroidAppSetIdDataSource;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidHandleGatewayUniversalResponse implements HandleGatewayUniversalResponse {
    private final AndroidAppSetIdDataSource appSetIdDataSource;
    private final DeviceInfoRepository deviceInfoRepository;
    private final SessionRepository sessionRepository;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse", f = "AndroidHandleGatewayUniversalResponse.kt", l = {44, 50, 53}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidHandleGatewayUniversalResponse.this.invoke(null, this);
        }
    }

    public AndroidHandleGatewayUniversalResponse(SessionRepository sessionRepository, DeviceInfoRepository deviceInfoRepository, AndroidAppSetIdDataSource androidAppSetIdDataSource) {
        this.sessionRepository = sessionRepository;
        this.deviceInfoRepository = deviceInfoRepository;
        this.appSetIdDataSource = androidAppSetIdDataSource;
    }

    /* JADX WARN: Code duplicated, block: B:50:0x0125 A[PHI: r1 r13
      0x0125: PHI (r1v8 com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse) = 
      (r1v7 com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse)
      (r1v7 com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse)
      (r1v13 com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse)
     binds: [B:46:0x0110, B:48:0x0122, B:16:0x0036] A[DONT_GENERATE, DONT_INLINE]
      0x0125: PHI (r13v5 gatewayprotocol.v1.MutableDataOuterClass$MutableData) = 
      (r13v3 gatewayprotocol.v1.MutableDataOuterClass$MutableData)
      (r13v3 gatewayprotocol.v1.MutableDataOuterClass$MutableData)
      (r13v12 gatewayprotocol.v1.MutableDataOuterClass$MutableData)
     binds: [B:46:0x0110, B:48:0x0122, B:16:0x0036] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:52:0x012b  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x00f9, code lost:
    
        if (r14.setPrivacy(r1, r0) == r5) goto L54;
     */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x013c, code lost:
    
        if (r14.setPrivacyFsm(r13, r0) == r5) goto L54;
     */
    @Override // com.unity3d.ads.core.domain.HandleGatewayUniversalResponse
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object invoke(gatewayprotocol.v1.UniversalResponseOuterClass.UniversalResponse r13, gc.d<? super cc.r> r14) throws com.unity3d.ads.core.data.model.exception.GatewayException {
        /*
            Method dump skipped, instruction units count: 325
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse.invoke(gatewayprotocol.v1.UniversalResponseOuterClass$UniversalResponse, gc.d):java.lang.Object");
    }
}
