package com.unity3d.ads.core.domain;

import cc.j;
import cc.l;
import com.huawei.openalliance.ad.constant.bk;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.services.core.properties.SdkProperties;
import dc.b0;
import gatewayprotocol.v1.DynamicDeviceInfoOuterClass;
import gatewayprotocol.v1.StaticDeviceInfoOuterClass;
import gc.d;
import ic.c;
import ic.e;
import java.util.Locale;
import java.util.Map;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidGetAdPlayerContext {
    public static final Companion Companion = new Companion(null);
    public static final String KEY_GAME_ID = "gameId";
    private final DeviceInfoRepository deviceInfoRepository;
    private final SessionRepository sessionRepository;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidGetAdPlayerContext$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidGetAdPlayerContext", f = "AndroidGetAdPlayerContext.kt", l = {15}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidGetAdPlayerContext.this.invoke(this);
        }
    }

    public AndroidGetAdPlayerContext(DeviceInfoRepository deviceInfoRepository, SessionRepository sessionRepository) {
        this.deviceInfoRepository = deviceInfoRepository;
        this.sessionRepository = sessionRepository;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object invoke(d<? super Map<String, ? extends Object>> dVar) {
        AnonymousClass1 anonymousClass1;
        AndroidGetAdPlayerContext androidGetAdPlayerContext;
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
        Object objStaticDeviceInfo = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        if (i11 == 0) {
            l.a(objStaticDeviceInfo);
            DeviceInfoRepository deviceInfoRepository = this.deviceInfoRepository;
            anonymousClass1.L$0 = this;
            anonymousClass1.label = 1;
            objStaticDeviceInfo = deviceInfoRepository.staticDeviceInfo(anonymousClass1);
            hc.a aVar = hc.a.f23978a;
            if (objStaticDeviceInfo == aVar) {
                return aVar;
            }
            androidGetAdPlayerContext = this;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            androidGetAdPlayerContext = (AndroidGetAdPlayerContext) anonymousClass1.L$0;
            l.a(objStaticDeviceInfo);
        }
        StaticDeviceInfoOuterClass.StaticDeviceInfo staticDeviceInfo = (StaticDeviceInfoOuterClass.StaticDeviceInfo) objStaticDeviceInfo;
        DynamicDeviceInfoOuterClass.DynamicDeviceInfo dynamicDeviceInfo = androidGetAdPlayerContext.deviceInfoRepository.getDynamicDeviceInfo();
        String gameId = androidGetAdPlayerContext.sessionRepository.getGameId();
        if (gameId == null) {
            gameId = "";
        }
        return b0.g(new j("bundleId", staticDeviceInfo.getBundleId()), new j("bundleVersion", staticDeviceInfo.getBundleVersion()), new j("webviewHash", "unknown"), new j(bk.f.Code, new Integer(SdkProperties.getVersionCode())), new j("sdkVersionName", SdkProperties.getVersionName()), new j("osVersion", staticDeviceInfo.getOsVersion()), new j("systemLanguage", Locale.getDefault().toString()), new j("deviceModel", staticDeviceInfo.getDeviceModel()), new j("limitAdTracking", Boolean.valueOf(dynamicDeviceInfo.getLimitedTracking())), new j("maxVolume", new Double(dynamicDeviceInfo.getAndroid().getMaxVolume())), new j(KEY_GAME_ID, gameId));
    }
}
