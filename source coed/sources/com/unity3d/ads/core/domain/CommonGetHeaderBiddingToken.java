package com.unity3d.ads.core.domain;

import androidx.appcompat.widget.y;
import cc.l;
import com.google.protobuf.ByteString;
import com.unity3d.ads.TokenConfiguration;
import com.unity3d.ads.core.domain.scar.FetchSignalsAndSendUseCase;
import com.unity3d.ads.core.domain.scar.ScarEligibleEffectiveUseCase;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import gatewayprotocol.v1.AdFormatOuterClass;
import gatewayprotocol.v1.HeaderBiddingTokenOuterClass;
import gc.d;
import ic.c;
import ic.e;
import java.util.List;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonGetHeaderBiddingToken implements GetHeaderBiddingToken {
    public static final Companion Companion = new Companion(null);
    public static final String HB_TOKEN_VERSION = "2";
    private final BuildHeaderBiddingToken buildHeaderBiddingToken;
    private final FetchSignalsAndSendUseCase fetchSignalsAndSendUseCase;
    private final ScarEligibleEffectiveUseCase scarEligibleEffectiveUseCase;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonGetHeaderBiddingToken$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.CommonGetHeaderBiddingToken", f = "CommonGetHeaderBiddingToken.kt", l = {15, 18}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonGetHeaderBiddingToken.this.invoke(0, null, this);
        }
    }

    public CommonGetHeaderBiddingToken(BuildHeaderBiddingToken buildHeaderBiddingToken, FetchSignalsAndSendUseCase fetchSignalsAndSendUseCase, ScarEligibleEffectiveUseCase scarEligibleEffectiveUseCase) {
        this.buildHeaderBiddingToken = buildHeaderBiddingToken;
        this.fetchSignalsAndSendUseCase = fetchSignalsAndSendUseCase;
        this.scarEligibleEffectiveUseCase = scarEligibleEffectiveUseCase;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.domain.GetHeaderBiddingToken
    public Object invoke(int i10, TokenConfiguration tokenConfiguration, d<? super String> dVar) {
        AnonymousClass1 anonymousClass1;
        TokenConfiguration tokenConfiguration2;
        List<AdFormatOuterClass.AdFormat> list;
        CommonGetHeaderBiddingToken commonGetHeaderBiddingToken;
        HeaderBiddingTokenOuterClass.HeaderBiddingToken headerBiddingToken;
        HeaderBiddingTokenOuterClass.HeaderBiddingToken headerBiddingToken2;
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
        Object obj = anonymousClass1.result;
        int i12 = anonymousClass1.label;
        hc.a aVar = hc.a.f23978a;
        if (i12 != 0) {
            if (i12 == 1) {
                i10 = anonymousClass1.I$0;
                list = (List) anonymousClass1.L$2;
                tokenConfiguration2 = (TokenConfiguration) anonymousClass1.L$1;
                commonGetHeaderBiddingToken = (CommonGetHeaderBiddingToken) anonymousClass1.L$0;
                l.a(obj);
            } else {
                if (i12 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                headerBiddingToken2 = (HeaderBiddingTokenOuterClass.HeaderBiddingToken) anonymousClass1.L$0;
                l.a(obj);
            }
            headerBiddingToken = headerBiddingToken2;
            return y.e("2:", ProtobufExtensionsKt.toBase64$default(headerBiddingToken.toByteString(), false, 1, null));
        }
        l.a(obj);
        List<AdFormatOuterClass.AdFormat> listInvoke = this.scarEligibleEffectiveUseCase.invoke(tokenConfiguration);
        BuildHeaderBiddingToken buildHeaderBiddingToken = this.buildHeaderBiddingToken;
        boolean z10 = !listInvoke.isEmpty();
        anonymousClass1.L$0 = this;
        anonymousClass1.L$1 = tokenConfiguration;
        anonymousClass1.L$2 = listInvoke;
        anonymousClass1.I$0 = i10;
        anonymousClass1.label = 1;
        Object objInvoke = buildHeaderBiddingToken.invoke(i10, tokenConfiguration, z10, anonymousClass1);
        if (objInvoke != aVar) {
            tokenConfiguration2 = tokenConfiguration;
            list = listInvoke;
            obj = objInvoke;
            commonGetHeaderBiddingToken = this;
        }
        return aVar;
        headerBiddingToken = (HeaderBiddingTokenOuterClass.HeaderBiddingToken) obj;
        if (!list.isEmpty()) {
            FetchSignalsAndSendUseCase fetchSignalsAndSendUseCase = commonGetHeaderBiddingToken.fetchSignalsAndSendUseCase;
            ByteString tokenId = headerBiddingToken.getTokenId();
            anonymousClass1.L$0 = headerBiddingToken;
            anonymousClass1.L$1 = null;
            anonymousClass1.L$2 = null;
            anonymousClass1.label = 2;
            if (fetchSignalsAndSendUseCase.invoke(i10, tokenId, tokenConfiguration2, anonymousClass1) != aVar) {
                headerBiddingToken2 = headerBiddingToken;
                headerBiddingToken = headerBiddingToken2;
            }
            return aVar;
        }
        return y.e("2:", ProtobufExtensionsKt.toBase64$default(headerBiddingToken.toByteString(), false, 1, null));
    }
}
