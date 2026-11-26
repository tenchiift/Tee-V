package com.unity3d.ads.core.domain;

import android.content.Context;
import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.UnityAdsErrorKt;
import com.unity3d.ads.UnityAdsLoadOptions;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.LoadResult;
import com.unity3d.ads.core.data.model.exception.GatewayException;
import com.unity3d.ads.core.data.model.exception.NetworkTimeoutException;
import com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.gatewayclient.GatewayClient;
import gatewayprotocol.v1.AdRequestOuterClass;
import gatewayprotocol.v1.DiagnosticEventRequestOuterClass;
import gatewayprotocol.v1.ErrorOuterClass;
import gatewayprotocol.v1.HeaderBiddingAdMarkupOuterClass;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidLoad implements Load {
    private final AdRepository adRepository;
    private final y defaultDispatcher;
    private final GatewayClient gatewayClient;
    private final GetAdPlayerConfigRequest getAdPlayerConfigRequest;
    private final GetAdRequest getAdRequest;
    private final GetRequestPolicy getRequestPolicy;
    private final HandleGatewayAdResponse handleGatewayAdResponse;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;
    private final ValidateExtrasSize validateExtrasSize;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidLoad$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidLoad$invoke$2", f = "AndroidLoad.kt", l = {88, 92, 109, 113, 152}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super LoadResult>, Object> {
        final /* synthetic */ AdRequestOuterClass.BannerSize $bannerSize;
        final /* synthetic */ Context $context;
        final /* synthetic */ HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup $headerBiddingAdMarkup;
        final /* synthetic */ UnityAdsLoadOptions $loadOptions;
        final /* synthetic */ ByteString $opportunityId;
        final /* synthetic */ String $placement;
        int I$0;
        long J$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(AdRequestOuterClass.BannerSize bannerSize, HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup headerBiddingAdMarkup, ByteString byteString, String str, UnityAdsLoadOptions unityAdsLoadOptions, Context context, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$bannerSize = bannerSize;
            this.$headerBiddingAdMarkup = headerBiddingAdMarkup;
            this.$opportunityId = byteString;
            this.$placement = str;
            this.$loadOptions = unityAdsLoadOptions;
            this.$context = context;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = AndroidLoad.this.new AnonymousClass2(this.$bannerSize, this.$headerBiddingAdMarkup, this.$opportunityId, this.$placement, this.$loadOptions, this.$context, dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super LoadResult> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:101:0x0282 A[Catch: UnityAdsNetworkException -> 0x0023, TryCatch #1 {UnityAdsNetworkException -> 0x0023, blocks: (B:9:0x001c, B:127:0x0356, B:129:0x035c, B:131:0x036a, B:132:0x037d, B:133:0x0384, B:136:0x0389, B:137:0x038e, B:95:0x024a, B:99:0x025d, B:101:0x0282, B:103:0x0296, B:108:0x02a3, B:110:0x02b9, B:112:0x0304, B:113:0x030b, B:115:0x0315, B:116:0x0323, B:117:0x0329, B:121:0x0340, B:94:0x0243, B:21:0x0054, B:81:0x01fb, B:65:0x0180, B:69:0x0193, B:64:0x0179, B:29:0x0084, B:51:0x012b, B:32:0x0095, B:34:0x00a1, B:36:0x00b7, B:41:0x00c0, B:44:0x00c8, B:46:0x00f0, B:48:0x0101, B:71:0x01c1, B:73:0x01da, B:75:0x01de, B:43:0x00c5), top: B:146:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:103:0x0296 A[Catch: UnityAdsNetworkException -> 0x0023, TryCatch #1 {UnityAdsNetworkException -> 0x0023, blocks: (B:9:0x001c, B:127:0x0356, B:129:0x035c, B:131:0x036a, B:132:0x037d, B:133:0x0384, B:136:0x0389, B:137:0x038e, B:95:0x024a, B:99:0x025d, B:101:0x0282, B:103:0x0296, B:108:0x02a3, B:110:0x02b9, B:112:0x0304, B:113:0x030b, B:115:0x0315, B:116:0x0323, B:117:0x0329, B:121:0x0340, B:94:0x0243, B:21:0x0054, B:81:0x01fb, B:65:0x0180, B:69:0x0193, B:64:0x0179, B:29:0x0084, B:51:0x012b, B:32:0x0095, B:34:0x00a1, B:36:0x00b7, B:41:0x00c0, B:44:0x00c8, B:46:0x00f0, B:48:0x0101, B:71:0x01c1, B:73:0x01da, B:75:0x01de, B:43:0x00c5), top: B:146:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:107:0x02a0  */
        /* JADX WARN: Code duplicated, block: B:110:0x02b9 A[Catch: UnityAdsNetworkException -> 0x0023, TryCatch #1 {UnityAdsNetworkException -> 0x0023, blocks: (B:9:0x001c, B:127:0x0356, B:129:0x035c, B:131:0x036a, B:132:0x037d, B:133:0x0384, B:136:0x0389, B:137:0x038e, B:95:0x024a, B:99:0x025d, B:101:0x0282, B:103:0x0296, B:108:0x02a3, B:110:0x02b9, B:112:0x0304, B:113:0x030b, B:115:0x0315, B:116:0x0323, B:117:0x0329, B:121:0x0340, B:94:0x0243, B:21:0x0054, B:81:0x01fb, B:65:0x0180, B:69:0x0193, B:64:0x0179, B:29:0x0084, B:51:0x012b, B:32:0x0095, B:34:0x00a1, B:36:0x00b7, B:41:0x00c0, B:44:0x00c8, B:46:0x00f0, B:48:0x0101, B:71:0x01c1, B:73:0x01da, B:75:0x01de, B:43:0x00c5), top: B:146:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:112:0x0304 A[Catch: UnityAdsNetworkException -> 0x0023, TryCatch #1 {UnityAdsNetworkException -> 0x0023, blocks: (B:9:0x001c, B:127:0x0356, B:129:0x035c, B:131:0x036a, B:132:0x037d, B:133:0x0384, B:136:0x0389, B:137:0x038e, B:95:0x024a, B:99:0x025d, B:101:0x0282, B:103:0x0296, B:108:0x02a3, B:110:0x02b9, B:112:0x0304, B:113:0x030b, B:115:0x0315, B:116:0x0323, B:117:0x0329, B:121:0x0340, B:94:0x0243, B:21:0x0054, B:81:0x01fb, B:65:0x0180, B:69:0x0193, B:64:0x0179, B:29:0x0084, B:51:0x012b, B:32:0x0095, B:34:0x00a1, B:36:0x00b7, B:41:0x00c0, B:44:0x00c8, B:46:0x00f0, B:48:0x0101, B:71:0x01c1, B:73:0x01da, B:75:0x01de, B:43:0x00c5), top: B:146:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:115:0x0315 A[Catch: UnityAdsNetworkException -> 0x0023, TryCatch #1 {UnityAdsNetworkException -> 0x0023, blocks: (B:9:0x001c, B:127:0x0356, B:129:0x035c, B:131:0x036a, B:132:0x037d, B:133:0x0384, B:136:0x0389, B:137:0x038e, B:95:0x024a, B:99:0x025d, B:101:0x0282, B:103:0x0296, B:108:0x02a3, B:110:0x02b9, B:112:0x0304, B:113:0x030b, B:115:0x0315, B:116:0x0323, B:117:0x0329, B:121:0x0340, B:94:0x0243, B:21:0x0054, B:81:0x01fb, B:65:0x0180, B:69:0x0193, B:64:0x0179, B:29:0x0084, B:51:0x012b, B:32:0x0095, B:34:0x00a1, B:36:0x00b7, B:41:0x00c0, B:44:0x00c8, B:46:0x00f0, B:48:0x0101, B:71:0x01c1, B:73:0x01da, B:75:0x01de, B:43:0x00c5), top: B:146:0x0010 }] */
        /* JADX WARN: Code duplicated, block: B:57:0x0162  */
        /* JADX WARN: Code duplicated, block: B:67:0x018e  */
        /* JADX WARN: Code duplicated, block: B:68:0x0191  */
        /* JADX WARN: Code duplicated, block: B:87:0x022e  */
        /* JADX WARN: Code duplicated, block: B:97:0x0258  */
        /* JADX WARN: Code duplicated, block: B:98:0x025b  */
        /* JADX WARN: Code restructure failed: missing block: B:125:0x0353, code lost:
        
            if (r0 == r14) goto L126;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r15v10 */
        /* JADX WARN: Type inference failed for: r15v3, types: [int] */
        /* JADX WARN: Type inference failed for: r15v4, types: [int] */
        /* JADX WARN: Type inference failed for: r15v5 */
        /* JADX WARN: Type inference failed for: r15v6 */
        /* JADX WARN: Type inference failed for: r15v9 */
        /* JADX WARN: Type inference failed for: r32v0 */
        /* JADX WARN: Type inference failed for: r3v11 */
        /* JADX WARN: Type inference failed for: r3v12 */
        /* JADX WARN: Type inference failed for: r3v13 */
        /* JADX WARN: Type inference failed for: r3v14 */
        /* JADX WARN: Type inference failed for: r3v15 */
        /* JADX WARN: Type inference failed for: r3v16 */
        /* JADX WARN: Type inference failed for: r3v17 */
        /* JADX WARN: Type inference failed for: r3v19 */
        /* JADX WARN: Type inference failed for: r3v20 */
        /* JADX WARN: Type inference failed for: r3v21 */
        /* JADX WARN: Type inference failed for: r3v22 */
        /* JADX WARN: Type inference failed for: r3v23 */
        /* JADX WARN: Type inference failed for: r3v25 */
        /* JADX WARN: Type inference failed for: r3v26 */
        /* JADX WARN: Type inference failed for: r3v29, types: [int] */
        /* JADX WARN: Type inference failed for: r3v32, types: [int] */
        /* JADX WARN: Type inference failed for: r3v33 */
        /* JADX WARN: Type inference failed for: r3v34 */
        /* JADX WARN: Type inference failed for: r3v35 */
        /* JADX WARN: Type inference failed for: r3v36 */
        /* JADX WARN: Type inference failed for: r3v37 */
        /* JADX WARN: Type inference failed for: r3v38 */
        /* JADX WARN: Type inference failed for: r3v39 */
        /* JADX WARN: Type inference failed for: r3v40 */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r34) {
            /*
                Method dump skipped, instruction units count: 923
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.AndroidLoad.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public AndroidLoad(y yVar, GetAdRequest getAdRequest, GetAdPlayerConfigRequest getAdPlayerConfigRequest, GetRequestPolicy getRequestPolicy, HandleGatewayAdResponse handleGatewayAdResponse, SessionRepository sessionRepository, GatewayClient gatewayClient, AdRepository adRepository, SendDiagnosticEvent sendDiagnosticEvent, ValidateExtrasSize validateExtrasSize) {
        this.defaultDispatcher = yVar;
        this.getAdRequest = getAdRequest;
        this.getAdPlayerConfigRequest = getAdPlayerConfigRequest;
        this.getRequestPolicy = getRequestPolicy;
        this.handleGatewayAdResponse = handleGatewayAdResponse;
        this.sessionRepository = sessionRepository;
        this.gatewayClient = gatewayClient;
        this.adRepository = adRepository;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.validateExtrasSize = validateExtrasSize;
    }

    public static final /* synthetic */ void access$incrementLoadRequestAdmCount(AndroidLoad androidLoad, boolean z10) {
    }

    public static final /* synthetic */ void access$incrementLoadRequestCount(AndroidLoad androidLoad, boolean z10) {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AdObject getTmpAdObject(ByteString byteString, String str, boolean z10, DiagnosticEventRequestOuterClass.DiagnosticAdType diagnosticAdType, UnityAdsLoadOptions unityAdsLoadOptions) {
        return new AdObject(byteString, str, ByteString.EMPTY, false, null, null, null, false, null, null, null, unityAdsLoadOptions, z10, diagnosticAdType, null, null, null, null, null, 509432, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final LoadResult.Failure handleGatewayException(UnityAdsNetworkException unityAdsNetworkException) {
        ErrorOuterClass.PublicErrorCode errorCode;
        String loadErrorMsg;
        ErrorOuterClass.PublicErrorCode errorCode2;
        boolean z10 = unityAdsNetworkException instanceof NetworkTimeoutException;
        if (z10) {
            errorCode = ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_TIMEOUT;
        } else if (!(unityAdsNetworkException instanceof GatewayException) || (errorCode = ((GatewayException) unityAdsNetworkException).getErrorCode()) == null) {
            errorCode = ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_LOAD_NETWORK;
        }
        ErrorOuterClass.PublicErrorCode publicErrorCode = errorCode;
        if (z10) {
            loadErrorMsg = UnityAdsErrorKt.MSG_BOLD_LOAD_FAIL_TIME_OUT;
        } else if (!(unityAdsNetworkException instanceof GatewayException) || (errorCode2 = ((GatewayException) unityAdsNetworkException).getErrorCode()) == null || (loadErrorMsg = UnityAdsErrorKt.getLoadErrorMsg(errorCode2)) == null) {
            loadErrorMsg = UnityAdsErrorKt.getLoadErrorMsg(ErrorOuterClass.PublicErrorCode.PUBLIC_ERROR_CODE_LOAD_NETWORK);
        }
        return new LoadResult.Failure(publicErrorCode, loadErrorMsg, unityAdsNetworkException, z10 ? "timeout" : "gateway", unityAdsNetworkException.getMessage(), false, 32, null);
    }

    private final void incrementLoadRequestAdmCount(boolean z10) {
        if (z10) {
            SessionRepository sessionRepository = this.sessionRepository;
        } else {
            SessionRepository sessionRepository2 = this.sessionRepository;
        }
    }

    private final void incrementLoadRequestCount(boolean z10) {
        if (z10) {
            SessionRepository sessionRepository = this.sessionRepository;
        } else {
            SessionRepository sessionRepository2 = this.sessionRepository;
        }
    }

    @Override // com.unity3d.ads.core.domain.Load
    public Object invoke(Context context, String str, ByteString byteString, HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup headerBiddingAdMarkup, AdRequestOuterClass.BannerSize bannerSize, UnityAdsLoadOptions unityAdsLoadOptions, d<? super LoadResult> dVar) {
        return f.d(this.defaultDispatcher, new AnonymousClass2(bannerSize, headerBiddingAdMarkup, byteString, str, unityAdsLoadOptions, context, null), dVar);
    }
}
