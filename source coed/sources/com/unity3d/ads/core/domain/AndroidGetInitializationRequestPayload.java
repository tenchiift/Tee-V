package com.unity3d.ads.core.domain;

import cc.l;
import com.google.protobuf.ByteString;
import com.google.protobuf.kotlin.ByteStringsKt;
import com.unity3d.ads.UnityAds;
import com.unity3d.ads.core.configuration.MediationInitBlobMetadataReader;
import com.unity3d.ads.core.data.datasource.InstallReferrerDataSource;
import com.unity3d.ads.core.data.model.InitializationConfigurationInternal;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.LegacyUserConsentRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.services.core.device.Storage;
import com.unity3d.services.core.device.StorageManager;
import dc.s;
import gatewayprotocol.v1.ClientInfoOuterClass;
import gatewayprotocol.v1.InitializationDeviceInfoKt;
import gatewayprotocol.v1.InitializationRequestKt;
import gatewayprotocol.v1.InitializationRequestOuterClass;
import gatewayprotocol.v1.StaticDeviceInfoOuterClass;
import gc.d;
import ic.c;
import ic.e;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.o;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidGetInitializationRequestPayload implements GetInitializationRequestPayload {
    private static final String BLOB_EXTRA_KEY = "uads_init_blob";
    public static final Companion Companion = new Companion(null);
    private final DeviceInfoRepository deviceInfoRepository;
    private final GetClientInfo getClientInfo;
    private final InstallReferrerDataSource installReferrerDataSource;
    private final LegacyUserConsentRepository legacyUserConsentRepository;
    private final MediationInitBlobMetadataReader mediationInitBlobMetadataReader;
    private final SessionRepository sessionRepository;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload", f = "AndroidGetInitializationRequestPayload.kt", l = {30, 31, 39, 40, 51, 56, 61, 66, 81, 105}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidGetInitializationRequestPayload.this.invoke(this);
        }
    }

    public AndroidGetInitializationRequestPayload(GetClientInfo getClientInfo, SessionRepository sessionRepository, DeviceInfoRepository deviceInfoRepository, LegacyUserConsentRepository legacyUserConsentRepository, MediationInitBlobMetadataReader mediationInitBlobMetadataReader, InstallReferrerDataSource installReferrerDataSource) {
        this.getClientInfo = getClientInfo;
        this.sessionRepository = sessionRepository;
        this.deviceInfoRepository = deviceInfoRepository;
        this.legacyUserConsentRepository = legacyUserConsentRepository;
        this.mediationInitBlobMetadataReader = mediationInitBlobMetadataReader;
        this.installReferrerDataSource = installReferrerDataSource;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x034d  */
    /* JADX WARN: Code duplicated, block: B:104:0x0351  */
    /* JADX WARN: Code duplicated, block: B:107:0x0356  */
    /* JADX WARN: Code duplicated, block: B:110:0x0361  */
    /* JADX WARN: Code duplicated, block: B:114:0x0376  */
    /* JADX WARN: Code duplicated, block: B:120:0x0391  */
    /* JADX WARN: Code duplicated, block: B:122:0x03a1  */
    /* JADX WARN: Code duplicated, block: B:125:0x03a6  */
    /* JADX WARN: Code duplicated, block: B:127:0x03a9  */
    /* JADX WARN: Code duplicated, block: B:130:0x03ae  */
    /* JADX WARN: Code duplicated, block: B:135:0x03c2  */
    /* JADX WARN: Code duplicated, block: B:138:0x03d5  */
    /* JADX WARN: Code duplicated, block: B:141:0x03da  */
    /* JADX WARN: Code duplicated, block: B:145:0x03e4  */
    /* JADX WARN: Code duplicated, block: B:34:0x0139  */
    /* JADX WARN: Code duplicated, block: B:42:0x016f  */
    /* JADX WARN: Code duplicated, block: B:45:0x017f  */
    /* JADX WARN: Code duplicated, block: B:49:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:53:0x01fd  */
    /* JADX WARN: Code duplicated, block: B:57:0x0299  */
    /* JADX WARN: Code duplicated, block: B:60:0x029f  */
    /* JADX WARN: Code duplicated, block: B:64:0x02b5 A[PHI: r1 r3 r8 r9
      0x02b5: PHI (r1v71 java.lang.Object) = (r1v70 java.lang.Object), (r1v1 java.lang.Object) binds: [B:62:0x02b1, B:16:0x0070] A[DONT_GENERATE, DONT_INLINE]
      0x02b5: PHI (r3v27 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r3v24 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r3v29 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:62:0x02b1, B:16:0x0070] A[DONT_GENERATE, DONT_INLINE]
      0x02b5: PHI (r8v21 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r8v18 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r8v23 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:62:0x02b1, B:16:0x0070] A[DONT_GENERATE, DONT_INLINE]
      0x02b5: PHI (r9v19 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload) = 
      (r9v16 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
      (r9v21 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
     binds: [B:62:0x02b1, B:16:0x0070] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:66:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:70:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:72:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:76:0x02db A[PHI: r1 r3 r8 r9
      0x02db: PHI (r1v75 java.lang.Object) = (r1v74 java.lang.Object), (r1v1 java.lang.Object) binds: [B:74:0x02d7, B:15:0x005f] A[DONT_GENERATE, DONT_INLINE]
      0x02db: PHI (r3v30 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r3v27 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r3v32 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:74:0x02d7, B:15:0x005f] A[DONT_GENERATE, DONT_INLINE]
      0x02db: PHI (r8v24 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r8v21 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r8v26 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:74:0x02d7, B:15:0x005f] A[DONT_GENERATE, DONT_INLINE]
      0x02db: PHI (r9v22 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload) = 
      (r9v19 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
      (r9v24 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
     binds: [B:74:0x02d7, B:15:0x005f] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:78:0x02e3  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:82:0x02fa A[PHI: r1 r3 r8 r9
      0x02fa: PHI (r1v79 java.lang.Object) = (r1v78 java.lang.Object), (r1v1 java.lang.Object) binds: [B:80:0x02f6, B:14:0x004e] A[DONT_GENERATE, DONT_INLINE]
      0x02fa: PHI (r3v33 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r3v30 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r3v35 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:80:0x02f6, B:14:0x004e] A[DONT_GENERATE, DONT_INLINE]
      0x02fa: PHI (r8v27 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r8v24 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r8v29 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:80:0x02f6, B:14:0x004e] A[DONT_GENERATE, DONT_INLINE]
      0x02fa: PHI (r9v25 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload) = 
      (r9v22 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
      (r9v27 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
     binds: [B:80:0x02f6, B:14:0x004e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:84:0x0302  */
    /* JADX WARN: Code duplicated, block: B:87:0x030d  */
    /* JADX WARN: Code duplicated, block: B:90:0x0318  */
    /* JADX WARN: Code duplicated, block: B:93:0x0327  */
    /* JADX WARN: Code duplicated, block: B:97:0x0342 A[PHI: r1 r3 r8 r9
      0x0342: PHI (r1v91 java.lang.Object) = (r1v88 java.lang.Object), (r1v1 java.lang.Object) binds: [B:95:0x033e, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]
      0x0342: PHI (r3v36 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r3v33 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r3v38 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:95:0x033e, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]
      0x0342: PHI (r8v30 gatewayprotocol.v1.InitializationRequestKt$Dsl) = (r8v27 gatewayprotocol.v1.InitializationRequestKt$Dsl), (r8v32 gatewayprotocol.v1.InitializationRequestKt$Dsl) binds: [B:95:0x033e, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]
      0x0342: PHI (r9v28 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload) = 
      (r9v25 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
      (r9v30 com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload)
     binds: [B:95:0x033e, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:99:0x0347  */
    @Override // com.unity3d.ads.core.domain.GetInitializationRequestPayload
    public Object invoke(d<? super InitializationRequestOuterClass.InitializationRequest> dVar) {
        AnonymousClass1 anonymousClass1;
        InitializationRequestKt.Dsl dsl_create;
        boolean z10;
        AndroidGetInitializationRequestPayload androidGetInitializationRequestPayload;
        InitializationRequestKt.Dsl dsl;
        InitializationRequestKt.Dsl dsl2;
        InitializationRequestKt.Dsl dsl3;
        AndroidGetInitializationRequestPayload androidGetInitializationRequestPayload2;
        String analyticsUserId;
        InitializationDeviceInfoKt.Dsl dsl_create2;
        InitializationDeviceInfoKt.Dsl dsl4;
        InitializationRequestKt.Dsl dsl5;
        InitializationRequestKt.Dsl dsl6;
        InitializationDeviceInfoKt.Dsl dsl7;
        InitializationRequestKt.Dsl dsl8;
        InitializationRequestKt.Dsl dsl9;
        AndroidGetInitializationRequestPayload androidGetInitializationRequestPayload3;
        InitializationRequestKt.Dsl dsl10;
        InitializationRequestKt.Dsl dsl11;
        InitializationDeviceInfoKt.Dsl dsl12;
        InitializationDeviceInfoKt.Dsl dsl13;
        final InitializationRequestKt.Dsl dsl14;
        InitializationRequestKt.Dsl dsl15;
        ByteString byteString;
        String str;
        boolean z11;
        ByteString byteString2;
        ByteString byteString3;
        String legacyFlowUserConsent;
        String unityInstallationId;
        String unityMegaSessionId;
        String str2;
        String str3;
        InitializationConfigurationInternal initializationConfiguration;
        InitializationRequestKt.Dsl dsl16;
        Object obj;
        String str4;
        ByteString byteStringUtf8;
        Map<String, String> extras;
        String str5;
        ByteString byteStringUtf9;
        String userIdentifier;
        InitializationRequestOuterClass.InstallReferrer installReferrer;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object objInvoke = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        hc.a aVar = hc.a.f23978a;
        switch (i11) {
            case 0:
                l.a(objInvoke);
                dsl_create = InitializationRequestKt.Dsl.Companion._create(InitializationRequestOuterClass.InitializationRequest.newBuilder());
                Storage storage = StorageManager.getStorage(StorageManager.StorageType.PRIVATE);
                if (storage.readStorage()) {
                    Object obj2 = storage.get("configuration.hasInitialized");
                    Boolean bool = obj2 instanceof Boolean ? (Boolean) obj2 : null;
                    if (bool != null ? bool.booleanValue() : false) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                } else {
                    z10 = false;
                }
                dsl_create.setIsFirstInit(!z10);
                GetClientInfo getClientInfo = this.getClientInfo;
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = dsl_create;
                anonymousClass1.L$2 = dsl_create;
                anonymousClass1.L$3 = dsl_create;
                anonymousClass1.label = 1;
                objInvoke = getClientInfo.invoke(anonymousClass1);
                if (objInvoke != aVar) {
                    androidGetInitializationRequestPayload = this;
                    dsl = dsl_create;
                    dsl2 = dsl;
                    dsl_create.setClientInfo((ClientInfoOuterClass.ClientInfo) objInvoke);
                    DeviceInfoRepository deviceInfoRepository = androidGetInitializationRequestPayload.deviceInfoRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload;
                    anonymousClass1.L$1 = dsl2;
                    anonymousClass1.L$2 = dsl;
                    anonymousClass1.L$3 = dsl;
                    anonymousClass1.label = 2;
                    objInvoke = deviceInfoRepository.getIdfi(anonymousClass1);
                    if (objInvoke != aVar) {
                        dsl3 = dsl;
                        androidGetInitializationRequestPayload2 = androidGetInitializationRequestPayload;
                        dsl3.setIdfi((String) objInvoke);
                        analyticsUserId = androidGetInitializationRequestPayload2.deviceInfoRepository.getAnalyticsUserId();
                        if (analyticsUserId != null) {
                            dsl.setAnalyticsUserId(analyticsUserId);
                        }
                        dsl.setSessionId(androidGetInitializationRequestPayload2.sessionRepository.getSessionId());
                        dsl_create2 = InitializationDeviceInfoKt.Dsl.Companion._create(InitializationRequestOuterClass.InitializationDeviceInfo.newBuilder());
                        dsl_create2.setBundleId(androidGetInitializationRequestPayload2.deviceInfoRepository.getAppName());
                        dsl_create2.setDeviceModel(androidGetInitializationRequestPayload2.deviceInfoRepository.getModel());
                        dsl_create2.setDeviceMake(androidGetInitializationRequestPayload2.deviceInfoRepository.getManufacturer());
                        dsl_create2.setOsVersion(androidGetInitializationRequestPayload2.deviceInfoRepository.getOsVersion());
                        DeviceInfoRepository deviceInfoRepository2 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                        anonymousClass1.L$1 = dsl2;
                        anonymousClass1.L$2 = dsl;
                        anonymousClass1.L$3 = dsl_create2;
                        anonymousClass1.L$4 = dsl;
                        anonymousClass1.L$5 = dsl_create2;
                        anonymousClass1.L$6 = dsl_create2;
                        anonymousClass1.label = 3;
                        objInvoke = deviceInfoRepository2.staticDeviceInfo(anonymousClass1);
                        if (objInvoke != aVar) {
                            dsl4 = dsl_create2;
                            dsl5 = dsl;
                            dsl6 = dsl2;
                            dsl7 = dsl4;
                            dsl8 = dsl5;
                            dsl_create2.setTotalDiskSpace(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalDiskSpace());
                            DeviceInfoRepository deviceInfoRepository3 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                            anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                            anonymousClass1.L$1 = dsl6;
                            anonymousClass1.L$2 = dsl5;
                            anonymousClass1.L$3 = dsl4;
                            anonymousClass1.L$4 = dsl8;
                            anonymousClass1.L$5 = dsl7;
                            anonymousClass1.L$6 = dsl7;
                            anonymousClass1.label = 4;
                            objInvoke = deviceInfoRepository3.staticDeviceInfo(anonymousClass1);
                            if (objInvoke != aVar) {
                                InitializationDeviceInfoKt.Dsl dsl17 = dsl4;
                                dsl9 = dsl8;
                                androidGetInitializationRequestPayload3 = androidGetInitializationRequestPayload2;
                                dsl10 = dsl6;
                                dsl11 = dsl5;
                                dsl12 = dsl17;
                                dsl13 = dsl7;
                                dsl13.setTotalRamMemory(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalRamMemory());
                                dsl7.setCurrentUiTheme(androidGetInitializationRequestPayload3.deviceInfoRepository.getCurrentUiTheme());
                                dsl7.setNetworkOperator(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getNetworkOperator());
                                dsl7.setBatteryLevel(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryLevel());
                                dsl7.setBatteryStatus(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryStatus());
                                dsl7.setSystemBootTime(androidGetInitializationRequestPayload3.deviceInfoRepository.getSystemBootTime());
                                dsl7.setLanguage(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getLanguage());
                                dsl7.setLocalList(s.h0(androidGetInitializationRequestPayload3.deviceInfoRepository.getLocaleList(), ",", null, null, null, 62));
                                dsl7.setConnectionType(androidGetInitializationRequestPayload3.deviceInfoRepository.getConnectionTypeStr());
                                dsl9.setDeviceInfo(dsl12._build());
                                DeviceInfoRepository deviceInfoRepository4 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                anonymousClass1.L$1 = dsl10;
                                anonymousClass1.L$2 = dsl11;
                                anonymousClass1.L$3 = null;
                                anonymousClass1.L$4 = null;
                                anonymousClass1.L$5 = null;
                                anonymousClass1.L$6 = null;
                                anonymousClass1.label = 5;
                                objInvoke = deviceInfoRepository4.getAuidByteString(anonymousClass1);
                                if (objInvoke != aVar) {
                                    dsl14 = dsl11;
                                    dsl15 = dsl10;
                                    byteString = (ByteString) objInvoke;
                                    if (byteString != null) {
                                        dsl14.setAuid(byteString);
                                    }
                                    DeviceInfoRepository deviceInfoRepository5 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                    anonymousClass1.L$1 = dsl15;
                                    anonymousClass1.L$2 = dsl14;
                                    anonymousClass1.label = 6;
                                    objInvoke = deviceInfoRepository5.getAuidString(anonymousClass1);
                                    if (objInvoke != aVar) {
                                        str = (String) objInvoke;
                                        if (str != null || str.length() == 0) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        if (!z11) {
                                            dsl14.setAuidString(str);
                                        }
                                        SessionRepository sessionRepository = androidGetInitializationRequestPayload3.sessionRepository;
                                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                        anonymousClass1.L$1 = dsl15;
                                        anonymousClass1.L$2 = dsl14;
                                        anonymousClass1.label = 7;
                                        objInvoke = sessionRepository.getPrivacy(anonymousClass1);
                                        if (objInvoke != aVar) {
                                            byteString2 = (ByteString) objInvoke;
                                            if (!byteString2.isEmpty()) {
                                                dsl14.setPrivacy(byteString2);
                                            }
                                            SessionRepository sessionRepository2 = androidGetInitializationRequestPayload3.sessionRepository;
                                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                            anonymousClass1.L$1 = dsl15;
                                            anonymousClass1.L$2 = dsl14;
                                            anonymousClass1.label = 8;
                                            objInvoke = sessionRepository2.getGatewayCache(anonymousClass1);
                                            if (objInvoke != aVar) {
                                                byteString3 = (ByteString) objInvoke;
                                                if (!byteString3.isEmpty()) {
                                                    dsl14.setCache(byteString3);
                                                }
                                                legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                                                if (legacyFlowUserConsent != null) {
                                                    dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                                                }
                                                unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                                                if (unityInstallationId != null) {
                                                    dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                                                }
                                                unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                                                if (unityMegaSessionId != null) {
                                                    dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                                                }
                                                DeviceInfoRepository deviceInfoRepository6 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                                anonymousClass1.L$1 = dsl15;
                                                anonymousClass1.L$2 = dsl14;
                                                anonymousClass1.label = 9;
                                                objInvoke = deviceInfoRepository6.getUnityBuildGuid(anonymousClass1);
                                                if (objInvoke != aVar) {
                                                    str2 = (String) objInvoke;
                                                    if (str2 != null || str2.length() == 0) {
                                                        objInvoke = null;
                                                    }
                                                    str3 = (String) objInvoke;
                                                    if (str3 != null) {
                                                        dsl14.setUnityBuildGuid(str3);
                                                    }
                                                    initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                                                    if (initializationConfiguration != null && (extras = initializationConfiguration.getExtras()) != null) {
                                                        LinkedHashMap linkedHashMap = new LinkedHashMap(extras);
                                                        str5 = (String) linkedHashMap.remove(BLOB_EXTRA_KEY);
                                                        if (str5 != null && (byteStringUtf9 = ByteStringsKt.toByteStringUtf8(str5)) != null) {
                                                            new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                                                @Override // kotlin.jvm.internal.o, vc.i
                                                                public Object get() {
                                                                    return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                                }

                                                                @Override // kotlin.jvm.internal.o, vc.g
                                                                public void set(Object obj3) {
                                                                    ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                                }
                                                            }.set(byteStringUtf9);
                                                        }
                                                        dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap);
                                                    }
                                                    if (!dsl14.hasUadsInitBlob()) {
                                                        MediationInitBlobMetadataReader mediationInitBlobMetadataReader = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                                        obj = mediationInitBlobMetadataReader.getJsonStorage().get(mediationInitBlobMetadataReader.getKey());
                                                        if (obj == null) {
                                                            obj = null;
                                                        } else {
                                                            if (!(obj instanceof String)) {
                                                                obj = null;
                                                            }
                                                            if (obj == null) {
                                                                obj = null;
                                                            }
                                                        }
                                                        str4 = (String) obj;
                                                        if (str4 != null && (byteStringUtf8 = ByteStringsKt.toByteStringUtf8(str4)) != null) {
                                                            new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                                                @Override // kotlin.jvm.internal.o, vc.i
                                                                public Object get() {
                                                                    return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                                }

                                                                @Override // kotlin.jvm.internal.o, vc.g
                                                                public void set(Object obj3) {
                                                                    ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                                }
                                                            }.set(byteStringUtf8);
                                                        }
                                                    }
                                                    if (dsl14.getIsFirstInit()) {
                                                        InstallReferrerDataSource installReferrerDataSource = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                                        anonymousClass1.L$0 = dsl15;
                                                        anonymousClass1.L$1 = dsl14;
                                                        anonymousClass1.L$2 = null;
                                                        anonymousClass1.label = 10;
                                                        objInvoke = installReferrerDataSource.invoke(anonymousClass1);
                                                        if (objInvoke != aVar) {
                                                            dsl16 = dsl15;
                                                            installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                                            if (installReferrer != null) {
                                                                dsl14.setInstallReferrer(installReferrer);
                                                            }
                                                            dsl15 = dsl16;
                                                        }
                                                    }
                                                    userIdentifier = UnityAds.getUserIdentifier();
                                                    if (userIdentifier != null) {
                                                        dsl14.setExternalUserIdentifier(userIdentifier);
                                                    }
                                                    return dsl15._build();
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                return aVar;
            case 1:
                dsl_create = (InitializationRequestKt.Dsl) anonymousClass1.L$3;
                dsl = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl2 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                dsl_create.setClientInfo((ClientInfoOuterClass.ClientInfo) objInvoke);
                DeviceInfoRepository deviceInfoRepository7 = androidGetInitializationRequestPayload.deviceInfoRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload;
                anonymousClass1.L$1 = dsl2;
                anonymousClass1.L$2 = dsl;
                anonymousClass1.L$3 = dsl;
                anonymousClass1.label = 2;
                objInvoke = deviceInfoRepository7.getIdfi(anonymousClass1);
                if (objInvoke != aVar) {
                    dsl3 = dsl;
                    androidGetInitializationRequestPayload2 = androidGetInitializationRequestPayload;
                    dsl3.setIdfi((String) objInvoke);
                    analyticsUserId = androidGetInitializationRequestPayload2.deviceInfoRepository.getAnalyticsUserId();
                    if (analyticsUserId != null) {
                        dsl.setAnalyticsUserId(analyticsUserId);
                    }
                    dsl.setSessionId(androidGetInitializationRequestPayload2.sessionRepository.getSessionId());
                    dsl_create2 = InitializationDeviceInfoKt.Dsl.Companion._create(InitializationRequestOuterClass.InitializationDeviceInfo.newBuilder());
                    dsl_create2.setBundleId(androidGetInitializationRequestPayload2.deviceInfoRepository.getAppName());
                    dsl_create2.setDeviceModel(androidGetInitializationRequestPayload2.deviceInfoRepository.getModel());
                    dsl_create2.setDeviceMake(androidGetInitializationRequestPayload2.deviceInfoRepository.getManufacturer());
                    dsl_create2.setOsVersion(androidGetInitializationRequestPayload2.deviceInfoRepository.getOsVersion());
                    DeviceInfoRepository deviceInfoRepository8 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                    anonymousClass1.L$1 = dsl2;
                    anonymousClass1.L$2 = dsl;
                    anonymousClass1.L$3 = dsl_create2;
                    anonymousClass1.L$4 = dsl;
                    anonymousClass1.L$5 = dsl_create2;
                    anonymousClass1.L$6 = dsl_create2;
                    anonymousClass1.label = 3;
                    objInvoke = deviceInfoRepository8.staticDeviceInfo(anonymousClass1);
                    if (objInvoke != aVar) {
                        dsl4 = dsl_create2;
                        dsl5 = dsl;
                        dsl6 = dsl2;
                        dsl7 = dsl4;
                        dsl8 = dsl5;
                        dsl_create2.setTotalDiskSpace(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalDiskSpace());
                        DeviceInfoRepository deviceInfoRepository9 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                        anonymousClass1.L$1 = dsl6;
                        anonymousClass1.L$2 = dsl5;
                        anonymousClass1.L$3 = dsl4;
                        anonymousClass1.L$4 = dsl8;
                        anonymousClass1.L$5 = dsl7;
                        anonymousClass1.L$6 = dsl7;
                        anonymousClass1.label = 4;
                        objInvoke = deviceInfoRepository9.staticDeviceInfo(anonymousClass1);
                        if (objInvoke != aVar) {
                            InitializationDeviceInfoKt.Dsl dsl18 = dsl4;
                            dsl9 = dsl8;
                            androidGetInitializationRequestPayload3 = androidGetInitializationRequestPayload2;
                            dsl10 = dsl6;
                            dsl11 = dsl5;
                            dsl12 = dsl18;
                            dsl13 = dsl7;
                            dsl13.setTotalRamMemory(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalRamMemory());
                            dsl7.setCurrentUiTheme(androidGetInitializationRequestPayload3.deviceInfoRepository.getCurrentUiTheme());
                            dsl7.setNetworkOperator(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getNetworkOperator());
                            dsl7.setBatteryLevel(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryLevel());
                            dsl7.setBatteryStatus(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryStatus());
                            dsl7.setSystemBootTime(androidGetInitializationRequestPayload3.deviceInfoRepository.getSystemBootTime());
                            dsl7.setLanguage(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getLanguage());
                            dsl7.setLocalList(s.h0(androidGetInitializationRequestPayload3.deviceInfoRepository.getLocaleList(), ",", null, null, null, 62));
                            dsl7.setConnectionType(androidGetInitializationRequestPayload3.deviceInfoRepository.getConnectionTypeStr());
                            dsl9.setDeviceInfo(dsl12._build());
                            DeviceInfoRepository deviceInfoRepository10 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                            anonymousClass1.L$1 = dsl10;
                            anonymousClass1.L$2 = dsl11;
                            anonymousClass1.L$3 = null;
                            anonymousClass1.L$4 = null;
                            anonymousClass1.L$5 = null;
                            anonymousClass1.L$6 = null;
                            anonymousClass1.label = 5;
                            objInvoke = deviceInfoRepository10.getAuidByteString(anonymousClass1);
                            if (objInvoke != aVar) {
                                dsl14 = dsl11;
                                dsl15 = dsl10;
                                byteString = (ByteString) objInvoke;
                                if (byteString != null) {
                                    dsl14.setAuid(byteString);
                                }
                                DeviceInfoRepository deviceInfoRepository11 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                anonymousClass1.L$1 = dsl15;
                                anonymousClass1.L$2 = dsl14;
                                anonymousClass1.label = 6;
                                objInvoke = deviceInfoRepository11.getAuidString(anonymousClass1);
                                if (objInvoke != aVar) {
                                    str = (String) objInvoke;
                                    if (str != null) {
                                        z11 = true;
                                    } else {
                                        z11 = true;
                                    }
                                    if (!z11) {
                                        dsl14.setAuidString(str);
                                    }
                                    SessionRepository sessionRepository3 = androidGetInitializationRequestPayload3.sessionRepository;
                                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                    anonymousClass1.L$1 = dsl15;
                                    anonymousClass1.L$2 = dsl14;
                                    anonymousClass1.label = 7;
                                    objInvoke = sessionRepository3.getPrivacy(anonymousClass1);
                                    if (objInvoke != aVar) {
                                        byteString2 = (ByteString) objInvoke;
                                        if (!byteString2.isEmpty()) {
                                            dsl14.setPrivacy(byteString2);
                                        }
                                        SessionRepository sessionRepository4 = androidGetInitializationRequestPayload3.sessionRepository;
                                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                        anonymousClass1.L$1 = dsl15;
                                        anonymousClass1.L$2 = dsl14;
                                        anonymousClass1.label = 8;
                                        objInvoke = sessionRepository4.getGatewayCache(anonymousClass1);
                                        if (objInvoke != aVar) {
                                            byteString3 = (ByteString) objInvoke;
                                            if (!byteString3.isEmpty()) {
                                                dsl14.setCache(byteString3);
                                            }
                                            legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                                            if (legacyFlowUserConsent != null) {
                                                dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                                            }
                                            unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                                            if (unityInstallationId != null) {
                                                dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                                            }
                                            unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                                            if (unityMegaSessionId != null) {
                                                dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                                            }
                                            DeviceInfoRepository deviceInfoRepository12 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                            anonymousClass1.L$1 = dsl15;
                                            anonymousClass1.L$2 = dsl14;
                                            anonymousClass1.label = 9;
                                            objInvoke = deviceInfoRepository12.getUnityBuildGuid(anonymousClass1);
                                            if (objInvoke != aVar) {
                                                str2 = (String) objInvoke;
                                                if (str2 != null || str2.length() == 0) {
                                                    objInvoke = null;
                                                }
                                                str3 = (String) objInvoke;
                                                if (str3 != null) {
                                                    dsl14.setUnityBuildGuid(str3);
                                                }
                                                initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                                                if (initializationConfiguration != null) {
                                                    LinkedHashMap linkedHashMap2 = new LinkedHashMap(extras);
                                                    str5 = (String) linkedHashMap2.remove(BLOB_EXTRA_KEY);
                                                    if (str5 != null) {
                                                        new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                                            @Override // kotlin.jvm.internal.o, vc.i
                                                            public Object get() {
                                                                return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                            }

                                                            @Override // kotlin.jvm.internal.o, vc.g
                                                            public void set(Object obj3) {
                                                                ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                            }
                                                        }.set(byteStringUtf9);
                                                    }
                                                    dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap2);
                                                }
                                                if (!dsl14.hasUadsInitBlob()) {
                                                    MediationInitBlobMetadataReader mediationInitBlobMetadataReader2 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                                    obj = mediationInitBlobMetadataReader2.getJsonStorage().get(mediationInitBlobMetadataReader2.getKey());
                                                    if (obj == null) {
                                                        obj = null;
                                                    } else {
                                                        if (!(obj instanceof String)) {
                                                            obj = null;
                                                        }
                                                        if (obj == null) {
                                                            obj = null;
                                                        }
                                                    }
                                                    str4 = (String) obj;
                                                    if (str4 != null) {
                                                        new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                                            @Override // kotlin.jvm.internal.o, vc.i
                                                            public Object get() {
                                                                return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                            }

                                                            @Override // kotlin.jvm.internal.o, vc.g
                                                            public void set(Object obj3) {
                                                                ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                            }
                                                        }.set(byteStringUtf8);
                                                    }
                                                }
                                                if (dsl14.getIsFirstInit()) {
                                                    InstallReferrerDataSource installReferrerDataSource2 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                                    anonymousClass1.L$0 = dsl15;
                                                    anonymousClass1.L$1 = dsl14;
                                                    anonymousClass1.L$2 = null;
                                                    anonymousClass1.label = 10;
                                                    objInvoke = installReferrerDataSource2.invoke(anonymousClass1);
                                                    if (objInvoke != aVar) {
                                                        dsl16 = dsl15;
                                                        installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                                        if (installReferrer != null) {
                                                            dsl14.setInstallReferrer(installReferrer);
                                                        }
                                                        dsl15 = dsl16;
                                                    }
                                                }
                                                userIdentifier = UnityAds.getUserIdentifier();
                                                if (userIdentifier != null) {
                                                    dsl14.setExternalUserIdentifier(userIdentifier);
                                                }
                                                return dsl15._build();
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                return aVar;
            case 2:
                dsl3 = (InitializationRequestKt.Dsl) anonymousClass1.L$3;
                dsl = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl2 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                androidGetInitializationRequestPayload2 = androidGetInitializationRequestPayload;
                dsl3.setIdfi((String) objInvoke);
                analyticsUserId = androidGetInitializationRequestPayload2.deviceInfoRepository.getAnalyticsUserId();
                if (analyticsUserId != null) {
                    dsl.setAnalyticsUserId(analyticsUserId);
                }
                dsl.setSessionId(androidGetInitializationRequestPayload2.sessionRepository.getSessionId());
                dsl_create2 = InitializationDeviceInfoKt.Dsl.Companion._create(InitializationRequestOuterClass.InitializationDeviceInfo.newBuilder());
                dsl_create2.setBundleId(androidGetInitializationRequestPayload2.deviceInfoRepository.getAppName());
                dsl_create2.setDeviceModel(androidGetInitializationRequestPayload2.deviceInfoRepository.getModel());
                dsl_create2.setDeviceMake(androidGetInitializationRequestPayload2.deviceInfoRepository.getManufacturer());
                dsl_create2.setOsVersion(androidGetInitializationRequestPayload2.deviceInfoRepository.getOsVersion());
                DeviceInfoRepository deviceInfoRepository13 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                anonymousClass1.L$1 = dsl2;
                anonymousClass1.L$2 = dsl;
                anonymousClass1.L$3 = dsl_create2;
                anonymousClass1.L$4 = dsl;
                anonymousClass1.L$5 = dsl_create2;
                anonymousClass1.L$6 = dsl_create2;
                anonymousClass1.label = 3;
                objInvoke = deviceInfoRepository13.staticDeviceInfo(anonymousClass1);
                if (objInvoke != aVar) {
                    dsl4 = dsl_create2;
                    dsl5 = dsl;
                    dsl6 = dsl2;
                    dsl7 = dsl4;
                    dsl8 = dsl5;
                    dsl_create2.setTotalDiskSpace(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalDiskSpace());
                    DeviceInfoRepository deviceInfoRepository14 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                    anonymousClass1.L$1 = dsl6;
                    anonymousClass1.L$2 = dsl5;
                    anonymousClass1.L$3 = dsl4;
                    anonymousClass1.L$4 = dsl8;
                    anonymousClass1.L$5 = dsl7;
                    anonymousClass1.L$6 = dsl7;
                    anonymousClass1.label = 4;
                    objInvoke = deviceInfoRepository14.staticDeviceInfo(anonymousClass1);
                    if (objInvoke != aVar) {
                        InitializationDeviceInfoKt.Dsl dsl19 = dsl4;
                        dsl9 = dsl8;
                        androidGetInitializationRequestPayload3 = androidGetInitializationRequestPayload2;
                        dsl10 = dsl6;
                        dsl11 = dsl5;
                        dsl12 = dsl19;
                        dsl13 = dsl7;
                        dsl13.setTotalRamMemory(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalRamMemory());
                        dsl7.setCurrentUiTheme(androidGetInitializationRequestPayload3.deviceInfoRepository.getCurrentUiTheme());
                        dsl7.setNetworkOperator(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getNetworkOperator());
                        dsl7.setBatteryLevel(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryLevel());
                        dsl7.setBatteryStatus(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryStatus());
                        dsl7.setSystemBootTime(androidGetInitializationRequestPayload3.deviceInfoRepository.getSystemBootTime());
                        dsl7.setLanguage(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getLanguage());
                        dsl7.setLocalList(s.h0(androidGetInitializationRequestPayload3.deviceInfoRepository.getLocaleList(), ",", null, null, null, 62));
                        dsl7.setConnectionType(androidGetInitializationRequestPayload3.deviceInfoRepository.getConnectionTypeStr());
                        dsl9.setDeviceInfo(dsl12._build());
                        DeviceInfoRepository deviceInfoRepository15 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                        anonymousClass1.L$1 = dsl10;
                        anonymousClass1.L$2 = dsl11;
                        anonymousClass1.L$3 = null;
                        anonymousClass1.L$4 = null;
                        anonymousClass1.L$5 = null;
                        anonymousClass1.L$6 = null;
                        anonymousClass1.label = 5;
                        objInvoke = deviceInfoRepository15.getAuidByteString(anonymousClass1);
                        if (objInvoke != aVar) {
                            dsl14 = dsl11;
                            dsl15 = dsl10;
                            byteString = (ByteString) objInvoke;
                            if (byteString != null) {
                                dsl14.setAuid(byteString);
                            }
                            DeviceInfoRepository deviceInfoRepository16 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                            anonymousClass1.L$1 = dsl15;
                            anonymousClass1.L$2 = dsl14;
                            anonymousClass1.label = 6;
                            objInvoke = deviceInfoRepository16.getAuidString(anonymousClass1);
                            if (objInvoke != aVar) {
                                str = (String) objInvoke;
                                if (str != null) {
                                    z11 = true;
                                } else {
                                    z11 = true;
                                }
                                if (!z11) {
                                    dsl14.setAuidString(str);
                                }
                                SessionRepository sessionRepository5 = androidGetInitializationRequestPayload3.sessionRepository;
                                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                anonymousClass1.L$1 = dsl15;
                                anonymousClass1.L$2 = dsl14;
                                anonymousClass1.label = 7;
                                objInvoke = sessionRepository5.getPrivacy(anonymousClass1);
                                if (objInvoke != aVar) {
                                    byteString2 = (ByteString) objInvoke;
                                    if (!byteString2.isEmpty()) {
                                        dsl14.setPrivacy(byteString2);
                                    }
                                    SessionRepository sessionRepository6 = androidGetInitializationRequestPayload3.sessionRepository;
                                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                    anonymousClass1.L$1 = dsl15;
                                    anonymousClass1.L$2 = dsl14;
                                    anonymousClass1.label = 8;
                                    objInvoke = sessionRepository6.getGatewayCache(anonymousClass1);
                                    if (objInvoke != aVar) {
                                        byteString3 = (ByteString) objInvoke;
                                        if (!byteString3.isEmpty()) {
                                            dsl14.setCache(byteString3);
                                        }
                                        legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                                        if (legacyFlowUserConsent != null) {
                                            dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                                        }
                                        unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                                        if (unityInstallationId != null) {
                                            dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                                        }
                                        unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                                        if (unityMegaSessionId != null) {
                                            dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                                        }
                                        DeviceInfoRepository deviceInfoRepository17 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                        anonymousClass1.L$1 = dsl15;
                                        anonymousClass1.L$2 = dsl14;
                                        anonymousClass1.label = 9;
                                        objInvoke = deviceInfoRepository17.getUnityBuildGuid(anonymousClass1);
                                        if (objInvoke != aVar) {
                                            str2 = (String) objInvoke;
                                            if (str2 != null || str2.length() == 0) {
                                                objInvoke = null;
                                            }
                                            str3 = (String) objInvoke;
                                            if (str3 != null) {
                                                dsl14.setUnityBuildGuid(str3);
                                            }
                                            initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                                            if (initializationConfiguration != null) {
                                                LinkedHashMap linkedHashMap3 = new LinkedHashMap(extras);
                                                str5 = (String) linkedHashMap3.remove(BLOB_EXTRA_KEY);
                                                if (str5 != null) {
                                                    new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                                        @Override // kotlin.jvm.internal.o, vc.i
                                                        public Object get() {
                                                            return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                        }

                                                        @Override // kotlin.jvm.internal.o, vc.g
                                                        public void set(Object obj3) {
                                                            ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                        }
                                                    }.set(byteStringUtf9);
                                                }
                                                dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap3);
                                            }
                                            if (!dsl14.hasUadsInitBlob()) {
                                                MediationInitBlobMetadataReader mediationInitBlobMetadataReader3 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                                obj = mediationInitBlobMetadataReader3.getJsonStorage().get(mediationInitBlobMetadataReader3.getKey());
                                                if (obj == null) {
                                                    obj = null;
                                                } else {
                                                    if (!(obj instanceof String)) {
                                                        obj = null;
                                                    }
                                                    if (obj == null) {
                                                        obj = null;
                                                    }
                                                }
                                                str4 = (String) obj;
                                                if (str4 != null) {
                                                    new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                                        @Override // kotlin.jvm.internal.o, vc.i
                                                        public Object get() {
                                                            return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                        }

                                                        @Override // kotlin.jvm.internal.o, vc.g
                                                        public void set(Object obj3) {
                                                            ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                        }
                                                    }.set(byteStringUtf8);
                                                }
                                            }
                                            if (dsl14.getIsFirstInit()) {
                                                InstallReferrerDataSource installReferrerDataSource3 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                                anonymousClass1.L$0 = dsl15;
                                                anonymousClass1.L$1 = dsl14;
                                                anonymousClass1.L$2 = null;
                                                anonymousClass1.label = 10;
                                                objInvoke = installReferrerDataSource3.invoke(anonymousClass1);
                                                if (objInvoke != aVar) {
                                                    dsl16 = dsl15;
                                                    installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                                    if (installReferrer != null) {
                                                        dsl14.setInstallReferrer(installReferrer);
                                                    }
                                                    dsl15 = dsl16;
                                                }
                                            }
                                            userIdentifier = UnityAds.getUserIdentifier();
                                            if (userIdentifier != null) {
                                                dsl14.setExternalUserIdentifier(userIdentifier);
                                            }
                                            return dsl15._build();
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                return aVar;
            case 3:
                dsl_create2 = (InitializationDeviceInfoKt.Dsl) anonymousClass1.L$6;
                dsl7 = (InitializationDeviceInfoKt.Dsl) anonymousClass1.L$5;
                dsl8 = (InitializationRequestKt.Dsl) anonymousClass1.L$4;
                dsl4 = (InitializationDeviceInfoKt.Dsl) anonymousClass1.L$3;
                dsl5 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl6 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload2 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                dsl_create2.setTotalDiskSpace(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalDiskSpace());
                DeviceInfoRepository deviceInfoRepository18 = androidGetInitializationRequestPayload2.deviceInfoRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload2;
                anonymousClass1.L$1 = dsl6;
                anonymousClass1.L$2 = dsl5;
                anonymousClass1.L$3 = dsl4;
                anonymousClass1.L$4 = dsl8;
                anonymousClass1.L$5 = dsl7;
                anonymousClass1.L$6 = dsl7;
                anonymousClass1.label = 4;
                objInvoke = deviceInfoRepository18.staticDeviceInfo(anonymousClass1);
                if (objInvoke != aVar) {
                    InitializationDeviceInfoKt.Dsl dsl110 = dsl4;
                    dsl9 = dsl8;
                    androidGetInitializationRequestPayload3 = androidGetInitializationRequestPayload2;
                    dsl10 = dsl6;
                    dsl11 = dsl5;
                    dsl12 = dsl110;
                    dsl13 = dsl7;
                    dsl13.setTotalRamMemory(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalRamMemory());
                    dsl7.setCurrentUiTheme(androidGetInitializationRequestPayload3.deviceInfoRepository.getCurrentUiTheme());
                    dsl7.setNetworkOperator(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getNetworkOperator());
                    dsl7.setBatteryLevel(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryLevel());
                    dsl7.setBatteryStatus(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryStatus());
                    dsl7.setSystemBootTime(androidGetInitializationRequestPayload3.deviceInfoRepository.getSystemBootTime());
                    dsl7.setLanguage(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getLanguage());
                    dsl7.setLocalList(s.h0(androidGetInitializationRequestPayload3.deviceInfoRepository.getLocaleList(), ",", null, null, null, 62));
                    dsl7.setConnectionType(androidGetInitializationRequestPayload3.deviceInfoRepository.getConnectionTypeStr());
                    dsl9.setDeviceInfo(dsl12._build());
                    DeviceInfoRepository deviceInfoRepository19 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                    anonymousClass1.L$1 = dsl10;
                    anonymousClass1.L$2 = dsl11;
                    anonymousClass1.L$3 = null;
                    anonymousClass1.L$4 = null;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.L$6 = null;
                    anonymousClass1.label = 5;
                    objInvoke = deviceInfoRepository19.getAuidByteString(anonymousClass1);
                    if (objInvoke != aVar) {
                        dsl14 = dsl11;
                        dsl15 = dsl10;
                        byteString = (ByteString) objInvoke;
                        if (byteString != null) {
                            dsl14.setAuid(byteString);
                        }
                        DeviceInfoRepository deviceInfoRepository110 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                        anonymousClass1.L$1 = dsl15;
                        anonymousClass1.L$2 = dsl14;
                        anonymousClass1.label = 6;
                        objInvoke = deviceInfoRepository110.getAuidString(anonymousClass1);
                        if (objInvoke != aVar) {
                            str = (String) objInvoke;
                            if (str != null) {
                                z11 = true;
                            } else {
                                z11 = true;
                            }
                            if (!z11) {
                                dsl14.setAuidString(str);
                            }
                            SessionRepository sessionRepository7 = androidGetInitializationRequestPayload3.sessionRepository;
                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                            anonymousClass1.L$1 = dsl15;
                            anonymousClass1.L$2 = dsl14;
                            anonymousClass1.label = 7;
                            objInvoke = sessionRepository7.getPrivacy(anonymousClass1);
                            if (objInvoke != aVar) {
                                byteString2 = (ByteString) objInvoke;
                                if (!byteString2.isEmpty()) {
                                    dsl14.setPrivacy(byteString2);
                                }
                                SessionRepository sessionRepository8 = androidGetInitializationRequestPayload3.sessionRepository;
                                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                anonymousClass1.L$1 = dsl15;
                                anonymousClass1.L$2 = dsl14;
                                anonymousClass1.label = 8;
                                objInvoke = sessionRepository8.getGatewayCache(anonymousClass1);
                                if (objInvoke != aVar) {
                                    byteString3 = (ByteString) objInvoke;
                                    if (!byteString3.isEmpty()) {
                                        dsl14.setCache(byteString3);
                                    }
                                    legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                                    if (legacyFlowUserConsent != null) {
                                        dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                                    }
                                    unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                                    if (unityInstallationId != null) {
                                        dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                                    }
                                    unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                                    if (unityMegaSessionId != null) {
                                        dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                                    }
                                    DeviceInfoRepository deviceInfoRepository111 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                    anonymousClass1.L$1 = dsl15;
                                    anonymousClass1.L$2 = dsl14;
                                    anonymousClass1.label = 9;
                                    objInvoke = deviceInfoRepository111.getUnityBuildGuid(anonymousClass1);
                                    if (objInvoke != aVar) {
                                        str2 = (String) objInvoke;
                                        if (str2 != null || str2.length() == 0) {
                                            objInvoke = null;
                                        }
                                        str3 = (String) objInvoke;
                                        if (str3 != null) {
                                            dsl14.setUnityBuildGuid(str3);
                                        }
                                        initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                                        if (initializationConfiguration != null) {
                                            LinkedHashMap linkedHashMap4 = new LinkedHashMap(extras);
                                            str5 = (String) linkedHashMap4.remove(BLOB_EXTRA_KEY);
                                            if (str5 != null) {
                                                new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                                    @Override // kotlin.jvm.internal.o, vc.i
                                                    public Object get() {
                                                        return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                    }

                                                    @Override // kotlin.jvm.internal.o, vc.g
                                                    public void set(Object obj3) {
                                                        ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                    }
                                                }.set(byteStringUtf9);
                                            }
                                            dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap4);
                                        }
                                        if (!dsl14.hasUadsInitBlob()) {
                                            MediationInitBlobMetadataReader mediationInitBlobMetadataReader4 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                            obj = mediationInitBlobMetadataReader4.getJsonStorage().get(mediationInitBlobMetadataReader4.getKey());
                                            if (obj == null) {
                                                obj = null;
                                            } else {
                                                if (!(obj instanceof String)) {
                                                    obj = null;
                                                }
                                                if (obj == null) {
                                                    obj = null;
                                                }
                                            }
                                            str4 = (String) obj;
                                            if (str4 != null) {
                                                new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                                    @Override // kotlin.jvm.internal.o, vc.i
                                                    public Object get() {
                                                        return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                    }

                                                    @Override // kotlin.jvm.internal.o, vc.g
                                                    public void set(Object obj3) {
                                                        ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                    }
                                                }.set(byteStringUtf8);
                                            }
                                        }
                                        if (dsl14.getIsFirstInit()) {
                                            InstallReferrerDataSource installReferrerDataSource4 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                            anonymousClass1.L$0 = dsl15;
                                            anonymousClass1.L$1 = dsl14;
                                            anonymousClass1.L$2 = null;
                                            anonymousClass1.label = 10;
                                            objInvoke = installReferrerDataSource4.invoke(anonymousClass1);
                                            if (objInvoke != aVar) {
                                                dsl16 = dsl15;
                                                installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                                if (installReferrer != null) {
                                                    dsl14.setInstallReferrer(installReferrer);
                                                }
                                                dsl15 = dsl16;
                                            }
                                        }
                                        userIdentifier = UnityAds.getUserIdentifier();
                                        if (userIdentifier != null) {
                                            dsl14.setExternalUserIdentifier(userIdentifier);
                                        }
                                        return dsl15._build();
                                    }
                                }
                            }
                        }
                    }
                }
                return aVar;
            case 4:
                dsl13 = (InitializationDeviceInfoKt.Dsl) anonymousClass1.L$6;
                dsl7 = (InitializationDeviceInfoKt.Dsl) anonymousClass1.L$5;
                InitializationRequestKt.Dsl dsl20 = (InitializationRequestKt.Dsl) anonymousClass1.L$4;
                InitializationDeviceInfoKt.Dsl dsl21 = (InitializationDeviceInfoKt.Dsl) anonymousClass1.L$3;
                InitializationRequestKt.Dsl dsl22 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                InitializationRequestKt.Dsl dsl23 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                AndroidGetInitializationRequestPayload androidGetInitializationRequestPayload4 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                dsl9 = dsl20;
                androidGetInitializationRequestPayload3 = androidGetInitializationRequestPayload4;
                dsl10 = dsl23;
                dsl11 = dsl22;
                dsl12 = dsl21;
                dsl13.setTotalRamMemory(((StaticDeviceInfoOuterClass.StaticDeviceInfo) objInvoke).getTotalRamMemory());
                dsl7.setCurrentUiTheme(androidGetInitializationRequestPayload3.deviceInfoRepository.getCurrentUiTheme());
                dsl7.setNetworkOperator(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getNetworkOperator());
                dsl7.setBatteryLevel(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryLevel());
                dsl7.setBatteryStatus(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getBatteryStatus());
                dsl7.setSystemBootTime(androidGetInitializationRequestPayload3.deviceInfoRepository.getSystemBootTime());
                dsl7.setLanguage(androidGetInitializationRequestPayload3.deviceInfoRepository.getDynamicDeviceInfo().getLanguage());
                dsl7.setLocalList(s.h0(androidGetInitializationRequestPayload3.deviceInfoRepository.getLocaleList(), ",", null, null, null, 62));
                dsl7.setConnectionType(androidGetInitializationRequestPayload3.deviceInfoRepository.getConnectionTypeStr());
                dsl9.setDeviceInfo(dsl12._build());
                DeviceInfoRepository deviceInfoRepository112 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                anonymousClass1.L$1 = dsl10;
                anonymousClass1.L$2 = dsl11;
                anonymousClass1.L$3 = null;
                anonymousClass1.L$4 = null;
                anonymousClass1.L$5 = null;
                anonymousClass1.L$6 = null;
                anonymousClass1.label = 5;
                objInvoke = deviceInfoRepository112.getAuidByteString(anonymousClass1);
                if (objInvoke != aVar) {
                    dsl14 = dsl11;
                    dsl15 = dsl10;
                    byteString = (ByteString) objInvoke;
                    if (byteString != null) {
                        dsl14.setAuid(byteString);
                    }
                    DeviceInfoRepository deviceInfoRepository113 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                    anonymousClass1.L$1 = dsl15;
                    anonymousClass1.L$2 = dsl14;
                    anonymousClass1.label = 6;
                    objInvoke = deviceInfoRepository113.getAuidString(anonymousClass1);
                    if (objInvoke != aVar) {
                        str = (String) objInvoke;
                        if (str != null) {
                            z11 = true;
                        } else {
                            z11 = true;
                        }
                        if (!z11) {
                            dsl14.setAuidString(str);
                        }
                        SessionRepository sessionRepository9 = androidGetInitializationRequestPayload3.sessionRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                        anonymousClass1.L$1 = dsl15;
                        anonymousClass1.L$2 = dsl14;
                        anonymousClass1.label = 7;
                        objInvoke = sessionRepository9.getPrivacy(anonymousClass1);
                        if (objInvoke != aVar) {
                            byteString2 = (ByteString) objInvoke;
                            if (!byteString2.isEmpty()) {
                                dsl14.setPrivacy(byteString2);
                            }
                            SessionRepository sessionRepository10 = androidGetInitializationRequestPayload3.sessionRepository;
                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                            anonymousClass1.L$1 = dsl15;
                            anonymousClass1.L$2 = dsl14;
                            anonymousClass1.label = 8;
                            objInvoke = sessionRepository10.getGatewayCache(anonymousClass1);
                            if (objInvoke != aVar) {
                                byteString3 = (ByteString) objInvoke;
                                if (!byteString3.isEmpty()) {
                                    dsl14.setCache(byteString3);
                                }
                                legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                                if (legacyFlowUserConsent != null) {
                                    dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                                }
                                unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                                if (unityInstallationId != null) {
                                    dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                                }
                                unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                                if (unityMegaSessionId != null) {
                                    dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                                }
                                DeviceInfoRepository deviceInfoRepository114 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                                anonymousClass1.L$1 = dsl15;
                                anonymousClass1.L$2 = dsl14;
                                anonymousClass1.label = 9;
                                objInvoke = deviceInfoRepository114.getUnityBuildGuid(anonymousClass1);
                                if (objInvoke != aVar) {
                                    str2 = (String) objInvoke;
                                    if (str2 != null || str2.length() == 0) {
                                        objInvoke = null;
                                    }
                                    str3 = (String) objInvoke;
                                    if (str3 != null) {
                                        dsl14.setUnityBuildGuid(str3);
                                    }
                                    initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                                    if (initializationConfiguration != null) {
                                        LinkedHashMap linkedHashMap5 = new LinkedHashMap(extras);
                                        str5 = (String) linkedHashMap5.remove(BLOB_EXTRA_KEY);
                                        if (str5 != null) {
                                            new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                                @Override // kotlin.jvm.internal.o, vc.i
                                                public Object get() {
                                                    return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                }

                                                @Override // kotlin.jvm.internal.o, vc.g
                                                public void set(Object obj3) {
                                                    ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                }
                                            }.set(byteStringUtf9);
                                        }
                                        dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap5);
                                    }
                                    if (!dsl14.hasUadsInitBlob()) {
                                        MediationInitBlobMetadataReader mediationInitBlobMetadataReader5 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                        obj = mediationInitBlobMetadataReader5.getJsonStorage().get(mediationInitBlobMetadataReader5.getKey());
                                        if (obj == null) {
                                            obj = null;
                                        } else {
                                            if (!(obj instanceof String)) {
                                                obj = null;
                                            }
                                            if (obj == null) {
                                                obj = null;
                                            }
                                        }
                                        str4 = (String) obj;
                                        if (str4 != null) {
                                            new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                                @Override // kotlin.jvm.internal.o, vc.i
                                                public Object get() {
                                                    return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                                }

                                                @Override // kotlin.jvm.internal.o, vc.g
                                                public void set(Object obj3) {
                                                    ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                                }
                                            }.set(byteStringUtf8);
                                        }
                                    }
                                    if (dsl14.getIsFirstInit()) {
                                        InstallReferrerDataSource installReferrerDataSource5 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                        anonymousClass1.L$0 = dsl15;
                                        anonymousClass1.L$1 = dsl14;
                                        anonymousClass1.L$2 = null;
                                        anonymousClass1.label = 10;
                                        objInvoke = installReferrerDataSource5.invoke(anonymousClass1);
                                        if (objInvoke != aVar) {
                                            dsl16 = dsl15;
                                            installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                            if (installReferrer != null) {
                                                dsl14.setInstallReferrer(installReferrer);
                                            }
                                            dsl15 = dsl16;
                                        }
                                    }
                                    userIdentifier = UnityAds.getUserIdentifier();
                                    if (userIdentifier != null) {
                                        dsl14.setExternalUserIdentifier(userIdentifier);
                                    }
                                    return dsl15._build();
                                }
                            }
                        }
                    }
                }
                return aVar;
            case 5:
                dsl14 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl15 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload3 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                byteString = (ByteString) objInvoke;
                if (byteString != null) {
                    dsl14.setAuid(byteString);
                }
                DeviceInfoRepository deviceInfoRepository115 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                anonymousClass1.L$1 = dsl15;
                anonymousClass1.L$2 = dsl14;
                anonymousClass1.label = 6;
                objInvoke = deviceInfoRepository115.getAuidString(anonymousClass1);
                if (objInvoke != aVar) {
                    str = (String) objInvoke;
                    if (str != null) {
                        z11 = true;
                    } else {
                        z11 = true;
                    }
                    if (!z11) {
                        dsl14.setAuidString(str);
                    }
                    SessionRepository sessionRepository11 = androidGetInitializationRequestPayload3.sessionRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                    anonymousClass1.L$1 = dsl15;
                    anonymousClass1.L$2 = dsl14;
                    anonymousClass1.label = 7;
                    objInvoke = sessionRepository11.getPrivacy(anonymousClass1);
                    if (objInvoke != aVar) {
                        byteString2 = (ByteString) objInvoke;
                        if (!byteString2.isEmpty()) {
                            dsl14.setPrivacy(byteString2);
                        }
                        SessionRepository sessionRepository12 = androidGetInitializationRequestPayload3.sessionRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                        anonymousClass1.L$1 = dsl15;
                        anonymousClass1.L$2 = dsl14;
                        anonymousClass1.label = 8;
                        objInvoke = sessionRepository12.getGatewayCache(anonymousClass1);
                        if (objInvoke != aVar) {
                            byteString3 = (ByteString) objInvoke;
                            if (!byteString3.isEmpty()) {
                                dsl14.setCache(byteString3);
                            }
                            legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                            if (legacyFlowUserConsent != null) {
                                dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                            }
                            unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                            if (unityInstallationId != null) {
                                dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                            }
                            unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                            if (unityMegaSessionId != null) {
                                dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                            }
                            DeviceInfoRepository deviceInfoRepository116 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                            anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                            anonymousClass1.L$1 = dsl15;
                            anonymousClass1.L$2 = dsl14;
                            anonymousClass1.label = 9;
                            objInvoke = deviceInfoRepository116.getUnityBuildGuid(anonymousClass1);
                            if (objInvoke != aVar) {
                                str2 = (String) objInvoke;
                                if (str2 != null || str2.length() == 0) {
                                    objInvoke = null;
                                }
                                str3 = (String) objInvoke;
                                if (str3 != null) {
                                    dsl14.setUnityBuildGuid(str3);
                                }
                                initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                                if (initializationConfiguration != null) {
                                    LinkedHashMap linkedHashMap6 = new LinkedHashMap(extras);
                                    str5 = (String) linkedHashMap6.remove(BLOB_EXTRA_KEY);
                                    if (str5 != null) {
                                        new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                            @Override // kotlin.jvm.internal.o, vc.i
                                            public Object get() {
                                                return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                            }

                                            @Override // kotlin.jvm.internal.o, vc.g
                                            public void set(Object obj3) {
                                                ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                            }
                                        }.set(byteStringUtf9);
                                    }
                                    dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap6);
                                }
                                if (!dsl14.hasUadsInitBlob()) {
                                    MediationInitBlobMetadataReader mediationInitBlobMetadataReader6 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                    obj = mediationInitBlobMetadataReader6.getJsonStorage().get(mediationInitBlobMetadataReader6.getKey());
                                    if (obj == null) {
                                        obj = null;
                                    } else {
                                        if (!(obj instanceof String)) {
                                            obj = null;
                                        }
                                        if (obj == null) {
                                            obj = null;
                                        }
                                    }
                                    str4 = (String) obj;
                                    if (str4 != null) {
                                        new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                            @Override // kotlin.jvm.internal.o, vc.i
                                            public Object get() {
                                                return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                            }

                                            @Override // kotlin.jvm.internal.o, vc.g
                                            public void set(Object obj3) {
                                                ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                            }
                                        }.set(byteStringUtf8);
                                    }
                                }
                                if (dsl14.getIsFirstInit()) {
                                    InstallReferrerDataSource installReferrerDataSource6 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                    anonymousClass1.L$0 = dsl15;
                                    anonymousClass1.L$1 = dsl14;
                                    anonymousClass1.L$2 = null;
                                    anonymousClass1.label = 10;
                                    objInvoke = installReferrerDataSource6.invoke(anonymousClass1);
                                    if (objInvoke != aVar) {
                                        dsl16 = dsl15;
                                        installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                        if (installReferrer != null) {
                                            dsl14.setInstallReferrer(installReferrer);
                                        }
                                        dsl15 = dsl16;
                                    }
                                }
                                userIdentifier = UnityAds.getUserIdentifier();
                                if (userIdentifier != null) {
                                    dsl14.setExternalUserIdentifier(userIdentifier);
                                }
                                return dsl15._build();
                            }
                        }
                    }
                }
                return aVar;
            case 6:
                dsl14 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl15 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload3 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                str = (String) objInvoke;
                if (str != null) {
                    z11 = true;
                } else {
                    z11 = true;
                }
                if (!z11) {
                    dsl14.setAuidString(str);
                }
                SessionRepository sessionRepository13 = androidGetInitializationRequestPayload3.sessionRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                anonymousClass1.L$1 = dsl15;
                anonymousClass1.L$2 = dsl14;
                anonymousClass1.label = 7;
                objInvoke = sessionRepository13.getPrivacy(anonymousClass1);
                if (objInvoke != aVar) {
                    byteString2 = (ByteString) objInvoke;
                    if (!byteString2.isEmpty()) {
                        dsl14.setPrivacy(byteString2);
                    }
                    SessionRepository sessionRepository14 = androidGetInitializationRequestPayload3.sessionRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                    anonymousClass1.L$1 = dsl15;
                    anonymousClass1.L$2 = dsl14;
                    anonymousClass1.label = 8;
                    objInvoke = sessionRepository14.getGatewayCache(anonymousClass1);
                    if (objInvoke != aVar) {
                        byteString3 = (ByteString) objInvoke;
                        if (!byteString3.isEmpty()) {
                            dsl14.setCache(byteString3);
                        }
                        legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                        if (legacyFlowUserConsent != null) {
                            dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                        }
                        unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                        if (unityInstallationId != null) {
                            dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                        }
                        unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                        if (unityMegaSessionId != null) {
                            dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                        }
                        DeviceInfoRepository deviceInfoRepository117 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                        anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                        anonymousClass1.L$1 = dsl15;
                        anonymousClass1.L$2 = dsl14;
                        anonymousClass1.label = 9;
                        objInvoke = deviceInfoRepository117.getUnityBuildGuid(anonymousClass1);
                        if (objInvoke != aVar) {
                            str2 = (String) objInvoke;
                            if (str2 != null || str2.length() == 0) {
                                objInvoke = null;
                            }
                            str3 = (String) objInvoke;
                            if (str3 != null) {
                                dsl14.setUnityBuildGuid(str3);
                            }
                            initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                            if (initializationConfiguration != null) {
                                LinkedHashMap linkedHashMap7 = new LinkedHashMap(extras);
                                str5 = (String) linkedHashMap7.remove(BLOB_EXTRA_KEY);
                                if (str5 != null) {
                                    new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                        @Override // kotlin.jvm.internal.o, vc.i
                                        public Object get() {
                                            return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                        }

                                        @Override // kotlin.jvm.internal.o, vc.g
                                        public void set(Object obj3) {
                                            ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                        }
                                    }.set(byteStringUtf9);
                                }
                                dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap7);
                            }
                            if (!dsl14.hasUadsInitBlob()) {
                                MediationInitBlobMetadataReader mediationInitBlobMetadataReader7 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                                obj = mediationInitBlobMetadataReader7.getJsonStorage().get(mediationInitBlobMetadataReader7.getKey());
                                if (obj == null) {
                                    obj = null;
                                } else {
                                    if (!(obj instanceof String)) {
                                        obj = null;
                                    }
                                    if (obj == null) {
                                        obj = null;
                                    }
                                }
                                str4 = (String) obj;
                                if (str4 != null) {
                                    new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                        @Override // kotlin.jvm.internal.o, vc.i
                                        public Object get() {
                                            return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                        }

                                        @Override // kotlin.jvm.internal.o, vc.g
                                        public void set(Object obj3) {
                                            ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                        }
                                    }.set(byteStringUtf8);
                                }
                            }
                            if (dsl14.getIsFirstInit()) {
                                InstallReferrerDataSource installReferrerDataSource7 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                                anonymousClass1.L$0 = dsl15;
                                anonymousClass1.L$1 = dsl14;
                                anonymousClass1.L$2 = null;
                                anonymousClass1.label = 10;
                                objInvoke = installReferrerDataSource7.invoke(anonymousClass1);
                                if (objInvoke != aVar) {
                                    dsl16 = dsl15;
                                    installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                    if (installReferrer != null) {
                                        dsl14.setInstallReferrer(installReferrer);
                                    }
                                    dsl15 = dsl16;
                                }
                            }
                            userIdentifier = UnityAds.getUserIdentifier();
                            if (userIdentifier != null) {
                                dsl14.setExternalUserIdentifier(userIdentifier);
                            }
                            return dsl15._build();
                        }
                    }
                }
                return aVar;
            case 7:
                dsl14 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl15 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload3 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                byteString2 = (ByteString) objInvoke;
                if (!byteString2.isEmpty()) {
                    dsl14.setPrivacy(byteString2);
                }
                SessionRepository sessionRepository15 = androidGetInitializationRequestPayload3.sessionRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                anonymousClass1.L$1 = dsl15;
                anonymousClass1.L$2 = dsl14;
                anonymousClass1.label = 8;
                objInvoke = sessionRepository15.getGatewayCache(anonymousClass1);
                if (objInvoke != aVar) {
                    byteString3 = (ByteString) objInvoke;
                    if (!byteString3.isEmpty()) {
                        dsl14.setCache(byteString3);
                    }
                    legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                    if (legacyFlowUserConsent != null) {
                        dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                    }
                    unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                    if (unityInstallationId != null) {
                        dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                    }
                    unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                    if (unityMegaSessionId != null) {
                        dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                    }
                    DeviceInfoRepository deviceInfoRepository118 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                    anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                    anonymousClass1.L$1 = dsl15;
                    anonymousClass1.L$2 = dsl14;
                    anonymousClass1.label = 9;
                    objInvoke = deviceInfoRepository118.getUnityBuildGuid(anonymousClass1);
                    if (objInvoke != aVar) {
                        str2 = (String) objInvoke;
                        if (str2 != null || str2.length() == 0) {
                            objInvoke = null;
                        }
                        str3 = (String) objInvoke;
                        if (str3 != null) {
                            dsl14.setUnityBuildGuid(str3);
                        }
                        initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                        if (initializationConfiguration != null) {
                            LinkedHashMap linkedHashMap8 = new LinkedHashMap(extras);
                            str5 = (String) linkedHashMap8.remove(BLOB_EXTRA_KEY);
                            if (str5 != null) {
                                new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                    @Override // kotlin.jvm.internal.o, vc.i
                                    public Object get() {
                                        return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                    }

                                    @Override // kotlin.jvm.internal.o, vc.g
                                    public void set(Object obj3) {
                                        ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                    }
                                }.set(byteStringUtf9);
                            }
                            dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap8);
                        }
                        if (!dsl14.hasUadsInitBlob()) {
                            MediationInitBlobMetadataReader mediationInitBlobMetadataReader8 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                            obj = mediationInitBlobMetadataReader8.getJsonStorage().get(mediationInitBlobMetadataReader8.getKey());
                            if (obj == null) {
                                obj = null;
                            } else {
                                if (!(obj instanceof String)) {
                                    obj = null;
                                }
                                if (obj == null) {
                                    obj = null;
                                }
                            }
                            str4 = (String) obj;
                            if (str4 != null) {
                                new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                    @Override // kotlin.jvm.internal.o, vc.i
                                    public Object get() {
                                        return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                    }

                                    @Override // kotlin.jvm.internal.o, vc.g
                                    public void set(Object obj3) {
                                        ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                    }
                                }.set(byteStringUtf8);
                            }
                        }
                        if (dsl14.getIsFirstInit()) {
                            InstallReferrerDataSource installReferrerDataSource8 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                            anonymousClass1.L$0 = dsl15;
                            anonymousClass1.L$1 = dsl14;
                            anonymousClass1.L$2 = null;
                            anonymousClass1.label = 10;
                            objInvoke = installReferrerDataSource8.invoke(anonymousClass1);
                            if (objInvoke != aVar) {
                                dsl16 = dsl15;
                                installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                                if (installReferrer != null) {
                                    dsl14.setInstallReferrer(installReferrer);
                                }
                                dsl15 = dsl16;
                            }
                        }
                        userIdentifier = UnityAds.getUserIdentifier();
                        if (userIdentifier != null) {
                            dsl14.setExternalUserIdentifier(userIdentifier);
                        }
                        return dsl15._build();
                    }
                }
                return aVar;
            case 8:
                dsl14 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl15 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload3 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                byteString3 = (ByteString) objInvoke;
                if (!byteString3.isEmpty()) {
                    dsl14.setCache(byteString3);
                }
                legacyFlowUserConsent = androidGetInitializationRequestPayload3.legacyUserConsentRepository.getLegacyFlowUserConsent();
                if (legacyFlowUserConsent != null) {
                    dsl14.setLegacyFlowUserConsent(legacyFlowUserConsent);
                }
                unityInstallationId = androidGetInitializationRequestPayload3.sessionRepository.getUnityInstallationId();
                if (unityInstallationId != null) {
                    dsl14.setUnityInstallationId(ByteStringsKt.toByteStringUtf8(unityInstallationId));
                }
                unityMegaSessionId = androidGetInitializationRequestPayload3.sessionRepository.getUnityMegaSessionId();
                if (unityMegaSessionId != null) {
                    dsl14.setUnityMegaSessionId(ByteStringsKt.toByteStringUtf8(unityMegaSessionId));
                }
                DeviceInfoRepository deviceInfoRepository119 = androidGetInitializationRequestPayload3.deviceInfoRepository;
                anonymousClass1.L$0 = androidGetInitializationRequestPayload3;
                anonymousClass1.L$1 = dsl15;
                anonymousClass1.L$2 = dsl14;
                anonymousClass1.label = 9;
                objInvoke = deviceInfoRepository119.getUnityBuildGuid(anonymousClass1);
                if (objInvoke != aVar) {
                    str2 = (String) objInvoke;
                    if (str2 != null || str2.length() == 0) {
                        objInvoke = null;
                    }
                    str3 = (String) objInvoke;
                    if (str3 != null) {
                        dsl14.setUnityBuildGuid(str3);
                    }
                    initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                    if (initializationConfiguration != null) {
                        LinkedHashMap linkedHashMap9 = new LinkedHashMap(extras);
                        str5 = (String) linkedHashMap9.remove(BLOB_EXTRA_KEY);
                        if (str5 != null) {
                            new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                                @Override // kotlin.jvm.internal.o, vc.i
                                public Object get() {
                                    return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                }

                                @Override // kotlin.jvm.internal.o, vc.g
                                public void set(Object obj3) {
                                    ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                }
                            }.set(byteStringUtf9);
                        }
                        dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap9);
                    }
                    if (!dsl14.hasUadsInitBlob()) {
                        MediationInitBlobMetadataReader mediationInitBlobMetadataReader9 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                        obj = mediationInitBlobMetadataReader9.getJsonStorage().get(mediationInitBlobMetadataReader9.getKey());
                        if (obj == null) {
                            obj = null;
                        } else {
                            if (!(obj instanceof String)) {
                                obj = null;
                            }
                            if (obj == null) {
                                obj = null;
                            }
                        }
                        str4 = (String) obj;
                        if (str4 != null) {
                            new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                                @Override // kotlin.jvm.internal.o, vc.i
                                public Object get() {
                                    return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                                }

                                @Override // kotlin.jvm.internal.o, vc.g
                                public void set(Object obj3) {
                                    ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                                }
                            }.set(byteStringUtf8);
                        }
                    }
                    if (dsl14.getIsFirstInit()) {
                        InstallReferrerDataSource installReferrerDataSource9 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                        anonymousClass1.L$0 = dsl15;
                        anonymousClass1.L$1 = dsl14;
                        anonymousClass1.L$2 = null;
                        anonymousClass1.label = 10;
                        objInvoke = installReferrerDataSource9.invoke(anonymousClass1);
                        if (objInvoke != aVar) {
                            dsl16 = dsl15;
                            installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                            if (installReferrer != null) {
                                dsl14.setInstallReferrer(installReferrer);
                            }
                            dsl15 = dsl16;
                        }
                    }
                    userIdentifier = UnityAds.getUserIdentifier();
                    if (userIdentifier != null) {
                        dsl14.setExternalUserIdentifier(userIdentifier);
                    }
                    return dsl15._build();
                }
                return aVar;
            case 9:
                dsl14 = (InitializationRequestKt.Dsl) anonymousClass1.L$2;
                dsl15 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                androidGetInitializationRequestPayload3 = (AndroidGetInitializationRequestPayload) anonymousClass1.L$0;
                l.a(objInvoke);
                str2 = (String) objInvoke;
                if (str2 != null || str2.length() == 0) {
                    objInvoke = null;
                }
                str3 = (String) objInvoke;
                if (str3 != null) {
                    dsl14.setUnityBuildGuid(str3);
                }
                initializationConfiguration = androidGetInitializationRequestPayload3.sessionRepository.getInitializationConfiguration();
                if (initializationConfiguration != null) {
                    LinkedHashMap linkedHashMap10 = new LinkedHashMap(extras);
                    str5 = (String) linkedHashMap10.remove(BLOB_EXTRA_KEY);
                    if (str5 != null) {
                        new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$9$2
                            @Override // kotlin.jvm.internal.o, vc.i
                            public Object get() {
                                return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                            }

                            @Override // kotlin.jvm.internal.o, vc.g
                            public void set(Object obj3) {
                                ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                            }
                        }.set(byteStringUtf9);
                    }
                    dsl14.putAllExtras(dsl14.getExtrasMap(), linkedHashMap10);
                }
                if (!dsl14.hasUadsInitBlob()) {
                    MediationInitBlobMetadataReader mediationInitBlobMetadataReader10 = androidGetInitializationRequestPayload3.mediationInitBlobMetadataReader;
                    obj = mediationInitBlobMetadataReader10.getJsonStorage().get(mediationInitBlobMetadataReader10.getKey());
                    if (obj == null) {
                        obj = null;
                    } else {
                        if (!(obj instanceof String)) {
                            obj = null;
                        }
                        if (obj == null) {
                            obj = null;
                        }
                    }
                    str4 = (String) obj;
                    if (str4 != null) {
                        new o(dsl14) { // from class: com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload$invoke$2$11
                            @Override // kotlin.jvm.internal.o, vc.i
                            public Object get() {
                                return ((InitializationRequestKt.Dsl) this.receiver).getUadsInitBlob();
                            }

                            @Override // kotlin.jvm.internal.o, vc.g
                            public void set(Object obj3) {
                                ((InitializationRequestKt.Dsl) this.receiver).setUadsInitBlob((ByteString) obj3);
                            }
                        }.set(byteStringUtf8);
                    }
                }
                if (dsl14.getIsFirstInit()) {
                    InstallReferrerDataSource installReferrerDataSource10 = androidGetInitializationRequestPayload3.installReferrerDataSource;
                    anonymousClass1.L$0 = dsl15;
                    anonymousClass1.L$1 = dsl14;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.label = 10;
                    objInvoke = installReferrerDataSource10.invoke(anonymousClass1);
                    if (objInvoke != aVar) {
                        dsl16 = dsl15;
                        installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                        if (installReferrer != null) {
                            dsl14.setInstallReferrer(installReferrer);
                        }
                        dsl15 = dsl16;
                    }
                    return aVar;
                }
                userIdentifier = UnityAds.getUserIdentifier();
                if (userIdentifier != null) {
                    dsl14.setExternalUserIdentifier(userIdentifier);
                }
                return dsl15._build();
            case 10:
                dsl14 = (InitializationRequestKt.Dsl) anonymousClass1.L$1;
                dsl16 = (InitializationRequestKt.Dsl) anonymousClass1.L$0;
                l.a(objInvoke);
                installReferrer = (InitializationRequestOuterClass.InstallReferrer) objInvoke;
                if (installReferrer != null) {
                    dsl14.setInstallReferrer(installReferrer);
                }
                dsl15 = dsl16;
                userIdentifier = UnityAds.getUserIdentifier();
                if (userIdentifier != null) {
                    dsl14.setExternalUserIdentifier(userIdentifier);
                }
                return dsl15._build();
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
