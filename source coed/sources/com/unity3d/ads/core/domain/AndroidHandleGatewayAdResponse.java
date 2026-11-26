package com.unity3d.ads.core.domain;

import cc.k;
import cc.l;
import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.adplayer.AdPlayer;
import com.unity3d.ads.adplayer.AdPlayerScope;
import com.unity3d.ads.adplayer.AndroidWebViewContainer;
import com.unity3d.ads.adplayer.model.LoadEvent;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.data.repository.CampaignRepository;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.domain.events.GetOperativeEventApi;
import gatewayprotocol.v1.AdResponseOuterClass;
import gatewayprotocol.v1.AllowedPiiOuterClass;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.util.concurrent.CancellationException;
import kotlin.jvm.internal.a0;
import pc.p;
import yc.b;
import yc.g;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidHandleGatewayAdResponse implements HandleGatewayAdResponse {
    private final AdPlayerScope adPlayerScope;
    private final AdRepository adRepository;
    private final CacheWebViewAssets cacheWebViewAssets;
    private final CampaignRepository campaignRepository;
    private final DeviceInfoRepository deviceInfoRepository;
    private final GetAdPlayer getAdPlayer;
    private final HandleInvocationsFromAdViewer getHandleInvocationsFromAdViewer;
    private final GetLatestWebViewConfiguration getLatestWebViewConfiguration;
    private final GetOperativeEventApi getOperativeEventApi;
    private final GetWebViewBridgeUseCase getWebViewBridge;
    private final AndroidGetWebViewContainerUseCase getWebViewContainerUseCase;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$cleanup$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse", f = "AndroidHandleGatewayAdResponse.kt", l = {237, 243}, m = "cleanup")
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
            return AndroidHandleGatewayAdResponse.this.cleanup(null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse", f = "AndroidHandleGatewayAdResponse.kt", l = {98, 115, 146, 189, 193, 219}, m = "invoke")
    public static final class C04701 extends c {
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        public C04701(d<? super C04701> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidHandleGatewayAdResponse.this.invoke(null, null, null, null, null, null, false, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$2", f = "AndroidHandleGatewayAdResponse.kt", l = {163}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<AllowedPiiOuterClass.AllowedPii, d<? super r>, Object> {
        final /* synthetic */ a0<AdPlayer> $adPlayer;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(a0<AdPlayer> a0Var, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$adPlayer = a0Var;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$adPlayer, dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(AllowedPiiOuterClass.AllowedPii allowedPii, d<? super r> dVar) {
            return ((AnonymousClass2) create(allowedPii, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                AllowedPiiOuterClass.AllowedPii allowedPii = (AllowedPiiOuterClass.AllowedPii) this.L$0;
                AdPlayer adPlayer = (AdPlayer) this.$adPlayer.f27018a;
                byte[] byteArray = allowedPii.toByteArray();
                this.label = 1;
                Object objOnAllowedPiiChange = adPlayer.onAllowedPiiChange(byteArray, this);
                hc.a aVar = hc.a.f23978a;
                if (objOnAllowedPiiChange == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$3, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$3", f = "AndroidHandleGatewayAdResponse.kt", l = {177}, m = "invokeSuspend")
    public static final class AnonymousClass3 extends i implements pc.l<d<? super r>, Object> {
        final /* synthetic */ AdObject $tmpAdObject;
        final /* synthetic */ String $webViewUrl;
        final /* synthetic */ AndroidWebViewContainer $webviewContainer;
        long J$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(AndroidWebViewContainer androidWebViewContainer, String str, AdObject adObject, d<? super AnonymousClass3> dVar) {
            super(1, dVar);
            this.$webviewContainer = androidWebViewContainer;
            this.$webViewUrl = str;
            this.$tmpAdObject = adObject;
        }

        @Override // ic.a
        public final d<r> create(d<?> dVar) {
            return AndroidHandleGatewayAdResponse.this.new AnonymousClass3(this.$webviewContainer, this.$webViewUrl, this.$tmpAdObject, dVar);
        }

        @Override // pc.l
        public final Object invoke(d<? super r> dVar) {
            return ((AnonymousClass3) create(dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            Throwable th2;
            long j;
            Object aVar;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                AndroidWebViewContainer androidWebViewContainer = this.$webviewContainer;
                String str = this.$webViewUrl;
                long jB = yc.e.b();
                try {
                    this.J$0 = jB;
                    this.label = 1;
                    Object objLoadUrl = androidWebViewContainer.loadUrl(str, this);
                    hc.a aVar2 = hc.a.f23978a;
                    if (objLoadUrl == aVar2) {
                        return aVar2;
                    }
                    j = jB;
                } catch (Throwable th3) {
                    th2 = th3;
                    j = jB;
                    aVar = new k.a(th2);
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j = this.J$0;
                try {
                    l.a(obj);
                } catch (Throwable th4) {
                    th2 = th4;
                    aVar = new k.a(th2);
                }
            }
            aVar = r.f5602a;
            long jB2 = g.a.b(j);
            AndroidHandleGatewayAdResponse androidHandleGatewayAdResponse = AndroidHandleGatewayAdResponse.this;
            SendDiagnosticEvent.DefaultImpls.invoke$default(androidHandleGatewayAdResponse.sendDiagnosticEvent, !(aVar instanceof k.a) ? "native_load_file_task_success_time" : "native_load_file_task_failure_time", new Double(b.f(jB2, yc.d.MILLISECONDS)), null, null, this.$tmpAdObject, null, 44, null);
            l.a(aVar);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$4, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$4", f = "AndroidHandleGatewayAdResponse.kt", l = {194}, m = "invokeSuspend")
    public static final class AnonymousClass4 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ a0<AdPlayer> $adPlayer;
        final /* synthetic */ LoadEvent $loadEvent;
        final /* synthetic */ ByteString $opportunityId;
        final /* synthetic */ AdResponseOuterClass.AdResponse $response;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass4(LoadEvent loadEvent, ByteString byteString, AdResponseOuterClass.AdResponse adResponse, a0<AdPlayer> a0Var, d<? super AnonymousClass4> dVar) {
            super(2, dVar);
            this.$loadEvent = loadEvent;
            this.$opportunityId = byteString;
            this.$response = adResponse;
            this.$adPlayer = a0Var;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidHandleGatewayAdResponse.this.new AnonymousClass4(this.$loadEvent, this.$opportunityId, this.$response, this.$adPlayer, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass4) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                AndroidHandleGatewayAdResponse androidHandleGatewayAdResponse = AndroidHandleGatewayAdResponse.this;
                Error error = new Error(((LoadEvent.Error) this.$loadEvent).getMessage());
                ByteString byteString = this.$opportunityId;
                AdResponseOuterClass.AdResponse adResponse = this.$response;
                AdPlayer adPlayer = (AdPlayer) this.$adPlayer.f27018a;
                this.label = 1;
                Object objCleanup = androidHandleGatewayAdResponse.cleanup(error, byteString, adResponse, adPlayer, this);
                hc.a aVar = hc.a.f23978a;
                if (objCleanup == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$5, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$invoke$5", f = "AndroidHandleGatewayAdResponse.kt", l = {220}, m = "invokeSuspend")
    public static final class AnonymousClass5 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ a0<AdPlayer> $adPlayer;
        final /* synthetic */ ByteString $opportunityId;
        final /* synthetic */ AdResponseOuterClass.AdResponse $response;
        final /* synthetic */ CancellationException $t;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass5(CancellationException cancellationException, ByteString byteString, AdResponseOuterClass.AdResponse adResponse, a0<AdPlayer> a0Var, d<? super AnonymousClass5> dVar) {
            super(2, dVar);
            this.$t = cancellationException;
            this.$opportunityId = byteString;
            this.$response = adResponse;
            this.$adPlayer = a0Var;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidHandleGatewayAdResponse.this.new AnonymousClass5(this.$t, this.$opportunityId, this.$response, this.$adPlayer, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass5) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                AndroidHandleGatewayAdResponse androidHandleGatewayAdResponse = AndroidHandleGatewayAdResponse.this;
                CancellationException cancellationException = this.$t;
                ByteString byteString = this.$opportunityId;
                AdResponseOuterClass.AdResponse adResponse = this.$response;
                AdPlayer adPlayer = (AdPlayer) this.$adPlayer.f27018a;
                this.label = 1;
                Object objCleanup = androidHandleGatewayAdResponse.cleanup(cancellationException, byteString, adResponse, adPlayer, this);
                hc.a aVar = hc.a.f23978a;
                if (objCleanup == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    public AndroidHandleGatewayAdResponse(AdRepository adRepository, AndroidGetWebViewContainerUseCase androidGetWebViewContainerUseCase, GetWebViewBridgeUseCase getWebViewBridgeUseCase, DeviceInfoRepository deviceInfoRepository, HandleInvocationsFromAdViewer handleInvocationsFromAdViewer, CampaignRepository campaignRepository, SendDiagnosticEvent sendDiagnosticEvent, GetOperativeEventApi getOperativeEventApi, GetLatestWebViewConfiguration getLatestWebViewConfiguration, AdPlayerScope adPlayerScope, GetAdPlayer getAdPlayer, CacheWebViewAssets cacheWebViewAssets) {
        this.adRepository = adRepository;
        this.getWebViewContainerUseCase = androidGetWebViewContainerUseCase;
        this.getWebViewBridge = getWebViewBridgeUseCase;
        this.deviceInfoRepository = deviceInfoRepository;
        this.getHandleInvocationsFromAdViewer = handleInvocationsFromAdViewer;
        this.campaignRepository = campaignRepository;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.getOperativeEventApi = getOperativeEventApi;
        this.getLatestWebViewConfiguration = getLatestWebViewConfiguration;
        this.adPlayerScope = adPlayerScope;
        this.getAdPlayer = getAdPlayer;
        this.cacheWebViewAssets = cacheWebViewAssets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:8:0x0016  */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0097, code lost:
    
        if (r15.destroy(r9) == r13) goto L30;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object cleanup(java.lang.Throwable r15, com.google.protobuf.ByteString r16, gatewayprotocol.v1.AdResponseOuterClass.AdResponse r17, com.unity3d.ads.adplayer.AdPlayer r18, gc.d<? super cc.r> r19) {
        /*
            r14 = this;
            r0 = r19
            boolean r1 = r0 instanceof com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse.AnonymousClass1
            if (r1 == 0) goto L16
            r1 = r0
            com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$cleanup$1 r1 = (com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse.AnonymousClass1) r1
            int r2 = r1.label
            r3 = -2147483648(0xffffffff80000000, float:-0.0)
            r4 = r2 & r3
            if (r4 == 0) goto L16
            int r2 = r2 - r3
            r1.label = r2
        L14:
            r9 = r1
            goto L1c
        L16:
            com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$cleanup$1 r1 = new com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse$cleanup$1
            r1.<init>(r0)
            goto L14
        L1c:
            java.lang.Object r0 = r9.result
            int r1 = r9.label
            r12 = 2
            r2 = 1
            hc.a r13 = hc.a.f23978a
            if (r1 == 0) goto L3e
            if (r1 == r2) goto L36
            if (r1 != r12) goto L2e
            cc.l.a(r0)
            goto L9a
        L2e:
            java.lang.IllegalStateException r15 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r15.<init>(r0)
            throw r15
        L36:
            java.lang.Object r15 = r9.L$0
            com.unity3d.ads.adplayer.AdPlayer r15 = (com.unity3d.ads.adplayer.AdPlayer) r15
            cc.l.a(r0)
            goto L8c
        L3e:
            cc.l.a(r0)
            gatewayprotocol.v1.OperativeEventErrorDataKt$Dsl$Companion r0 = gatewayprotocol.v1.OperativeEventErrorDataKt.Dsl.Companion
            gatewayprotocol.v1.OperativeEventRequestOuterClass$OperativeEventErrorData$Builder r1 = gatewayprotocol.v1.OperativeEventRequestOuterClass.OperativeEventErrorData.newBuilder()
            gatewayprotocol.v1.OperativeEventErrorDataKt$Dsl r0 = r0._create(r1)
            gatewayprotocol.v1.OperativeEventRequestOuterClass$OperativeEventErrorType r1 = gatewayprotocol.v1.OperativeEventRequestOuterClass.OperativeEventErrorType.OPERATIVE_EVENT_ERROR_TYPE_UNSPECIFIED
            r0.setErrorType(r1)
            java.lang.Throwable r1 = r15.getCause()
            if (r1 == 0) goto L5c
            java.lang.String r1 = r1.getMessage()
            if (r1 != 0) goto L64
        L5c:
            java.lang.String r1 = r15.getMessage()
            if (r1 != 0) goto L64
            java.lang.String r1 = ""
        L64:
            r0.setMessage(r1)
            gatewayprotocol.v1.OperativeEventRequestOuterClass$OperativeEventErrorData r15 = r0._build()
            com.unity3d.ads.core.domain.events.GetOperativeEventApi r0 = r14.getOperativeEventApi
            gatewayprotocol.v1.OperativeEventRequestOuterClass$OperativeEventType r3 = gatewayprotocol.v1.OperativeEventRequestOuterClass.OperativeEventType.OPERATIVE_EVENT_TYPE_LOAD_ERROR
            com.google.protobuf.ByteString r5 = r17.getTrackingToken()
            com.google.protobuf.ByteString r6 = r15.toByteString()
            r15 = r18
            r9.L$0 = r15
            r9.label = r2
            r7 = 0
            r8 = 0
            r10 = 48
            r11 = 0
            r4 = r16
            r2 = r0
            java.lang.Object r0 = com.unity3d.ads.core.domain.events.GetOperativeEventApi.invoke$default(r2, r3, r4, r5, r6, r7, r8, r9, r10, r11)
            if (r0 != r13) goto L8c
            goto L99
        L8c:
            if (r15 == 0) goto L9d
            r0 = 0
            r9.L$0 = r0
            r9.label = r12
            java.lang.Object r15 = r15.destroy(r9)
            if (r15 != r13) goto L9a
        L99:
            return r13
        L9a:
            cc.r r15 = cc.r.f5602a
            return r15
        L9d:
            cc.r r15 = cc.r.f5602a
            return r15
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse.cleanup(java.lang.Throwable, com.google.protobuf.ByteString, gatewayprotocol.v1.AdResponseOuterClass$AdResponse, com.unity3d.ads.adplayer.AdPlayer, gc.d):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:109:0x0349  */
    /* JADX WARN: Code duplicated, block: B:111:0x034e  */
    /* JADX WARN: Code duplicated, block: B:119:0x0451  */
    /* JADX WARN: Code duplicated, block: B:122:0x045c A[Catch: CancellationException -> 0x04ea, TRY_LEAVE, TryCatch #16 {CancellationException -> 0x04ea, blocks: (B:120:0x0456, B:122:0x045c, B:124:0x0465, B:127:0x047c), top: B:205:0x0456 }] */
    /* JADX WARN: Code duplicated, block: B:133:0x04b0  */
    /* JADX WARN: Code duplicated, block: B:134:0x04b2  */
    /* JADX WARN: Code duplicated, block: B:145:0x04ff A[Catch: CancellationException -> 0x04d0, TryCatch #10 {CancellationException -> 0x04d0, blocks: (B:135:0x04b4, B:131:0x0498, B:145:0x04ff, B:147:0x053a, B:154:0x0553, B:149:0x0540, B:151:0x0546, B:153:0x054e), top: B:180:0x0026 }] */
    /* JADX WARN: Code duplicated, block: B:147:0x053a A[Catch: CancellationException -> 0x04d0, TryCatch #10 {CancellationException -> 0x04d0, blocks: (B:135:0x04b4, B:131:0x0498, B:145:0x04ff, B:147:0x053a, B:154:0x0553, B:149:0x0540, B:151:0x0546, B:153:0x054e), top: B:180:0x0026 }] */
    /* JADX WARN: Code duplicated, block: B:149:0x0540 A[Catch: CancellationException -> 0x04d0, TryCatch #10 {CancellationException -> 0x04d0, blocks: (B:135:0x04b4, B:131:0x0498, B:145:0x04ff, B:147:0x053a, B:154:0x0553, B:149:0x0540, B:151:0x0546, B:153:0x054e), top: B:180:0x0026 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x026d  */
    /* JADX WARN: Code duplicated, block: B:80:0x027b A[Catch: CancellationException -> 0x008e, TryCatch #14 {CancellationException -> 0x008e, blocks: (B:21:0x0083, B:78:0x0271, B:80:0x027b, B:82:0x0291, B:87:0x02a2, B:89:0x02ab, B:92:0x02c4, B:158:0x055e, B:88:0x02a6), top: B:180:0x0026, inners: #18 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x0291 A[Catch: CancellationException -> 0x008e, TryCatch #14 {CancellationException -> 0x008e, blocks: (B:21:0x0083, B:78:0x0271, B:80:0x027b, B:82:0x0291, B:87:0x02a2, B:89:0x02ab, B:92:0x02c4, B:158:0x055e, B:88:0x02a6), top: B:180:0x0026, inners: #18 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x029e  */
    /* JADX WARN: Code duplicated, block: B:85:0x029f  */
    /* JADX WARN: Code duplicated, block: B:87:0x02a2 A[Catch: CancellationException -> 0x008e, TRY_LEAVE, TryCatch #14 {CancellationException -> 0x008e, blocks: (B:21:0x0083, B:78:0x0271, B:80:0x027b, B:82:0x0291, B:87:0x02a2, B:89:0x02ab, B:92:0x02c4, B:158:0x055e, B:88:0x02a6), top: B:180:0x0026, inners: #18 }] */
    /* JADX WARN: Code duplicated, block: B:8:0x001a  */
    /* JADX WARN: Code duplicated, block: B:91:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:98:0x0318  */
    /* JADX WARN: Code restructure failed: missing block: B:171:0x05b8, code lost:
    
        if (zc.f.d(r0, r15, r9) == r14) goto L172;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r19v0 */
    /* JADX WARN: Type inference failed for: r19v1 */
    /* JADX WARN: Type inference failed for: r19v12 */
    /* JADX WARN: Type inference failed for: r19v19 */
    /* JADX WARN: Type inference failed for: r19v2, types: [gatewayprotocol.v1.AdResponseOuterClass$AdResponse] */
    /* JADX WARN: Type inference failed for: r19v20 */
    /* JADX WARN: Type inference failed for: r19v3 */
    /* JADX WARN: Type inference failed for: r19v4 */
    /* JADX WARN: Type inference failed for: r20v0 */
    /* JADX WARN: Type inference failed for: r20v1 */
    /* JADX WARN: Type inference failed for: r20v14 */
    /* JADX WARN: Type inference failed for: r20v16 */
    /* JADX WARN: Type inference failed for: r20v19, types: [java.lang.Object, kotlin.jvm.internal.a0] */
    /* JADX WARN: Type inference failed for: r20v2 */
    /* JADX WARN: Type inference failed for: r20v20 */
    /* JADX WARN: Type inference failed for: r20v22 */
    /* JADX WARN: Type inference failed for: r20v23 */
    /* JADX WARN: Type inference failed for: r20v24 */
    /* JADX WARN: Type inference failed for: r20v25 */
    /* JADX WARN: Type inference failed for: r20v3 */
    /* JADX WARN: Type inference failed for: r20v4, types: [kotlin.jvm.internal.a0] */
    /* JADX WARN: Type inference failed for: r20v5 */
    /* JADX WARN: Type inference failed for: r20v6 */
    /* JADX WARN: Type inference failed for: r2v14, types: [T, com.unity3d.ads.adplayer.AdPlayer] */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v16 */
    /* JADX WARN: Type inference failed for: r4v18 */
    /* JADX WARN: Type inference failed for: r4v19, types: [java.lang.Object, kotlin.jvm.internal.a0] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v24 */
    /* JADX WARN: Type inference failed for: r4v25 */
    /* JADX WARN: Type inference failed for: r4v26 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v37 */
    /* JADX WARN: Type inference failed for: r4v38 */
    /* JADX WARN: Type inference failed for: r4v39 */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v40 */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3 */
    /* JADX WARN: Type inference failed for: r5v30 */
    /* JADX WARN: Type inference failed for: r5v35 */
    /* JADX WARN: Type inference failed for: r5v38 */
    /* JADX WARN: Type inference failed for: r5v45 */
    /* JADX WARN: Type inference failed for: r5v46 */
    /* JADX WARN: Type inference failed for: r5v47 */
    /* JADX WARN: Type inference failed for: r5v48 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v9, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v16 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v22, types: [kotlin.jvm.internal.a0] */
    /* JADX WARN: Type inference failed for: r7v34 */
    @Override // com.unity3d.ads.core.domain.HandleGatewayAdResponse
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object invoke(com.unity3d.ads.UnityAdsLoadOptions r58, com.google.protobuf.ByteString r59, gatewayprotocol.v1.AdResponseOuterClass.AdResponse r60, android.content.Context r61, java.lang.String r62, gatewayprotocol.v1.DiagnosticEventRequestOuterClass.DiagnosticAdType r63, boolean r64, gc.d<? super com.unity3d.ads.core.data.model.LoadResult> r65) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1494
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse.invoke(com.unity3d.ads.UnityAdsLoadOptions, com.google.protobuf.ByteString, gatewayprotocol.v1.AdResponseOuterClass$AdResponse, android.content.Context, java.lang.String, gatewayprotocol.v1.DiagnosticEventRequestOuterClass$DiagnosticAdType, boolean, gc.d):java.lang.Object");
    }
}
