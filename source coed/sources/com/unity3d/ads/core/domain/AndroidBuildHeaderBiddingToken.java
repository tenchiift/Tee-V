package com.unity3d.ads.core.domain;

import cc.l;
import com.google.protobuf.ByteString;
import com.google.protobuf.kotlin.ByteStringsKt;
import com.unity3d.ads.BannerSize;
import com.unity3d.ads.MediationInfo;
import com.unity3d.ads.TokenConfiguration;
import com.unity3d.ads.core.data.manager.OfferwallManager;
import com.unity3d.ads.core.data.model.TokenCounters;
import com.unity3d.ads.core.data.repository.CampaignRepository;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.data.repository.TcfRepository;
import com.unity3d.ads.core.extensions.AdFormatExtensions;
import gatewayprotocol.v1.AdRequestOuterClass;
import gatewayprotocol.v1.BannerSizeKt;
import gatewayprotocol.v1.ClientInfoOuterClass;
import gatewayprotocol.v1.HeaderBiddingTokenKt;
import gatewayprotocol.v1.HeaderBiddingTokenOuterClass;
import gatewayprotocol.v1.InitializationDataOuterClass;
import gatewayprotocol.v1.StaticDeviceInfoOuterClass;
import gatewayprotocol.v1.TestDataOuterClass;
import gatewayprotocol.v1.TokenCountersKt;
import gatewayprotocol.v1.UniversalRequestOuterClass;
import gc.d;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidBuildHeaderBiddingToken implements BuildHeaderBiddingToken {
    private final CampaignRepository campaignRepository;
    private final DeviceInfoRepository deviceInfoRepository;
    private final GetByteStringId generateId;
    private final GetClientInfo getClientInfo;
    private final GetInitializationData getInitializationData;
    private final GetLimitedSessionToken getLimitedSessionToken;
    private final GetSharedDataTimestamps getTimestamps;
    private final MediationInfoConverter mediationInfoConverter;
    private final OfferwallManager offerwallManager;
    private final SessionRepository sessionRepository;
    private final TcfRepository tcfRepository;
    private final AndroidTestDataInfo testDataInfo;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidBuildHeaderBiddingToken$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidBuildHeaderBiddingToken", f = "AndroidBuildHeaderBiddingToken.kt", l = {45, 67, 72, 75, 77}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidBuildHeaderBiddingToken.this.invoke(0, null, false, this);
        }
    }

    public AndroidBuildHeaderBiddingToken(GetByteStringId getByteStringId, GetClientInfo getClientInfo, GetSharedDataTimestamps getSharedDataTimestamps, GetLimitedSessionToken getLimitedSessionToken, GetInitializationData getInitializationData, DeviceInfoRepository deviceInfoRepository, SessionRepository sessionRepository, CampaignRepository campaignRepository, TcfRepository tcfRepository, AndroidTestDataInfo androidTestDataInfo, OfferwallManager offerwallManager, MediationInfoConverter mediationInfoConverter) {
        this.generateId = getByteStringId;
        this.getClientInfo = getClientInfo;
        this.getTimestamps = getSharedDataTimestamps;
        this.getLimitedSessionToken = getLimitedSessionToken;
        this.getInitializationData = getInitializationData;
        this.deviceInfoRepository = deviceInfoRepository;
        this.sessionRepository = sessionRepository;
        this.campaignRepository = campaignRepository;
        this.tcfRepository = tcfRepository;
        this.testDataInfo = androidTestDataInfo;
        this.offerwallManager = offerwallManager;
        this.mediationInfoConverter = mediationInfoConverter;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:59:0x0223  */
    /* JADX WARN: Code duplicated, block: B:62:0x023a  */
    /* JADX WARN: Code duplicated, block: B:67:0x025a  */
    /* JADX WARN: Code duplicated, block: B:69:0x0266  */
    /* JADX WARN: Code duplicated, block: B:72:0x0280  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    @Override // com.unity3d.ads.core.domain.BuildHeaderBiddingToken
    public Object invoke(int i10, TokenConfiguration tokenConfiguration, boolean z10, d<? super HeaderBiddingTokenOuterClass.HeaderBiddingToken> dVar) {
        AnonymousClass1 anonymousClass1;
        HeaderBiddingTokenKt.Dsl dsl_create;
        TokenConfiguration tokenConfiguration2;
        boolean z11;
        ByteString byteString;
        HeaderBiddingTokenKt.Dsl dsl;
        TokenCounters tokenCounters;
        AndroidBuildHeaderBiddingToken androidBuildHeaderBiddingToken;
        HeaderBiddingTokenKt.Dsl dsl2;
        HeaderBiddingTokenKt.Dsl dsl3;
        AndroidBuildHeaderBiddingToken androidBuildHeaderBiddingToken2;
        ByteString byteString2;
        TokenCounters tokenCounters2;
        String gameId;
        HeaderBiddingTokenKt.Dsl dsl4;
        HeaderBiddingTokenKt.Dsl dsl5;
        TokenCounters tokenCounters3;
        HeaderBiddingTokenKt.Dsl dsl6;
        HeaderBiddingTokenKt.Dsl dsl7;
        HeaderBiddingTokenKt.Dsl dsl8;
        HeaderBiddingTokenKt.Dsl dsl9;
        TokenCounters tokenCounters4;
        HeaderBiddingTokenKt.Dsl dsl10;
        AndroidBuildHeaderBiddingToken androidBuildHeaderBiddingToken3;
        TestDataOuterClass.TestData testDataInvoke;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i11 = anonymousClass1.label;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i11 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object objIsConnected = anonymousClass1.result;
        int i12 = anonymousClass1.label;
        hc.a aVar = hc.a.f23978a;
        if (i12 == 0) {
            l.a(objIsConnected);
            TokenCounters tokenCounters5 = this.sessionRepository.getTokenCounters();
            ByteString sessionToken = this.sessionRepository.getSessionToken();
            this.sessionRepository.incrementTokenSequenceNumber();
            dsl_create = HeaderBiddingTokenKt.Dsl.Companion._create(HeaderBiddingTokenOuterClass.HeaderBiddingToken.newBuilder());
            dsl_create.setTokenId(this.generateId.invoke());
            dsl_create.setTokenNumber(i10);
            GetClientInfo getClientInfo = this.getClientInfo;
            anonymousClass1.L$0 = this;
            tokenConfiguration2 = tokenConfiguration;
            anonymousClass1.L$1 = tokenConfiguration2;
            anonymousClass1.L$2 = tokenCounters5;
            anonymousClass1.L$3 = sessionToken;
            anonymousClass1.L$4 = dsl_create;
            anonymousClass1.L$5 = dsl_create;
            anonymousClass1.L$6 = dsl_create;
            z11 = z10;
            anonymousClass1.Z$0 = z11;
            anonymousClass1.label = 1;
            Object objInvoke = getClientInfo.invoke(anonymousClass1);
            if (objInvoke != aVar) {
                byteString = sessionToken;
                dsl = dsl_create;
                objIsConnected = objInvoke;
                tokenCounters = tokenCounters5;
                androidBuildHeaderBiddingToken = this;
                dsl2 = dsl;
            }
            return aVar;
        }
        if (i12 == 1) {
            boolean z12 = anonymousClass1.Z$0;
            dsl = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$6;
            HeaderBiddingTokenKt.Dsl dsl11 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$5;
            HeaderBiddingTokenKt.Dsl dsl12 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$4;
            byteString = (ByteString) anonymousClass1.L$3;
            TokenCounters tokenCounters6 = (TokenCounters) anonymousClass1.L$2;
            TokenConfiguration tokenConfiguration3 = (TokenConfiguration) anonymousClass1.L$1;
            androidBuildHeaderBiddingToken = (AndroidBuildHeaderBiddingToken) anonymousClass1.L$0;
            l.a(objIsConnected);
            z11 = z12;
            dsl_create = dsl11;
            tokenConfiguration2 = tokenConfiguration3;
            tokenCounters = tokenCounters6;
            dsl2 = dsl12;
        } else {
            if (i12 == 2) {
                dsl_create = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$5;
                dsl3 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$4;
                HeaderBiddingTokenKt.Dsl dsl13 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$3;
                byteString2 = (ByteString) anonymousClass1.L$2;
                tokenCounters2 = (TokenCounters) anonymousClass1.L$1;
                AndroidBuildHeaderBiddingToken androidBuildHeaderBiddingToken4 = (AndroidBuildHeaderBiddingToken) anonymousClass1.L$0;
                l.a(objIsConnected);
                dsl2 = dsl13;
                androidBuildHeaderBiddingToken2 = androidBuildHeaderBiddingToken4;
                dsl_create.setOfferwallEnabled(((Boolean) objIsConnected).booleanValue());
                if (byteString2.isEmpty()) {
                    gameId = androidBuildHeaderBiddingToken2.sessionRepository.getGameId();
                    if (gameId != null || gameId.length() <= 0) {
                        GetLimitedSessionToken getLimitedSessionToken = androidBuildHeaderBiddingToken2.getLimitedSessionToken;
                        anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                        anonymousClass1.L$1 = tokenCounters2;
                        anonymousClass1.L$2 = dsl2;
                        anonymousClass1.L$3 = dsl3;
                        anonymousClass1.L$4 = dsl3;
                        anonymousClass1.L$5 = null;
                        anonymousClass1.label = 4;
                        objIsConnected = getLimitedSessionToken.invoke(anonymousClass1);
                        if (objIsConnected != aVar) {
                            dsl4 = dsl3;
                            dsl5 = dsl4;
                            tokenCounters3 = tokenCounters2;
                            dsl6 = dsl2;
                            dsl4.setLimitedSessionToken((UniversalRequestOuterClass.LimitedSessionToken) objIsConnected);
                            dsl8 = dsl5;
                            dsl9 = dsl6;
                            tokenCounters4 = tokenCounters3;
                            DeviceInfoRepository deviceInfoRepository = androidBuildHeaderBiddingToken2.deviceInfoRepository;
                            anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                            anonymousClass1.L$1 = tokenCounters4;
                            anonymousClass1.L$2 = dsl9;
                            anonymousClass1.L$3 = dsl8;
                            anonymousClass1.L$4 = dsl8;
                            anonymousClass1.label = 5;
                            objIsConnected = deviceInfoRepository.staticDeviceInfo(anonymousClass1);
                            if (objIsConnected != aVar) {
                                dsl10 = dsl8;
                                androidBuildHeaderBiddingToken3 = androidBuildHeaderBiddingToken2;
                            }
                        }
                    } else {
                        GetInitializationData getInitializationData = androidBuildHeaderBiddingToken2.getInitializationData;
                        anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                        anonymousClass1.L$1 = tokenCounters2;
                        anonymousClass1.L$2 = dsl2;
                        anonymousClass1.L$3 = dsl3;
                        anonymousClass1.L$4 = dsl3;
                        anonymousClass1.L$5 = null;
                        anonymousClass1.label = 3;
                        objIsConnected = getInitializationData.invoke(anonymousClass1);
                        if (objIsConnected != aVar) {
                            dsl7 = dsl3;
                            dsl5 = dsl7;
                            tokenCounters3 = tokenCounters2;
                            dsl6 = dsl2;
                            dsl7.setInitializationData((InitializationDataOuterClass.InitializationData) objIsConnected);
                            dsl8 = dsl5;
                            dsl9 = dsl6;
                            tokenCounters4 = tokenCounters3;
                            DeviceInfoRepository deviceInfoRepository2 = androidBuildHeaderBiddingToken2.deviceInfoRepository;
                            anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                            anonymousClass1.L$1 = tokenCounters4;
                            anonymousClass1.L$2 = dsl9;
                            anonymousClass1.L$3 = dsl8;
                            anonymousClass1.L$4 = dsl8;
                            anonymousClass1.label = 5;
                            objIsConnected = deviceInfoRepository2.staticDeviceInfo(anonymousClass1);
                            if (objIsConnected != aVar) {
                                dsl10 = dsl8;
                                androidBuildHeaderBiddingToken3 = androidBuildHeaderBiddingToken2;
                            }
                        }
                    }
                    return aVar;
                }
                dsl3.setSessionToken(androidBuildHeaderBiddingToken2.sessionRepository.getSessionToken());
                dsl3.setStaticDeviceInfo(androidBuildHeaderBiddingToken2.deviceInfoRepository.cachedStaticDeviceInfo());
                testDataInvoke = androidBuildHeaderBiddingToken2.testDataInfo.invoke();
                if (testDataInvoke != null) {
                    dsl3.setTestData(testDataInvoke);
                }
                TokenCountersKt.Dsl dsl_create2 = TokenCountersKt.Dsl.Companion._create(HeaderBiddingTokenOuterClass.TokenCounters.newBuilder());
                dsl_create2.setSeq(tokenCounters2.getSeq());
                dsl_create2.setWins(tokenCounters2.getWins());
                dsl_create2.setStarts(tokenCounters2.getStarts());
                dsl3.setTokenCounters(dsl_create2._build());
                return dsl2._build();
            }
            if (i12 == 3) {
                dsl7 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$4;
                dsl5 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$3;
                dsl6 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$2;
                tokenCounters3 = (TokenCounters) anonymousClass1.L$1;
                androidBuildHeaderBiddingToken2 = (AndroidBuildHeaderBiddingToken) anonymousClass1.L$0;
                l.a(objIsConnected);
                dsl7.setInitializationData((InitializationDataOuterClass.InitializationData) objIsConnected);
                dsl8 = dsl5;
                dsl9 = dsl6;
                tokenCounters4 = tokenCounters3;
                DeviceInfoRepository deviceInfoRepository3 = androidBuildHeaderBiddingToken2.deviceInfoRepository;
                anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                anonymousClass1.L$1 = tokenCounters4;
                anonymousClass1.L$2 = dsl9;
                anonymousClass1.L$3 = dsl8;
                anonymousClass1.L$4 = dsl8;
                anonymousClass1.label = 5;
                objIsConnected = deviceInfoRepository3.staticDeviceInfo(anonymousClass1);
                if (objIsConnected != aVar) {
                    dsl10 = dsl8;
                    androidBuildHeaderBiddingToken3 = androidBuildHeaderBiddingToken2;
                }
                return aVar;
            }
            if (i12 == 4) {
                dsl4 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$4;
                dsl5 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$3;
                dsl6 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$2;
                tokenCounters3 = (TokenCounters) anonymousClass1.L$1;
                androidBuildHeaderBiddingToken2 = (AndroidBuildHeaderBiddingToken) anonymousClass1.L$0;
                l.a(objIsConnected);
                dsl4.setLimitedSessionToken((UniversalRequestOuterClass.LimitedSessionToken) objIsConnected);
                dsl8 = dsl5;
                dsl9 = dsl6;
                tokenCounters4 = tokenCounters3;
                DeviceInfoRepository deviceInfoRepository4 = androidBuildHeaderBiddingToken2.deviceInfoRepository;
                anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                anonymousClass1.L$1 = tokenCounters4;
                anonymousClass1.L$2 = dsl9;
                anonymousClass1.L$3 = dsl8;
                anonymousClass1.L$4 = dsl8;
                anonymousClass1.label = 5;
                objIsConnected = deviceInfoRepository4.staticDeviceInfo(anonymousClass1);
                if (objIsConnected != aVar) {
                    dsl10 = dsl8;
                    androidBuildHeaderBiddingToken3 = androidBuildHeaderBiddingToken2;
                }
                return aVar;
            }
            if (i12 != 5) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            dsl8 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$4;
            dsl10 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$3;
            dsl9 = (HeaderBiddingTokenKt.Dsl) anonymousClass1.L$2;
            tokenCounters4 = (TokenCounters) anonymousClass1.L$1;
            androidBuildHeaderBiddingToken3 = (AndroidBuildHeaderBiddingToken) anonymousClass1.L$0;
            l.a(objIsConnected);
        }
        dsl8.setStaticDeviceInfo((StaticDeviceInfoOuterClass.StaticDeviceInfo) objIsConnected);
        androidBuildHeaderBiddingToken2 = androidBuildHeaderBiddingToken3;
        dsl3 = dsl10;
        dsl2 = dsl9;
        tokenCounters2 = tokenCounters4;
        testDataInvoke = androidBuildHeaderBiddingToken2.testDataInfo.invoke();
        if (testDataInvoke != null) {
            dsl3.setTestData(testDataInvoke);
        }
        TokenCountersKt.Dsl dsl_create3 = TokenCountersKt.Dsl.Companion._create(HeaderBiddingTokenOuterClass.TokenCounters.newBuilder());
        dsl_create3.setSeq(tokenCounters2.getSeq());
        dsl_create3.setWins(tokenCounters2.getWins());
        dsl_create3.setStarts(tokenCounters2.getStarts());
        dsl3.setTokenCounters(dsl_create3._build());
        return dsl2._build();
        dsl.setClientInfo((ClientInfoOuterClass.ClientInfo) objIsConnected);
        dsl_create.setTimestamps(androidBuildHeaderBiddingToken.getTimestamps.invoke());
        if (tokenConfiguration2 != null) {
            dsl_create.setAdFormat(AdFormatExtensions.toProtoAdFormat(tokenConfiguration2.getAdFormat()));
            dsl_create.putAllExtras(dsl_create.getExtrasMap(), tokenConfiguration2.getExtras());
            MediationInfo mediationInfo = tokenConfiguration2.getMediationInfo();
            if (mediationInfo != null) {
                dsl_create.setMediationInfo(androidBuildHeaderBiddingToken.mediationInfoConverter.invoke(mediationInfo));
            }
            String placementId = tokenConfiguration2.getPlacementId();
            if (placementId != null) {
                dsl_create.setPlacementId(placementId);
            }
            String mediationAdUnitId = tokenConfiguration2.getMediationAdUnitId();
            if (mediationAdUnitId != null) {
                dsl_create.setMediationAdUnitId(mediationAdUnitId);
            }
            BannerSize bannerSize = tokenConfiguration2.getBannerSize();
            if (bannerSize != null) {
                BannerSizeKt.Dsl dsl_create4 = BannerSizeKt.Dsl.Companion._create(AdRequestOuterClass.BannerSize.newBuilder());
                dsl_create4.setWidth(bannerSize.getWidth());
                dsl_create4.setHeight(bannerSize.getHeight());
                dsl_create.setBannerSize(dsl_create4._build());
            }
        }
        dsl_create.setSessionCounters(androidBuildHeaderBiddingToken.sessionRepository.getSessionCounters());
        dsl_create.setDynamicDeviceInfo(androidBuildHeaderBiddingToken.deviceInfoRepository.getDynamicDeviceInfo());
        dsl_create.setPii(androidBuildHeaderBiddingToken.deviceInfoRepository.getPiiData());
        dsl_create.setCampaignState(androidBuildHeaderBiddingToken.campaignRepository.getCampaignState());
        String tcfString = androidBuildHeaderBiddingToken.tcfRepository.getTcfString();
        if (tcfString != null) {
            dsl_create.setTcf(ByteStringsKt.toByteStringUtf8(tcfString));
        }
        dsl_create.setScarSignalsCollected(z11);
        OfferwallManager offerwallManager = androidBuildHeaderBiddingToken.offerwallManager;
        anonymousClass1.L$0 = androidBuildHeaderBiddingToken;
        anonymousClass1.L$1 = tokenCounters;
        anonymousClass1.L$2 = byteString;
        anonymousClass1.L$3 = dsl2;
        anonymousClass1.L$4 = dsl_create;
        anonymousClass1.L$5 = dsl_create;
        anonymousClass1.L$6 = null;
        anonymousClass1.label = 2;
        objIsConnected = offerwallManager.isConnected(anonymousClass1);
        if (objIsConnected != aVar) {
            dsl3 = dsl_create;
            androidBuildHeaderBiddingToken2 = androidBuildHeaderBiddingToken;
            byteString2 = byteString;
            tokenCounters2 = tokenCounters;
            dsl_create.setOfferwallEnabled(((Boolean) objIsConnected).booleanValue());
            if (byteString2.isEmpty()) {
                gameId = androidBuildHeaderBiddingToken2.sessionRepository.getGameId();
                if (gameId != null) {
                    GetLimitedSessionToken getLimitedSessionToken2 = androidBuildHeaderBiddingToken2.getLimitedSessionToken;
                    anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                    anonymousClass1.L$1 = tokenCounters2;
                    anonymousClass1.L$2 = dsl2;
                    anonymousClass1.L$3 = dsl3;
                    anonymousClass1.L$4 = dsl3;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.label = 4;
                    objIsConnected = getLimitedSessionToken2.invoke(anonymousClass1);
                    if (objIsConnected != aVar) {
                        dsl4 = dsl3;
                        dsl5 = dsl4;
                        tokenCounters3 = tokenCounters2;
                        dsl6 = dsl2;
                        dsl4.setLimitedSessionToken((UniversalRequestOuterClass.LimitedSessionToken) objIsConnected);
                        dsl8 = dsl5;
                        dsl9 = dsl6;
                        tokenCounters4 = tokenCounters3;
                        DeviceInfoRepository deviceInfoRepository5 = androidBuildHeaderBiddingToken2.deviceInfoRepository;
                        anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                        anonymousClass1.L$1 = tokenCounters4;
                        anonymousClass1.L$2 = dsl9;
                        anonymousClass1.L$3 = dsl8;
                        anonymousClass1.L$4 = dsl8;
                        anonymousClass1.label = 5;
                        objIsConnected = deviceInfoRepository5.staticDeviceInfo(anonymousClass1);
                        if (objIsConnected != aVar) {
                            dsl10 = dsl8;
                            androidBuildHeaderBiddingToken3 = androidBuildHeaderBiddingToken2;
                            dsl8.setStaticDeviceInfo((StaticDeviceInfoOuterClass.StaticDeviceInfo) objIsConnected);
                            androidBuildHeaderBiddingToken2 = androidBuildHeaderBiddingToken3;
                            dsl3 = dsl10;
                            dsl2 = dsl9;
                            tokenCounters2 = tokenCounters4;
                        }
                    }
                } else {
                    GetLimitedSessionToken getLimitedSessionToken3 = androidBuildHeaderBiddingToken2.getLimitedSessionToken;
                    anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                    anonymousClass1.L$1 = tokenCounters2;
                    anonymousClass1.L$2 = dsl2;
                    anonymousClass1.L$3 = dsl3;
                    anonymousClass1.L$4 = dsl3;
                    anonymousClass1.L$5 = null;
                    anonymousClass1.label = 4;
                    objIsConnected = getLimitedSessionToken3.invoke(anonymousClass1);
                    if (objIsConnected != aVar) {
                        dsl4 = dsl3;
                        dsl5 = dsl4;
                        tokenCounters3 = tokenCounters2;
                        dsl6 = dsl2;
                        dsl4.setLimitedSessionToken((UniversalRequestOuterClass.LimitedSessionToken) objIsConnected);
                        dsl8 = dsl5;
                        dsl9 = dsl6;
                        tokenCounters4 = tokenCounters3;
                        DeviceInfoRepository deviceInfoRepository6 = androidBuildHeaderBiddingToken2.deviceInfoRepository;
                        anonymousClass1.L$0 = androidBuildHeaderBiddingToken2;
                        anonymousClass1.L$1 = tokenCounters4;
                        anonymousClass1.L$2 = dsl9;
                        anonymousClass1.L$3 = dsl8;
                        anonymousClass1.L$4 = dsl8;
                        anonymousClass1.label = 5;
                        objIsConnected = deviceInfoRepository6.staticDeviceInfo(anonymousClass1);
                        if (objIsConnected != aVar) {
                            dsl10 = dsl8;
                            androidBuildHeaderBiddingToken3 = androidBuildHeaderBiddingToken2;
                            dsl8.setStaticDeviceInfo((StaticDeviceInfoOuterClass.StaticDeviceInfo) objIsConnected);
                            androidBuildHeaderBiddingToken2 = androidBuildHeaderBiddingToken3;
                            dsl3 = dsl10;
                            dsl2 = dsl9;
                            tokenCounters2 = tokenCounters4;
                        }
                    }
                }
            } else {
                dsl3.setSessionToken(androidBuildHeaderBiddingToken2.sessionRepository.getSessionToken());
                dsl3.setStaticDeviceInfo(androidBuildHeaderBiddingToken2.deviceInfoRepository.cachedStaticDeviceInfo());
            }
            testDataInvoke = androidBuildHeaderBiddingToken2.testDataInfo.invoke();
            if (testDataInvoke != null) {
                dsl3.setTestData(testDataInvoke);
            }
            TokenCountersKt.Dsl dsl_create5 = TokenCountersKt.Dsl.Companion._create(HeaderBiddingTokenOuterClass.TokenCounters.newBuilder());
            dsl_create5.setSeq(tokenCounters2.getSeq());
            dsl_create5.setWins(tokenCounters2.getWins());
            dsl_create5.setStarts(tokenCounters2.getStarts());
            dsl3.setTokenCounters(dsl_create5._build());
            return dsl2._build();
        }
        return aVar;
    }
}
