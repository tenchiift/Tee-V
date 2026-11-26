package com.unity3d.services.core.network.mapper;

import com.unity3d.ads.gatewayclient.CommonGatewayClient;
import com.unity3d.services.core.network.model.HttpRequest;
import dc.s;
import java.util.List;
import java.util.Map;
import okhttp3.Headers;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.RequestBody;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class HttpRequestToOkHttpRequestKt {
    private static final RequestBody generateOkHttpBody(Object obj) {
        if (obj instanceof byte[]) {
            return RequestBody.create(MediaType.parse("text/plain;charset=utf-8"), (byte[]) obj);
        }
        return obj instanceof String ? RequestBody.create(MediaType.parse("text/plain;charset=utf-8"), (String) obj) : RequestBody.create(MediaType.parse("text/plain;charset=utf-8"), "");
    }

    private static final Headers generateOkHttpHeaders(HttpRequest httpRequest) {
        Headers.Builder builder = new Headers.Builder();
        for (Map.Entry<String, List<String>> entry : httpRequest.getHeaders().entrySet()) {
            builder.add(entry.getKey(), s.h0(entry.getValue(), ",", null, null, null, 62));
        }
        return builder.build();
    }

    private static final RequestBody generateOkHttpProtobufBody(Object obj) {
        if (obj instanceof byte[]) {
            return RequestBody.create(MediaType.parse(CommonGatewayClient.HEADER_PROTOBUF), (byte[]) obj);
        }
        return obj instanceof String ? RequestBody.create(MediaType.parse(CommonGatewayClient.HEADER_PROTOBUF), (String) obj) : RequestBody.create(MediaType.parse(CommonGatewayClient.HEADER_PROTOBUF), "");
    }

    public static final Request toOkHttpProtoRequest(HttpRequest httpRequest) {
        Request.Builder builderUrl = new Request.Builder().url(n.S(n.m0(httpRequest.getBaseURL(), '/') + '/' + n.m0(httpRequest.getPath(), '/'), "/"));
        String string = httpRequest.getMethod().toString();
        Object body = httpRequest.getBody();
        return builderUrl.method(string, body != null ? generateOkHttpProtobufBody(body) : null).headers(generateOkHttpHeaders(httpRequest)).build();
    }

    public static final Request toOkHttpRequest(HttpRequest httpRequest) {
        Request.Builder builderUrl = new Request.Builder().url(n.S(n.m0(httpRequest.getBaseURL(), '/') + '/' + n.m0(httpRequest.getPath(), '/'), "/"));
        String string = httpRequest.getMethod().toString();
        Object body = httpRequest.getBody();
        return builderUrl.method(string, body != null ? generateOkHttpBody(body) : null).headers(generateOkHttpHeaders(httpRequest)).build();
    }
}
