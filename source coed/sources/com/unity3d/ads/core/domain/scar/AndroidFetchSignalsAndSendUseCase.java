package com.unity3d.ads.core.domain.scar;

import cc.k;
import cc.l;
import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.TokenConfiguration;
import com.unity3d.ads.core.data.manager.ScarManager;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.services.ads.gmascar.models.BiddingSignals;
import gatewayprotocol.v1.AdFormatOuterClass;
import gatewayprotocol.v1.UniversalResponseOuterClass;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import pc.p;
import yc.g;
import zc.c0;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidFetchSignalsAndSendUseCase implements FetchSignalsAndSendUseCase {
    private final HandleGetTokenRequest handleGetTokenRequest;
    private final ScarEligibleEffectiveUseCase scarEligibleEffectiveUseCase;
    private final ScarManager scarManager;
    private final c0 scope;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.scar.AndroidFetchSignalsAndSendUseCase$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.scar.AndroidFetchSignalsAndSendUseCase$invoke$2", f = "AndroidFetchSignalsAndSendUseCase.kt", l = {35, 56}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ TokenConfiguration $tokenConfiguration;
        final /* synthetic */ ByteString $tokenId;
        final /* synthetic */ int $tokenNumber;
        long J$0;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(TokenConfiguration tokenConfiguration, int i10, ByteString byteString, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$tokenConfiguration = tokenConfiguration;
            this.$tokenNumber = i10;
            this.$tokenId = byteString;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidFetchSignalsAndSendUseCase.this.new AnonymousClass2(this.$tokenConfiguration, this.$tokenNumber, this.$tokenId, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:57:0x0116  */
        /* JADX WARN: Code duplicated, block: B:64:0x0125  */
        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            long jB;
            List<AdFormatOuterClass.AdFormat> list;
            Object signals;
            List<AdFormatOuterClass.AdFormat> list2;
            long j;
            Object objInvoke;
            UniversalResponseOuterClass.UniversalResponse universalResponse;
            String str;
            int i10 = this.label;
            a aVar = a.f23978a;
            try {
                try {
                    if (i10 == 0) {
                        l.a(obj);
                        jB = yc.e.b();
                        List<AdFormatOuterClass.AdFormat> listInvoke = AndroidFetchSignalsAndSendUseCase.this.scarEligibleEffectiveUseCase.invoke(this.$tokenConfiguration);
                        if (listInvoke.isEmpty()) {
                            return r.f5602a;
                        }
                        SendDiagnosticEvent.DefaultImpls.invoke$default(AndroidFetchSignalsAndSendUseCase.this.sendDiagnosticEvent, "native_scar_signals_collection_started", null, null, null, null, new Integer(this.$tokenNumber), 30, null);
                        try {
                            ScarManager scarManager = AndroidFetchSignalsAndSendUseCase.this.scarManager;
                            this.L$0 = listInvoke;
                            this.J$0 = jB;
                            this.label = 1;
                            signals = scarManager.getSignals(listInvoke, this);
                            if (signals != aVar) {
                                list = listInvoke;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            list = listInvoke;
                            signals = new k.a(th);
                        }
                        return aVar;
                    }
                    if (i10 != 1) {
                        if (i10 != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        j = this.J$0;
                        list2 = (List) this.L$0;
                        try {
                            l.a(obj);
                            objInvoke = obj;
                        } catch (Throwable th3) {
                            th = th3;
                            objInvoke = new k.a(th);
                        }
                        universalResponse = (UniversalResponseOuterClass.UniversalResponse) (objInvoke instanceof k.a ? null : objInvoke);
                        if (universalResponse != null || universalResponse.hasError()) {
                            str = "native_scar_signals_upload_failure_time";
                        } else {
                            str = "native_scar_signals_upload_success_time";
                        }
                        SendDiagnosticEvent.DefaultImpls.invoke$default(AndroidFetchSignalsAndSendUseCase.this.sendDiagnosticEvent, str, new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), AndroidFetchSignalsAndSendUseCase.this.getTags(list2), null, null, new Integer(this.$tokenNumber), 24, null);
                        return r.f5602a;
                    }
                    jB = this.J$0;
                    list = (List) this.L$0;
                    try {
                        l.a(obj);
                        signals = obj;
                    } catch (Throwable th4) {
                        th = th4;
                        signals = new k.a(th);
                    }
                    if (signals instanceof k.a) {
                        signals = null;
                    }
                    BiddingSignals biddingSignals = (BiddingSignals) signals;
                    SendDiagnosticEvent.DefaultImpls.invoke$default(AndroidFetchSignalsAndSendUseCase.this.sendDiagnosticEvent, biddingSignals != null ? "native_scar_signals_collection_success_time" : "native_scar_signals_collection_failure_time", new Double(TimeExtensionsKt.elapsedMillis(new g.a(jB))), AndroidFetchSignalsAndSendUseCase.this.getTags(list), null, null, new Integer(this.$tokenNumber), 24, null);
                    if (biddingSignals == null) {
                        return r.f5602a;
                    }
                    long jB2 = yc.e.b();
                    SendDiagnosticEvent.DefaultImpls.invoke$default(AndroidFetchSignalsAndSendUseCase.this.sendDiagnosticEvent, "native_scar_signals_upload_started", null, null, null, null, new Integer(this.$tokenNumber), 30, null);
                    AndroidFetchSignalsAndSendUseCase androidFetchSignalsAndSendUseCase = AndroidFetchSignalsAndSendUseCase.this;
                    ByteString byteString = this.$tokenId;
                    try {
                        HandleGetTokenRequest handleGetTokenRequest = androidFetchSignalsAndSendUseCase.handleGetTokenRequest;
                        this.L$0 = list;
                        this.J$0 = jB2;
                        this.label = 2;
                        objInvoke = handleGetTokenRequest.invoke(byteString, biddingSignals, this);
                        if (objInvoke != aVar) {
                            list2 = list;
                            j = jB2;
                            universalResponse = (UniversalResponseOuterClass.UniversalResponse) (objInvoke instanceof k.a ? null : objInvoke);
                            if (universalResponse != null) {
                                str = "native_scar_signals_upload_failure_time";
                            } else {
                                str = "native_scar_signals_upload_failure_time";
                            }
                            SendDiagnosticEvent.DefaultImpls.invoke$default(AndroidFetchSignalsAndSendUseCase.this.sendDiagnosticEvent, str, new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), AndroidFetchSignalsAndSendUseCase.this.getTags(list2), null, null, new Integer(this.$tokenNumber), 24, null);
                            return r.f5602a;
                        }
                        return aVar;
                    } catch (Throwable th5) {
                        th = th5;
                        list2 = list;
                        j = jB2;
                        objInvoke = new k.a(th);
                    }
                } catch (CancellationException e10) {
                    throw e10;
                }
            } catch (CancellationException e11) {
                throw e11;
            }
        }
    }

    public AndroidFetchSignalsAndSendUseCase(c0 c0Var, ScarManager scarManager, HandleGetTokenRequest handleGetTokenRequest, SendDiagnosticEvent sendDiagnosticEvent, ScarEligibleEffectiveUseCase scarEligibleEffectiveUseCase) {
        this.scope = c0Var;
        this.scarManager = scarManager;
        this.handleGetTokenRequest = handleGetTokenRequest;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.scarEligibleEffectiveUseCase = scarEligibleEffectiveUseCase;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<String, String> getTags(List<? extends AdFormatOuterClass.AdFormat> list) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (list.contains(AdFormatOuterClass.AdFormat.AD_FORMAT_BANNER)) {
            linkedHashMap.put("banner", "true");
        }
        if (list.contains(AdFormatOuterClass.AdFormat.AD_FORMAT_REWARDED)) {
            linkedHashMap.put("rewarded", "true");
        }
        if (list.contains(AdFormatOuterClass.AdFormat.AD_FORMAT_INTERSTITIAL)) {
            linkedHashMap.put("interstitial", "true");
        }
        return linkedHashMap;
    }

    @Override // com.unity3d.ads.core.domain.scar.FetchSignalsAndSendUseCase
    public Object invoke(int i10, ByteString byteString, TokenConfiguration tokenConfiguration, d<? super r> dVar) {
        f.b(this.scope, null, new AnonymousClass2(tokenConfiguration, i10, byteString, null), 3);
        return r.f5602a;
    }
}
