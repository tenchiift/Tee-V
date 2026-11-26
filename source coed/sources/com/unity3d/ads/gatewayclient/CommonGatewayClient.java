package com.unity3d.ads.gatewayclient;

import cc.j;
import cc.l;
import cc.r;
import com.google.protobuf.InvalidProtocolBufferException;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.data.model.exception.NetworkTimeoutException;
import com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.domain.HandleGatewayUniversalResponse;
import com.unity3d.ads.core.domain.HttpClientProvider;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.network.core.HttpClient;
import com.unity3d.services.core.network.model.HttpRequest;
import com.unity3d.services.core.network.model.HttpResponse;
import com.unity3d.services.core.network.model.HttpResponseKt;
import com.unity3d.services.core.network.model.RequestType;
import dc.b0;
import gatewayprotocol.v1.ErrorKt;
import gatewayprotocol.v1.ErrorOuterClass;
import gatewayprotocol.v1.UniversalRequestOuterClass;
import gatewayprotocol.v1.UniversalResponseKt;
import gatewayprotocol.v1.UniversalResponseOuterClass;
import gc.d;
import hc.a;
import ic.c;
import ic.e;
import ic.i;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import kotlin.jvm.internal.g;
import pc.p;
import yc.b;
import yc.f;
import zc.c0;
import zc.e2;
import zc.g2;
import zc.m0;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonGatewayClient implements GatewayClient {
    public static final int CODE_400 = 400;
    public static final int CODE_599 = 599;
    public static final int CODE_TOO_MANY_REQUESTS = 429;
    public static final Companion Companion = new Companion(null);
    public static final String HEADER_CONTENT_TYPE = "Content-Type";
    public static final String HEADER_PROTOBUF = "application/x-protobuf";
    public static final String HEADER_RETRY_AFTER = "Retry-After";
    public static final String HEADER_RETRY_ATTEMPT = "X-RETRY-ATTEMPT";
    private final HandleGatewayUniversalResponse handleGatewayUniversalResponse;
    private final HttpClientProvider httpClientProvider;
    private final RequestUrlFactory requestUrlFactory;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final SessionRepository sessionRepository;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.gatewayclient.CommonGatewayClient$executeRequest$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.gatewayclient.CommonGatewayClient", f = "CommonGatewayClient.kt", l = {119, 120}, m = "executeRequest")
    public static final class AnonymousClass1 extends c {
        int I$0;
        long J$0;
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
            return CommonGatewayClient.this.executeRequest(null, 0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.gatewayclient.CommonGatewayClient$executeWithRetry$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.gatewayclient.CommonGatewayClient", f = "CommonGatewayClient.kt", l = {76, 82, 106}, m = "executeWithRetry")
    public static final class C05321 extends c {
        int I$0;
        long J$0;
        long J$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        public C05321(d<? super C05321> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonGatewayClient.this.executeWithRetry(null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.gatewayclient.CommonGatewayClient$request$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.gatewayclient.CommonGatewayClient", f = "CommonGatewayClient.kt", l = {60}, m = bj.f14408b)
    public static final class C05331 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C05331(d<? super C05331> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonGatewayClient.this.request(null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.gatewayclient.CommonGatewayClient$request$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.gatewayclient.CommonGatewayClient$request$2", f = "CommonGatewayClient.kt", l = {61}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super UniversalResponseOuterClass.UniversalResponse>, Object> {
        final /* synthetic */ OperationType $operationType;
        final /* synthetic */ UniversalRequestOuterClass.UniversalRequest $request;
        final /* synthetic */ RequestPolicy $requestPolicy;
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(OperationType operationType, String str, UniversalRequestOuterClass.UniversalRequest universalRequest, RequestPolicy requestPolicy, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$operationType = operationType;
            this.$url = str;
            this.$request = universalRequest;
            this.$requestPolicy = requestPolicy;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return CommonGatewayClient.this.new AnonymousClass2(this.$operationType, this.$url, this.$request, this.$requestPolicy, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super UniversalResponseOuterClass.UniversalResponse> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws NetworkTimeoutException {
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            CommonGatewayClient commonGatewayClient = CommonGatewayClient.this;
            String requestUrl = commonGatewayClient.requestUrlFactory.getRequestUrl(this.$operationType, this.$url);
            UniversalRequestOuterClass.UniversalRequest universalRequest = this.$request;
            RequestPolicy requestPolicy = this.$requestPolicy;
            OperationType operationType = this.$operationType;
            this.label = 1;
            Object objExecuteWithRetry = commonGatewayClient.executeWithRetry(requestUrl, universalRequest, requestPolicy, operationType, this);
            a aVar = a.f23978a;
            return objExecuteWithRetry == aVar ? aVar : objExecuteWithRetry;
        }
    }

    public CommonGatewayClient(HttpClientProvider httpClientProvider, HandleGatewayUniversalResponse handleGatewayUniversalResponse, SendDiagnosticEvent sendDiagnosticEvent, SessionRepository sessionRepository, RequestUrlFactory requestUrlFactory) {
        this.httpClientProvider = httpClientProvider;
        this.handleGatewayUniversalResponse = handleGatewayUniversalResponse;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.sessionRepository = sessionRepository;
        this.requestUrlFactory = requestUrlFactory;
    }

    private final HttpRequest buildHttpRequest(String str, Map<String, ? extends List<String>> map, RequestPolicy requestPolicy, UniversalRequestOuterClass.UniversalRequest universalRequest) {
        return new HttpRequest(str, null, RequestType.POST, universalRequest.toByteArray(), map, null, null, null, null, requestPolicy.getConnectTimeout(), requestPolicy.getReadTimeout(), requestPolicy.getWriteTimeout(), requestPolicy.getOverallTimeout(), true, null, null, 0, 115170, null);
    }

    private final long calculateDelayTime(long j, RequestPolicy requestPolicy, int i10) {
        return Math.min(calculateExponentialBackoff(j, requestPolicy, i10) + calculateJitter(requestPolicy.getRetryWaitBase(), requestPolicy.getRetryJitterPct()), requestPolicy.getRetryMaxInterval());
    }

    private final long calculateExponentialBackoff(long j, RequestPolicy requestPolicy, int i10) {
        if (i10 == 0) {
            return j;
        }
        return (long) (requestPolicy.getRetryScalingFactor() * j);
    }

    private final long calculateJitter(int i10, float f10) {
        if (f10 == 0.0f) {
            return 0L;
        }
        long j = (long) (i10 * f10);
        sc.d.f32657a.getClass();
        return sc.d.f32658b.w(-j, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:41:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:8:0x0018  */
    public final Object executeRequest(HttpRequest httpRequest, int i10, OperationType operationType, d<? super HttpResponse> dVar) {
        AnonymousClass1 anonymousClass1;
        int i11;
        OperationType operationType2;
        CommonGatewayClient commonGatewayClient;
        long j;
        int i12;
        CommonGatewayClient commonGatewayClient2;
        HttpRequest httpRequest2;
        OperationType operationType3;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i13 = anonymousClass1.label;
            if ((i13 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i13 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        AnonymousClass1 anonymousClass2 = anonymousClass1;
        Object objInvoke = anonymousClass2.result;
        int i14 = anonymousClass2.label;
        a aVar = a.f23978a;
        if (i14 != 0) {
            if (i14 != 1) {
                if (i14 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                long j10 = anonymousClass2.J$0;
                int i15 = anonymousClass2.I$0;
                operationType2 = (OperationType) anonymousClass2.L$1;
                commonGatewayClient = (CommonGatewayClient) anonymousClass2.L$0;
                try {
                    l.a(objInvoke);
                    j = j10;
                    i12 = i15;
                    try {
                        HttpResponse httpResponse = (HttpResponse) objInvoke;
                        new yc.g.a(j);
                        return httpResponse;
                    } catch (UnityAdsNetworkException e10) {
                        e = e10;
                        commonGatewayClient.sendNetworkErrorDiagnosticEvent(e, i12, operationType2, new yc.g.a(j));
                        return HttpResponseKt.toHttpResponse(e);
                    } catch (e2 e11) {
                        e = e11;
                        commonGatewayClient.sendNetworkErrorDiagnosticEvent(new NetworkTimeoutException("Gateway request was canceled due to exceeding timeout for operation", null, null, null, null, null, null, 126, null), i12, operationType2, new yc.g.a(j));
                        throw e;
                    }
                } catch (UnityAdsNetworkException e12) {
                    e = e12;
                    j = j10;
                    i12 = i15;
                    commonGatewayClient.sendNetworkErrorDiagnosticEvent(e, i12, operationType2, new yc.g.a(j));
                    return HttpResponseKt.toHttpResponse(e);
                } catch (e2 e13) {
                    e = e13;
                    j = j10;
                    i12 = i15;
                    commonGatewayClient.sendNetworkErrorDiagnosticEvent(new NetworkTimeoutException("Gateway request was canceled due to exceeding timeout for operation", null, null, null, null, null, null, 126, null), i12, operationType2, new yc.g.a(j));
                    throw e;
                }
            }
            long j11 = anonymousClass2.J$0;
            i12 = anonymousClass2.I$0;
            OperationType operationType4 = (OperationType) anonymousClass2.L$2;
            HttpRequest httpRequest3 = (HttpRequest) anonymousClass2.L$1;
            CommonGatewayClient commonGatewayClient3 = (CommonGatewayClient) anonymousClass2.L$0;
            try {
                l.a(objInvoke);
                j = j11;
                httpRequest2 = httpRequest3;
                commonGatewayClient2 = commonGatewayClient3;
                operationType3 = operationType4;
                try {
                    anonymousClass2.L$0 = commonGatewayClient2;
                    anonymousClass2.L$1 = operationType3;
                    anonymousClass2.L$2 = null;
                    anonymousClass2.I$0 = i12;
                    anonymousClass2.J$0 = j;
                    anonymousClass2.label = 2;
                    objInvoke = HttpClient.DefaultImpls.execute$default((HttpClient) objInvoke, httpRequest2, false, anonymousClass2, 2, null);
                    if (objInvoke != aVar) {
                        operationType2 = operationType3;
                        commonGatewayClient = commonGatewayClient2;
                        HttpResponse httpResponse2 = (HttpResponse) objInvoke;
                        new yc.g.a(j);
                        return httpResponse2;
                    }
                    return aVar;
                } catch (UnityAdsNetworkException e14) {
                    e = e14;
                    operationType2 = operationType3;
                    commonGatewayClient = commonGatewayClient2;
                    commonGatewayClient.sendNetworkErrorDiagnosticEvent(e, i12, operationType2, new yc.g.a(j));
                    return HttpResponseKt.toHttpResponse(e);
                } catch (e2 e15) {
                    e = e15;
                    operationType2 = operationType3;
                    commonGatewayClient = commonGatewayClient2;
                    commonGatewayClient.sendNetworkErrorDiagnosticEvent(new NetworkTimeoutException("Gateway request was canceled due to exceeding timeout for operation", null, null, null, null, null, null, 126, null), i12, operationType2, new yc.g.a(j));
                    throw e;
                }
            } catch (UnityAdsNetworkException e16) {
                e = e16;
                j = j11;
                operationType2 = operationType4;
                commonGatewayClient = commonGatewayClient3;
                commonGatewayClient.sendNetworkErrorDiagnosticEvent(e, i12, operationType2, new yc.g.a(j));
                return HttpResponseKt.toHttpResponse(e);
            } catch (e2 e17) {
                e = e17;
                j = j11;
                operationType2 = operationType4;
                commonGatewayClient = commonGatewayClient3;
                commonGatewayClient.sendNetworkErrorDiagnosticEvent(new NetworkTimeoutException("Gateway request was canceled due to exceeding timeout for operation", null, null, null, null, null, null, 126, null), i12, operationType2, new yc.g.a(j));
                throw e;
            }
        }
        l.a(objInvoke);
        long jB = yc.e.b();
        try {
            HttpClientProvider httpClientProvider = this.httpClientProvider;
            anonymousClass2.L$0 = this;
            anonymousClass2.L$1 = httpRequest;
            operationType2 = operationType;
            try {
                anonymousClass2.L$2 = operationType2;
                i11 = i10;
                try {
                    anonymousClass2.I$0 = i11;
                    anonymousClass2.J$0 = jB;
                    anonymousClass2.label = 1;
                    objInvoke = httpClientProvider.invoke(anonymousClass2);
                    if (objInvoke != aVar) {
                        commonGatewayClient2 = this;
                        httpRequest2 = httpRequest;
                        j = jB;
                        i12 = i11;
                        operationType3 = operationType2;
                        anonymousClass2.L$0 = commonGatewayClient2;
                        anonymousClass2.L$1 = operationType3;
                        anonymousClass2.L$2 = null;
                        anonymousClass2.I$0 = i12;
                        anonymousClass2.J$0 = j;
                        anonymousClass2.label = 2;
                        objInvoke = HttpClient.DefaultImpls.execute$default((HttpClient) objInvoke, httpRequest2, false, anonymousClass2, 2, null);
                        if (objInvoke != aVar) {
                            operationType2 = operationType3;
                            commonGatewayClient = commonGatewayClient2;
                            HttpResponse httpResponse3 = (HttpResponse) objInvoke;
                            new yc.g.a(j);
                            return httpResponse3;
                        }
                    }
                    return aVar;
                } catch (UnityAdsNetworkException e18) {
                    e = e18;
                    commonGatewayClient = this;
                    j = jB;
                    i12 = i11;
                    commonGatewayClient.sendNetworkErrorDiagnosticEvent(e, i12, operationType2, new yc.g.a(j));
                    return HttpResponseKt.toHttpResponse(e);
                } catch (e2 e19) {
                    e = e19;
                    commonGatewayClient = this;
                    j = jB;
                    i12 = i11;
                    commonGatewayClient.sendNetworkErrorDiagnosticEvent(new NetworkTimeoutException("Gateway request was canceled due to exceeding timeout for operation", null, null, null, null, null, null, 126, null), i12, operationType2, new yc.g.a(j));
                    throw e;
                }
            } catch (UnityAdsNetworkException e20) {
                e = e20;
                i11 = i10;
            } catch (e2 e21) {
                e = e21;
                i11 = i10;
            }
        } catch (UnityAdsNetworkException e22) {
            e = e22;
            i11 = i10;
            operationType2 = operationType;
        } catch (e2 e23) {
            e = e23;
            i11 = i10;
            operationType2 = operationType;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:23:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:26:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:29:0x0106 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x0107  */
    /* JADX WARN: Code duplicated, block: B:32:0x010f  */
    /* JADX WARN: Code duplicated, block: B:40:0x0141  */
    /* JADX WARN: Code duplicated, block: B:42:0x0146  */
    /* JADX WARN: Code duplicated, block: B:43:0x014b  */
    /* JADX WARN: Code duplicated, block: B:46:0x016b  */
    /* JADX WARN: Code duplicated, block: B:49:0x0185  */
    /* JADX WARN: Code duplicated, block: B:51:0x0196  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:49:0x0185 -> B:50:0x018b). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object executeWithRetry(java.lang.String r31, gatewayprotocol.v1.UniversalRequestOuterClass.UniversalRequest r32, com.unity3d.ads.gatewayclient.RequestPolicy r33, com.unity3d.ads.core.data.model.OperationType r34, gc.d<? super gatewayprotocol.v1.UniversalResponseOuterClass.UniversalResponse> r35) throws com.unity3d.ads.core.data.model.exception.NetworkTimeoutException {
        /*
            Method dump skipped, instruction units count: 469
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.gatewayclient.CommonGatewayClient.executeWithRetry(java.lang.String, gatewayprotocol.v1.UniversalRequestOuterClass$UniversalRequest, com.unity3d.ads.gatewayclient.RequestPolicy, com.unity3d.ads.core.data.model.OperationType, gc.d):java.lang.Object");
    }

    private final String getGatewayUrl(String str) {
        return !kotlin.jvm.internal.l.a(str, "http://=") ? str : this.sessionRepository.getGatewayUrl();
    }

    private final Map<String, List<String>> getHeaders(int i10) {
        ec.c cVar = new ec.c();
        cVar.put("Content-Type", Collections.singletonList(HEADER_PROTOBUF));
        if (i10 > 0) {
            cVar.put(HEADER_RETRY_ATTEMPT, Collections.singletonList(String.valueOf(i10)));
        }
        return cVar.k();
    }

    private final UniversalResponseOuterClass.UniversalResponse getUniversalResponse(HttpResponse httpResponse, OperationType operationType) {
        try {
            Object body = httpResponse.getBody();
            if (body instanceof byte[]) {
                return UniversalResponseOuterClass.UniversalResponse.parseFrom((byte[]) body);
            }
            if (body instanceof String) {
                return UniversalResponseOuterClass.UniversalResponse.parseFrom(((String) body).getBytes(xc.a.f36811b));
            }
            throw new InvalidProtocolBufferException("Could not parse response from gateway service");
        } catch (InvalidProtocolBufferException e10) {
            DeviceLog.debug("Failed to parse response from gateway service with exception: %s", e10.getLocalizedMessage());
            SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_network_parse_failure", null, b0.g(new j("operation", operationType.toString()), new j("reason", "protobuf_parsing"), new j("reason_debug", httpResponse.getBody().toString())), null, null, null, 58, null);
            UniversalResponseKt.Dsl dsl_create = UniversalResponseKt.Dsl.Companion._create(UniversalResponseOuterClass.UniversalResponse.newBuilder());
            ErrorKt.Dsl dsl_create2 = ErrorKt.Dsl.Companion._create(ErrorOuterClass.Error.newBuilder());
            dsl_create2.setErrorText("ERROR: Could not parse response from gateway service");
            dsl_create.setError(dsl_create2._build());
            return dsl_create._build();
        }
    }

    private final void sendNetworkErrorDiagnosticEvent(UnityAdsNetworkException unityAdsNetworkException, int i10, OperationType operationType, f fVar) {
        if (operationType == OperationType.DIAGNOSTIC_EVENT) {
            return;
        }
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_network_failure_time", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), b0.h(new j("operation", operationType.toString()), new j("retries", String.valueOf(i10)), new j("protocol", String.valueOf(unityAdsNetworkException.getProtocol())), new j("network_client", String.valueOf(unityAdsNetworkException.getClient())), new j("reason_code", String.valueOf(unityAdsNetworkException.getCode())), new j("reason_debug", unityAdsNetworkException.getMessage())), null, null, null, 56, null);
    }

    private final void sendNetworkSuccessDiagnosticEvent(HttpResponse httpResponse, int i10, OperationType operationType, f fVar) {
        if (operationType == OperationType.DIAGNOSTIC_EVENT) {
            return;
        }
        SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "native_network_success_time", Double.valueOf(TimeExtensionsKt.elapsedMillis(fVar)), b0.h(new j("operation", operationType.toString()), new j("retries", String.valueOf(i10)), new j("protocol", httpResponse.getProtocol()), new j("network_client", httpResponse.getClient()), new j("reason_code", String.valueOf(httpResponse.getStatusCode()))), null, null, null, 56, null);
    }

    private final boolean shouldRetry(int i10, long j, int i11) {
        return 400 <= i10 && i10 < 600 && j < ((long) i11);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0015  */
    @Override // com.unity3d.ads.gatewayclient.GatewayClient
    public Object request(String str, UniversalRequestOuterClass.UniversalRequest universalRequest, RequestPolicy requestPolicy, OperationType operationType, d<? super UniversalResponseOuterClass.UniversalResponse> dVar) throws Throwable {
        C05331 c05331;
        long jS;
        RequestPolicy requestPolicy2;
        if (dVar instanceof C05331) {
            c05331 = (C05331) dVar;
            int i10 = c05331.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c05331.label = i10 - Integer.MIN_VALUE;
            } else {
                c05331 = new C05331(dVar);
            }
        } else {
            c05331 = new C05331(dVar);
        }
        Object objC = c05331.result;
        int i11 = c05331.label;
        if (i11 == 0) {
            l.a(objC);
            int i12 = b.f37161d;
            int maxDuration = requestPolicy.getMaxDuration();
            yc.d dVar2 = yc.d.MILLISECONDS;
            if (dVar2.compareTo(yc.d.SECONDS) <= 0) {
                jS = yc.d.NANOSECONDS.f37171a.convert(maxDuration, dVar2.f37171a) << 1;
                int i13 = yc.c.f37163a;
            } else {
                jS = androidx.appcompat.widget.i.s(maxDuration, dVar2);
            }
            long j = jS;
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(operationType, str, universalRequest, requestPolicy, null);
            c05331.L$0 = requestPolicy;
            c05331.label = 1;
            objC = g2.c(m0.c(j), anonymousClass2, c05331);
            a aVar = a.f23978a;
            if (objC == aVar) {
                return aVar;
            }
            requestPolicy2 = requestPolicy;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            requestPolicy2 = (RequestPolicy) c05331.L$0;
            l.a(objC);
        }
        UniversalResponseOuterClass.UniversalResponse universalResponse = (UniversalResponseOuterClass.UniversalResponse) objC;
        if (universalResponse != null) {
            return universalResponse;
        }
        throw new NetworkTimeoutException("Gateway request timed out after " + requestPolicy2.getMaxDuration() + "ms", null, null, null, null, null, null, 126, null);
    }
}
