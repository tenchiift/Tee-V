package com.unity3d.services.core.network.core;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.ads.core.data.model.exception.NetworkTimeoutException;
import com.unity3d.ads.core.data.model.exception.UnityAdsNetworkException;
import com.unity3d.services.core.domain.ISDKDispatchers;
import com.unity3d.services.core.network.mapper.HttpRequestToOkHttpRequestKt;
import com.unity3d.services.core.network.model.HttpRequest;
import com.unity3d.services.core.network.model.HttpResponse;
import gc.d;
import hc.a;
import ic.c;
import ic.e;
import ic.i;
import java.io.IOException;
import java.net.SocketTimeoutException;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import kotlin.jvm.internal.g;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import pc.p;
import zc.c0;
import zc.f;
import zc.h;

/* JADX INFO: loaded from: classes3.dex */
public final class OkHttp3Client implements HttpClient {
    public static final Companion Companion = new Companion(null);
    public static final String MSG_CONNECTION_FAILED = "Network request failed";
    public static final String MSG_CONNECTION_TIMEOUT = "Network request timeout";
    public static final String NETWORK_CLIENT_OKHTTP = "refactored-okhttp";
    private final OkHttpClient client;
    private final ISDKDispatchers dispatchers;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.core.network.core.OkHttp3Client$execute$1, reason: invalid class name */
    @e(c = "com.unity3d.services.core.network.core.OkHttp3Client", f = "OkHttp3Client.kt", l = {134}, m = "execute")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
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
            return OkHttp3Client.this.execute(null, false, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.core.network.core.OkHttp3Client$executeBlocking$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.services.core.network.core.OkHttp3Client$executeBlocking$1", f = "OkHttp3Client.kt", l = {37}, m = "invokeSuspend")
    public static final class C05401 extends i implements p<c0, d<? super HttpResponse>, Object> {
        final /* synthetic */ HttpRequest $request;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C05401(HttpRequest httpRequest, d<? super C05401> dVar) {
            super(2, dVar);
            this.$request = httpRequest;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return OkHttp3Client.this.new C05401(this.$request, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super HttpResponse> dVar) {
            return ((C05401) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            OkHttp3Client okHttp3Client = OkHttp3Client.this;
            HttpRequest httpRequest = this.$request;
            this.label = 1;
            Object objExecute$default = HttpClient.DefaultImpls.execute$default(okHttp3Client, httpRequest, false, this, 2, null);
            a aVar = a.f23978a;
            return objExecute$default == aVar ? aVar : objExecute$default;
        }
    }

    public OkHttp3Client(ISDKDispatchers iSDKDispatchers, OkHttpClient okHttpClient) {
        this.dispatchers = iSDKDispatchers;
        this.client = okHttpClient;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.services.core.network.core.HttpClient
    public Object execute(HttpRequest httpRequest, final boolean z10, d<? super HttpResponse> dVar) throws UnityAdsNetworkException {
        AnonymousClass1 anonymousClass1;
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
        Object obj = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        try {
            if (i11 != 0) {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            Request okHttpProtoRequest = HttpRequestToOkHttpRequestKt.toOkHttpProtoRequest(httpRequest);
            OkHttpClient.Builder builderNewBuilder = this.client.newBuilder();
            long connectTimeout = httpRequest.getConnectTimeout();
            TimeUnit timeUnit = TimeUnit.MILLISECONDS;
            OkHttpClient okHttpClientBuild = builderNewBuilder.connectTimeout(connectTimeout, timeUnit).readTimeout(httpRequest.getReadTimeout(), timeUnit).writeTimeout(httpRequest.getWriteTimeout(), timeUnit).build();
            anonymousClass1.L$0 = httpRequest;
            anonymousClass1.L$1 = okHttpProtoRequest;
            anonymousClass1.L$2 = okHttpClientBuild;
            anonymousClass1.Z$0 = z10;
            anonymousClass1.label = 1;
            final zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(anonymousClass1));
            iVar.s();
            Call callNewCall = okHttpClientBuild.newCall(okHttpProtoRequest);
            iVar.u(new OkHttp3Client$execute$2$1(callNewCall));
            callNewCall.enqueue(new Callback() { // from class: com.unity3d.services.core.network.core.OkHttp3Client$execute$2$2
                @Override // okhttp3.Callback
                public void onFailure(Call call, IOException iOException) {
                    iVar.resumeWith(new k.a(iOException));
                }

                @Override // okhttp3.Callback
                public void onResponse(Call call, Response response) {
                    Long lO;
                    ResponseBody responseBodyBody = response.body();
                    if (responseBodyBody == null) {
                        iVar.resumeWith(new k.a(new UnityAdsNetworkException("Empty response", null, Integer.valueOf(response.code()), null, null, null, OkHttp3Client.NETWORK_CLIENT_OKHTTP, 58, null)));
                        return;
                    }
                    if (!response.isSuccessful()) {
                        responseBodyBody.close();
                        iVar.resumeWith(new k.a(new UnityAdsNetworkException("Network request failed with code " + response.code(), null, Integer.valueOf(response.code()), null, null, null, OkHttp3Client.NETWORK_CLIENT_OKHTTP, 58, null)));
                        return;
                    }
                    try {
                        Object objByteStream = z10 ? responseBodyBody.byteStream() : responseBodyBody.bytes();
                        h<HttpResponse> hVar = iVar;
                        int iCode = response.code();
                        Map<String, List<String>> multimap = response.headers().toMultimap();
                        String string = response.request().url().toString();
                        String string2 = response.protocol().toString();
                        String strHeader = response.header(com.huawei.openalliance.ad.ppskit.net.http.c.f17098h);
                        hVar.resumeWith(new HttpResponse(objByteStream, iCode, multimap, string, string2, OkHttp3Client.NETWORK_CLIENT_OKHTTP, (strHeader == null || (lO = xc.k.o(strHeader)) == null) ? -1L : lO.longValue()));
                    } catch (Exception e10) {
                        responseBodyBody.close();
                        iVar.resumeWith(new k.a(e10));
                    }
                }
            });
            Object objR = iVar.r();
            a aVar = a.f23978a;
            return objR == aVar ? aVar : objR;
        } catch (SocketTimeoutException unused) {
            throw new NetworkTimeoutException(MSG_CONNECTION_TIMEOUT, null, null, httpRequest.getBaseURL(), null, null, NETWORK_CLIENT_OKHTTP, 54, null);
        } catch (IOException unused2) {
            throw new UnityAdsNetworkException(MSG_CONNECTION_FAILED, null, null, httpRequest.getBaseURL(), null, null, NETWORK_CLIENT_OKHTTP, 54, null);
        }
    }

    @Override // com.unity3d.services.core.network.core.HttpClient
    public HttpResponse executeBlocking(HttpRequest httpRequest) {
        return (HttpResponse) f.c(this.dispatchers.getIo(), new C05401(httpRequest, null));
    }
}
