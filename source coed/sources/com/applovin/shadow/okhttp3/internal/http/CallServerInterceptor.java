package com.applovin.shadow.okhttp3.internal.http;

import a1.h;
import com.applovin.shadow.okhttp3.Interceptor;
import com.applovin.shadow.okhttp3.Request;
import com.applovin.shadow.okhttp3.RequestBody;
import com.applovin.shadow.okhttp3.Response;
import com.applovin.shadow.okhttp3.ResponseBody;
import com.applovin.shadow.okhttp3.internal.Util;
import com.applovin.shadow.okhttp3.internal.connection.Exchange;
import com.applovin.shadow.okhttp3.internal.http2.ConnectionShutdownException;
import com.applovin.shadow.okio.BufferedSink;
import com.applovin.shadow.okio.Okio;
import java.io.IOException;
import java.net.ProtocolException;

/* JADX INFO: loaded from: classes.dex */
public final class CallServerInterceptor implements Interceptor {
    private final boolean forWebSocket;

    public CallServerInterceptor(boolean z10) {
        this.forWebSocket = z10;
    }

    private final boolean shouldIgnoreAndWaitForRealResponse(int i10) {
        if (i10 == 100) {
            return true;
        }
        return 102 <= i10 && i10 < 200;
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:46:0x00cf A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:54:0x0112 A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x013b A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:64:0x0146 A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x014c A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0151  */
    /* JADX WARN: Code duplicated, block: B:70:0x0159 A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:72:0x016e A[Catch: IOException -> 0x00a2, TryCatch #1 {IOException -> 0x00a2, blocks: (B:39:0x0099, B:44:0x00a5, B:46:0x00cf, B:48:0x00d6, B:49:0x00fa, B:53:0x0103, B:55:0x0122, B:57:0x0130, B:64:0x0146, B:66:0x014c, B:70:0x0159, B:72:0x016e, B:73:0x0176, B:74:0x0180, B:59:0x013b, B:54:0x0112), top: B:84:0x0099 }] */
    /* JADX WARN: Code duplicated, block: B:84:0x0099 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // com.applovin.shadow.okhttp3.Interceptor
    public Response intercept(Interceptor.Chain chain) throws IOException {
        Response.Builder responseHeaders;
        Response responseBuild;
        int iCode;
        Response responseBuild2;
        ResponseBody responseBodyBody;
        long jContentLength;
        boolean z10;
        RealInterceptorChain realInterceptorChain = (RealInterceptorChain) chain;
        Exchange exchange$okhttp = realInterceptorChain.getExchange$okhttp();
        Request request$okhttp = realInterceptorChain.getRequest$okhttp();
        RequestBody requestBodyBody = request$okhttp.body();
        long jCurrentTimeMillis = System.currentTimeMillis();
        boolean z11 = true;
        try {
            if (!HttpMethod.permitsRequestBody(request$okhttp.method()) || requestBodyBody == null) {
                exchange$okhttp.noRequestBody();
                responseHeaders = null;
            } else {
                if ("100-continue".equalsIgnoreCase(request$okhttp.header("Expect"))) {
                    responseHeaders = exchange$okhttp.readResponseHeaders(true);
                    z10 = false;
                } else {
                    responseHeaders = null;
                    z10 = true;
                }
                try {
                    if (responseHeaders != null) {
                        exchange$okhttp.noRequestBody();
                        if (!exchange$okhttp.getConnection$okhttp().isMultiplexed$okhttp()) {
                            exchange$okhttp.noNewExchangesOnConnection();
                        }
                    } else if (requestBodyBody.isDuplex()) {
                        requestBodyBody.writeTo(Okio.buffer(exchange$okhttp.createRequestBody(request$okhttp, true)));
                    } else {
                        BufferedSink bufferedSinkBuffer = Okio.buffer(exchange$okhttp.createRequestBody(request$okhttp, false));
                        requestBodyBody.writeTo(bufferedSinkBuffer);
                        bufferedSinkBuffer.close();
                    }
                    z11 = z10;
                } catch (IOException e10) {
                    e = e10;
                    z11 = z10;
                    if ((e instanceof ConnectionShutdownException) || !exchange$okhttp.getHasFailure$okhttp()) {
                        throw e;
                    }
                    if (responseHeaders == null) {
                        try {
                            responseHeaders = exchange$okhttp.readResponseHeaders(false);
                            if (z11) {
                                z11 = false;
                            }
                        } catch (IOException e11) {
                            if (e == null) {
                                throw e11;
                            }
                            h.b(e, e11);
                            throw e;
                        }
                    }
                    responseBuild = responseHeaders.request(request$okhttp).handshake(exchange$okhttp.getConnection$okhttp().handshake()).sentRequestAtMillis(jCurrentTimeMillis).receivedResponseAtMillis(System.currentTimeMillis()).build();
                    iCode = responseBuild.code();
                    if (shouldIgnoreAndWaitForRealResponse(iCode)) {
                        Response.Builder responseHeaders2 = exchange$okhttp.readResponseHeaders(false);
                        if (z11) {
                        }
                        responseBuild = responseHeaders2.request(request$okhttp).handshake(exchange$okhttp.getConnection$okhttp().handshake()).sentRequestAtMillis(jCurrentTimeMillis).receivedResponseAtMillis(System.currentTimeMillis()).build();
                        iCode = responseBuild.code();
                    }
                    if (this.forWebSocket) {
                        responseBuild2 = responseBuild.newBuilder().body(exchange$okhttp.openResponseBody(responseBuild)).build();
                    } else {
                        responseBuild2 = responseBuild.newBuilder().body(exchange$okhttp.openResponseBody(responseBuild)).build();
                    }
                    if ("close".equalsIgnoreCase(responseBuild2.request().header("Connection"))) {
                        exchange$okhttp.noNewExchangesOnConnection();
                    } else {
                        exchange$okhttp.noNewExchangesOnConnection();
                    }
                    if (iCode != 204) {
                        responseBodyBody = responseBuild2.body();
                        if (responseBodyBody != null) {
                            jContentLength = responseBodyBody.contentLength();
                        } else {
                            jContentLength = -1;
                        }
                        if (jContentLength > 0) {
                            StringBuilder sb2 = new StringBuilder("HTTP ");
                            sb2.append(iCode);
                            sb2.append(" had non-zero Content-Length: ");
                            ResponseBody responseBodyBody2 = responseBuild2.body();
                            sb2.append(responseBodyBody2 != null ? Long.valueOf(responseBodyBody2.contentLength()) : null);
                            throw new ProtocolException(sb2.toString());
                        }
                    } else {
                        responseBodyBody = responseBuild2.body();
                        if (responseBodyBody != null) {
                            jContentLength = responseBodyBody.contentLength();
                        } else {
                            jContentLength = -1;
                        }
                        if (jContentLength > 0) {
                            StringBuilder sb3 = new StringBuilder("HTTP ");
                            sb3.append(iCode);
                            sb3.append(" had non-zero Content-Length: ");
                            ResponseBody responseBodyBody3 = responseBuild2.body();
                            sb3.append(responseBodyBody3 != null ? Long.valueOf(responseBodyBody3.contentLength()) : null);
                            throw new ProtocolException(sb3.toString());
                        }
                    }
                    return responseBuild2;
                }
            }
            if (requestBodyBody != null) {
                try {
                    if (!requestBodyBody.isDuplex()) {
                    }
                } catch (IOException e12) {
                    e = e12;
                    if (e instanceof ConnectionShutdownException) {
                        throw e;
                    }
                    throw e;
                }
            }
            e = null;
        } catch (IOException e13) {
            e = e13;
            responseHeaders = null;
        }
        if (responseHeaders == null) {
            responseHeaders = exchange$okhttp.readResponseHeaders(false);
            if (z11) {
                z11 = false;
            }
        }
        responseBuild = responseHeaders.request(request$okhttp).handshake(exchange$okhttp.getConnection$okhttp().handshake()).sentRequestAtMillis(jCurrentTimeMillis).receivedResponseAtMillis(System.currentTimeMillis()).build();
        iCode = responseBuild.code();
        if (shouldIgnoreAndWaitForRealResponse(iCode)) {
            Response.Builder responseHeaders3 = exchange$okhttp.readResponseHeaders(false);
            if (z11) {
            }
            responseBuild = responseHeaders3.request(request$okhttp).handshake(exchange$okhttp.getConnection$okhttp().handshake()).sentRequestAtMillis(jCurrentTimeMillis).receivedResponseAtMillis(System.currentTimeMillis()).build();
            iCode = responseBuild.code();
        }
        if (this.forWebSocket || iCode != 101) {
            responseBuild2 = responseBuild.newBuilder().body(exchange$okhttp.openResponseBody(responseBuild)).build();
        } else {
            responseBuild2 = responseBuild.newBuilder().body(Util.EMPTY_RESPONSE).build();
        }
        if ("close".equalsIgnoreCase(responseBuild2.request().header("Connection")) || "close".equalsIgnoreCase(Response.header$default(responseBuild2, "Connection", null, 2, null))) {
            exchange$okhttp.noNewExchangesOnConnection();
        }
        if (iCode != 204 || iCode == 205) {
            responseBodyBody = responseBuild2.body();
            if (responseBodyBody != null) {
                jContentLength = responseBodyBody.contentLength();
            } else {
                jContentLength = -1;
            }
            if (jContentLength > 0) {
                StringBuilder sb4 = new StringBuilder("HTTP ");
                sb4.append(iCode);
                sb4.append(" had non-zero Content-Length: ");
                ResponseBody responseBodyBody4 = responseBuild2.body();
                sb4.append(responseBodyBody4 != null ? Long.valueOf(responseBodyBody4.contentLength()) : null);
                throw new ProtocolException(sb4.toString());
            }
        }
        return responseBuild2;
    }
}
