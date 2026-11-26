package com.unity3d.ads.core.domain;

import cc.j;
import cc.r;
import cd.b0;
import cd.j0;
import cd.x0;
import com.unity3d.ads.adplayer.ExposedFunction;
import com.unity3d.ads.adplayer.ExposedFunctionLocation;
import com.unity3d.ads.adplayer.Invocation;
import com.unity3d.ads.core.data.model.AdData;
import com.unity3d.ads.core.data.model.AdDataRefreshToken;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.ImpressionConfig;
import com.unity3d.services.core.di.IServiceComponent;
import com.unity3d.services.core.di.IServiceProvider;
import gc.d;
import ic.e;
import ic.i;
import java.util.Map;
import kotlin.jvm.internal.g;
import pc.l;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class HandleInvocationsFromAdViewer implements IServiceComponent {
    public static final Companion Companion = new Companion(null);
    public static final String KEY_ACTION = "action";
    public static final String KEY_AD_DATA = "adData";
    public static final String KEY_AD_DATA_REFRESH_TOKEN = "adDataRefreshToken";
    public static final String KEY_AD_STRING = "adString";
    public static final String KEY_AD_TYPE = "type";
    public static final String KEY_AD_UNIT_ID = "adUnitId";
    public static final String KEY_DOWNLOAD_PRIORITY = "priority";
    public static final String KEY_DOWNLOAD_URL = "url";
    public static final String KEY_EXTRAS = "extras";
    public static final String KEY_IMPRESSION_CONFIG = "impressionConfig";
    public static final String KEY_IMPRESSION_OPPORTUNITY_ID = "impressionOpportunityId";
    public static final String KEY_IS_HEADER_BIDDING = "isHeaderBidding";
    public static final String KEY_LOAD_OPTIONS = "loadOptions";
    public static final String KEY_NATIVE_CONTEXT = "nativeContext";
    public static final String KEY_OMID = "openMeasurement";
    public static final String KEY_OMJS_SERVICE = "serviceFilePath";
    public static final String KEY_OMJS_SESSION = "sessionFilePath";
    public static final String KEY_OM_PARTNER = "partnerName";
    public static final String KEY_OM_PARTNER_VERSION = "partnerVersion";
    public static final String KEY_OM_VERSION = "version";
    public static final String KEY_PACKAGE_NAME = "packageName";
    public static final String KEY_PLACEMENT_ID = "placementId";
    public static final String KEY_PLACEMENT_NAME = "placementName";
    public static final String KEY_PRIVACY_UPDATE_CONTENT = "content";
    public static final String KEY_PRIVACY_UPDATE_VERSION = "version";
    public static final String KEY_QUERY_ID = "queryId";
    public static final String KEY_TRACKING_TOKEN = "trackingToken";
    public static final String KEY_USE_ACTIVITY_FOR_RESULT = "useActivityForResult";
    public static final String KEY_VIDEO_LENGTH = "videoLength";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$1", f = "HandleInvocationsFromAdViewer.kt", l = {189}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<cd.e<? super Invocation>, d<? super r>, Object> {
        final /* synthetic */ l<d<? super r>, Object> $onSubscription;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass1(l<? super d<? super r>, ? extends Object> lVar, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$onSubscription = lVar;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$onSubscription, dVar);
        }

        @Override // pc.p
        public final Object invoke(cd.e<? super Invocation> eVar, d<? super r> dVar) {
            return ((AnonymousClass1) create(eVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                cc.l.a(obj);
                l<d<? super r>, Object> lVar = this.$onSubscription;
                this.label = 1;
                Object objInvoke = lVar.invoke(this);
                hc.a aVar = hc.a.f23978a;
                if (objInvoke == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2", f = "HandleInvocationsFromAdViewer.kt", l = {194, 198}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<Invocation, d<? super r>, Object> {
        final /* synthetic */ Map<String, pc.a<ExposedFunction>> $definition;
        /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$1, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$1", f = "HandleInvocationsFromAdViewer.kt", l = {195}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
            final /* synthetic */ ExposedFunction $exposedFunction;
            final /* synthetic */ Invocation $it;
            int label;

            /* JADX INFO: renamed from: com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$1$1, reason: invalid class name and collision with other inner class name */
            @e(c = "com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$1$1", f = "HandleInvocationsFromAdViewer.kt", l = {195}, m = "invokeSuspend")
            public static final class C01941 extends i implements l<d<? super Object>, Object> {
                final /* synthetic */ ExposedFunction $exposedFunction;
                final /* synthetic */ Invocation $it;
                int label;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                public C01941(ExposedFunction exposedFunction, Invocation invocation, d<? super C01941> dVar) {
                    super(1, dVar);
                    this.$exposedFunction = exposedFunction;
                    this.$it = invocation;
                }

                @Override // ic.a
                public final d<r> create(d<?> dVar) {
                    return new C01941(this.$exposedFunction, this.$it, dVar);
                }

                @Override // pc.l
                public final Object invoke(d<Object> dVar) {
                    return ((C01941) create(dVar)).invokeSuspend(r.f5602a);
                }

                @Override // ic.a
                public final Object invokeSuspend(Object obj) {
                    int i10 = this.label;
                    if (i10 != 0) {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        cc.l.a(obj);
                        return obj;
                    }
                    cc.l.a(obj);
                    ExposedFunction exposedFunction = this.$exposedFunction;
                    Object[] parameters = this.$it.getParameters();
                    this.label = 1;
                    Object objInvoke = exposedFunction.invoke(parameters, this);
                    hc.a aVar = hc.a.f23978a;
                    return objInvoke == aVar ? aVar : objInvoke;
                }
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(Invocation invocation, ExposedFunction exposedFunction, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.$it = invocation;
                this.$exposedFunction = exposedFunction;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.$it, this.$exposedFunction, dVar);
            }

            @Override // pc.p
            public final Object invoke(c0 c0Var, d<? super r> dVar) {
                return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 == 0) {
                    cc.l.a(obj);
                    Invocation invocation = this.$it;
                    C01941 c01941 = new C01941(this.$exposedFunction, invocation, null);
                    this.label = 1;
                    Object objHandle = invocation.handle(c01941, this);
                    hc.a aVar = hc.a.f23978a;
                    if (objHandle == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    cc.l.a(obj);
                }
                return r.f5602a;
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$2, reason: invalid class name and collision with other inner class name */
        @e(c = "com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$2", f = "HandleInvocationsFromAdViewer.kt", l = {198}, m = "invokeSuspend")
        public static final class C01952 extends i implements l<d<? super Object>, Object> {
            final /* synthetic */ ExposedFunction $exposedFunction;
            final /* synthetic */ Invocation $it;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C01952(ExposedFunction exposedFunction, Invocation invocation, d<? super C01952> dVar) {
                super(1, dVar);
                this.$exposedFunction = exposedFunction;
                this.$it = invocation;
            }

            @Override // ic.a
            public final d<r> create(d<?> dVar) {
                return new C01952(this.$exposedFunction, this.$it, dVar);
            }

            @Override // pc.l
            public final Object invoke(d<Object> dVar) {
                return ((C01952) create(dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 != 0) {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    cc.l.a(obj);
                    return obj;
                }
                cc.l.a(obj);
                ExposedFunction exposedFunction = this.$exposedFunction;
                Object[] parameters = this.$it.getParameters();
                this.label = 1;
                Object objInvoke = exposedFunction.invoke(parameters, this);
                hc.a aVar = hc.a.f23978a;
                return objInvoke == aVar ? aVar : objInvoke;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(Map<String, ? extends pc.a<? extends ExposedFunction>> map, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$definition = map;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$definition, dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(Invocation invocation, d<? super r> dVar) {
            return ((AnonymousClass2) create(invocation, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code restructure failed: missing block: B:20:0x005b, code lost:
        
            if (r8.handle(r2, r7) == r5) goto L24;
         */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x006b, code lost:
        
            if (zc.f.d(r1, r3, r7) == r5) goto L24;
         */
        /* JADX WARN: Code restructure failed: missing block: B:24:0x006d, code lost:
        
            return r5;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                int r0 = r7.label
                r1 = 2
                r2 = 1
                if (r0 == 0) goto L16
                if (r0 == r2) goto La
                if (r0 != r1) goto Le
            La:
                cc.l.a(r8)
                goto L6e
            Le:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L16:
                cc.l.a(r8)
                java.lang.Object r8 = r7.L$0
                com.unity3d.ads.adplayer.Invocation r8 = (com.unity3d.ads.adplayer.Invocation) r8
                java.util.Map<java.lang.String, pc.a<com.unity3d.ads.adplayer.ExposedFunction>> r0 = r7.$definition
                java.lang.String r3 = r8.getLocation()
                java.lang.Object r0 = r0.get(r3)
                pc.a r0 = (pc.a) r0
                if (r0 == 0) goto L71
                java.lang.Object r0 = r0.invoke()
                com.unity3d.ads.adplayer.ExposedFunction r0 = (com.unity3d.ads.adplayer.ExposedFunction) r0
                if (r0 != 0) goto L34
                goto L71
            L34:
                java.lang.String r3 = r8.getLocation()
                java.lang.String r4 = "com.unity3d.services.ads.api.AdViewer.sendOperativeEvent"
                boolean r3 = kotlin.jvm.internal.l.a(r3, r4)
                r4 = 0
                hc.a r5 = hc.a.f23978a
                if (r3 != 0) goto L5e
                java.lang.String r3 = r8.getLocation()
                java.lang.String r6 = "com.unity3d.services.ads.api.AdViewer.sendDiagnosticEvent"
                boolean r3 = kotlin.jvm.internal.l.a(r3, r6)
                if (r3 == 0) goto L50
                goto L5e
            L50:
                com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$2 r2 = new com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$2
                r2.<init>(r0, r8, r4)
                r7.label = r1
                java.lang.Object r8 = r8.handle(r2, r7)
                if (r8 != r5) goto L6e
                goto L6d
            L5e:
                zc.t1 r1 = zc.t1.f37560a
                com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$1 r3 = new com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer$invoke$2$1
                r3.<init>(r8, r0, r4)
                r7.label = r2
                java.lang.Object r8 = zc.f.d(r1, r3, r7)
                if (r8 != r5) goto L6e
            L6d:
                return r5
            L6e:
                cc.r r8 = cc.r.f5602a
                return r8
            L71:
                cc.r r8 = cc.r.f5602a
                return r8
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    @Override // com.unity3d.services.core.di.IServiceComponent
    public IServiceProvider getServiceProvider() {
        return IServiceComponent.DefaultImpls.getServiceProvider(this);
    }

    public final cd.d<Invocation> invoke(j0<Invocation> j0Var, String str, String str2, String str3, AdObject adObject, l<? super d<? super r>, ? extends Object> lVar) {
        return new b0(new x0(j0Var, new AnonymousClass1(lVar, null)), new AnonymousClass2(dc.b0.g(new j(ExposedFunctionLocation.GET_AD_CONTEXT, new HandleInvocationsFromAdViewer$invoke$definition$1(this, AdData.m192constructorimpl(str), ImpressionConfig.m206constructorimpl(str3), AdDataRefreshToken.m199constructorimpl(str2), adObject)), new j(ExposedFunctionLocation.GET_CONNECTION_TYPE, new HandleInvocationsFromAdViewer$invoke$definition$2(this)), new j(ExposedFunctionLocation.GET_DEVICE_VOLUME, new HandleInvocationsFromAdViewer$invoke$definition$3(this)), new j(ExposedFunctionLocation.GET_DEVICE_MAX_VOLUME, new HandleInvocationsFromAdViewer$invoke$definition$4(this)), new j(ExposedFunctionLocation.GET_SCREEN_HEIGHT, new HandleInvocationsFromAdViewer$invoke$definition$5(this)), new j(ExposedFunctionLocation.GET_SCREEN_WIDTH, new HandleInvocationsFromAdViewer$invoke$definition$6(this)), new j(ExposedFunctionLocation.OPEN_URL, new HandleInvocationsFromAdViewer$invoke$definition$7(adObject, this)), new j(ExposedFunctionLocation.SET_ORIENTATION, new HandleInvocationsFromAdViewer$invoke$definition$8(adObject)), new j(ExposedFunctionLocation.SEND_OPERATIVE_EVENT, new HandleInvocationsFromAdViewer$invoke$definition$9(this, adObject)), new j(ExposedFunctionLocation.STORAGE_WRITE, HandleInvocationsFromAdViewer$invoke$definition$10.INSTANCE), new j(ExposedFunctionLocation.STORAGE_READ, HandleInvocationsFromAdViewer$invoke$definition$11.INSTANCE), new j(ExposedFunctionLocation.STORAGE_DELETE, HandleInvocationsFromAdViewer$invoke$definition$12.INSTANCE), new j(ExposedFunctionLocation.STORAGE_CLEAR, HandleInvocationsFromAdViewer$invoke$definition$13.INSTANCE), new j(ExposedFunctionLocation.STORAGE_GET_KEYS, HandleInvocationsFromAdViewer$invoke$definition$14.INSTANCE), new j(ExposedFunctionLocation.STORAGE_GET, HandleInvocationsFromAdViewer$invoke$definition$15.INSTANCE), new j(ExposedFunctionLocation.STORAGE_SET, HandleInvocationsFromAdViewer$invoke$definition$16.INSTANCE), new j(ExposedFunctionLocation.GET_PRIVACY_FSM, new HandleInvocationsFromAdViewer$invoke$definition$17(this)), new j(ExposedFunctionLocation.SET_PRIVACY_FSM, new HandleInvocationsFromAdViewer$invoke$definition$18(this)), new j(ExposedFunctionLocation.GET_PRIVACY, new HandleInvocationsFromAdViewer$invoke$definition$19(this)), new j(ExposedFunctionLocation.SET_PRIVACY, new HandleInvocationsFromAdViewer$invoke$definition$20(this)), new j(ExposedFunctionLocation.GET_ALLOWED_PII, new HandleInvocationsFromAdViewer$invoke$definition$21(this)), new j(ExposedFunctionLocation.SET_ALLOWED_PII, new HandleInvocationsFromAdViewer$invoke$definition$22(this)), new j(ExposedFunctionLocation.GET_SESSION_TOKEN, new HandleInvocationsFromAdViewer$invoke$definition$23(this)), new j(ExposedFunctionLocation.MARK_CAMPAIGN_STATE_SHOWN, new HandleInvocationsFromAdViewer$invoke$definition$24(this, adObject)), new j(ExposedFunctionLocation.REFRESH_AD_DATA, new HandleInvocationsFromAdViewer$invoke$definition$25(this, adObject)), new j(ExposedFunctionLocation.UPDATE_CAMPAIGN_STATE, new HandleInvocationsFromAdViewer$invoke$definition$26(this, adObject)), new j(ExposedFunctionLocation.UPDATE_TRACKING_TOKEN, new HandleInvocationsFromAdViewer$invoke$definition$27(adObject)), new j(ExposedFunctionLocation.SEND_PRIVACY_UPDATE_REQUEST, new HandleInvocationsFromAdViewer$invoke$definition$28(this)), new j(ExposedFunctionLocation.SEND_DIAGNOSTIC_EVENT, new HandleInvocationsFromAdViewer$invoke$definition$29(this, adObject)), new j(ExposedFunctionLocation.INCREMENT_BANNER_IMPRESSION_COUNT, new HandleInvocationsFromAdViewer$invoke$definition$30(this)), new j(ExposedFunctionLocation.DOWNLOAD, new HandleInvocationsFromAdViewer$invoke$definition$31(this, adObject)), new j(ExposedFunctionLocation.IS_FILE_CACHED, new HandleInvocationsFromAdViewer$invoke$definition$32(this)), new j(ExposedFunctionLocation.OM_START_SESSION, new HandleInvocationsFromAdViewer$invoke$definition$33(this, adObject)), new j(ExposedFunctionLocation.OM_FINISH_SESSION, new HandleInvocationsFromAdViewer$invoke$definition$34(this, adObject)), new j(ExposedFunctionLocation.OM_IMPRESSION, new HandleInvocationsFromAdViewer$invoke$definition$35(this, adObject)), new j(ExposedFunctionLocation.OM_GET_DATA, new HandleInvocationsFromAdViewer$invoke$definition$36(this)), new j(ExposedFunctionLocation.IS_ATTRIBUTION_AVAILABLE, new HandleInvocationsFromAdViewer$invoke$definition$37(this)), new j(ExposedFunctionLocation.ATTRIBUTION_REGISTER_VIEW, new HandleInvocationsFromAdViewer$invoke$definition$38(this, adObject)), new j(ExposedFunctionLocation.ATTRIBUTION_REGISTER_CLICK, new HandleInvocationsFromAdViewer$invoke$definition$39(this, adObject)), new j(ExposedFunctionLocation.LOAD_SCAR_AD, new HandleInvocationsFromAdViewer$invoke$definition$40(this, adObject)), new j(ExposedFunctionLocation.SHOW_SCAR_AD, HandleInvocationsFromAdViewer$invoke$definition$41.INSTANCE), new j(ExposedFunctionLocation.HEADER_BIDDING_TOKEN_INCREMENT_WINS, new HandleInvocationsFromAdViewer$invoke$definition$42(this)), new j(ExposedFunctionLocation.HEADER_BIDDING_TOKEN_INCREMENT_STARTS, new HandleInvocationsFromAdViewer$invoke$definition$43(this)), new j(ExposedFunctionLocation.HEADER_BIDDING_TOKEN_RESET, new HandleInvocationsFromAdViewer$invoke$definition$44(this)), new j(ExposedFunctionLocation.LOAD_OFFERWALL_AD, new HandleInvocationsFromAdViewer$invoke$definition$45(this, adObject)), new j(ExposedFunctionLocation.SHOW_OFFERWALL_AD, HandleInvocationsFromAdViewer$invoke$definition$46.INSTANCE), new j(ExposedFunctionLocation.IS_OFFERWALL_AD_READY, new HandleInvocationsFromAdViewer$invoke$definition$47(this)), new j(ExposedFunctionLocation.REQUEST_GET, new HandleInvocationsFromAdViewer$invoke$definition$48(this)), new j(ExposedFunctionLocation.REQUEST_POST, new HandleInvocationsFromAdViewer$invoke$definition$49(this)), new j(ExposedFunctionLocation.REQUEST_HEAD, new HandleInvocationsFromAdViewer$invoke$definition$50(this)), new j(ExposedFunctionLocation.SET_OPPORTUNITY_TTL, new HandleInvocationsFromAdViewer$invoke$definition$51(adObject)), new j(ExposedFunctionLocation.GET_EXTRA, new HandleInvocationsFromAdViewer$invoke$definition$52(this, adObject))), null));
    }
}
