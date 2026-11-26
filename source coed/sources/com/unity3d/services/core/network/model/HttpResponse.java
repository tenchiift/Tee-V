package com.unity3d.services.core.network.model;

import a0.a;
import dc.v;
import java.util.List;
import java.util.Map;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class HttpResponse {
    private final Object body;
    private final String client;
    private final long contentSize;
    private final Map<String, List<String>> headers;
    private final String protocol;
    private final int statusCode;
    private final String urlString;

    public HttpResponse(Object obj) {
        this(obj, 0, null, null, null, null, 0L, 126, null);
    }

    public HttpResponse(Object obj, int i10) {
        this(obj, i10, null, null, null, null, 0L, 124, null);
    }

    public HttpResponse(Object obj, int i10, Map<String, ? extends List<String>> map) {
        this(obj, i10, map, null, null, null, 0L, 120, null);
    }

    public HttpResponse(Object obj, int i10, Map<String, ? extends List<String>> map, String str) {
        this(obj, i10, map, str, null, null, 0L, 112, null);
    }

    public HttpResponse(Object obj, int i10, Map<String, ? extends List<String>> map, String str, String str2) {
        this(obj, i10, map, str, str2, null, 0L, 96, null);
    }

    public HttpResponse(Object obj, int i10, Map<String, ? extends List<String>> map, String str, String str2, String str3) {
        this(obj, i10, map, str, str2, str3, 0L, 64, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public HttpResponse(Object obj, int i10, Map<String, ? extends List<String>> map, String str, String str2, String str3, long j) {
        this.body = obj;
        this.statusCode = i10;
        this.headers = map;
        this.urlString = str;
        this.protocol = str2;
        this.client = str3;
        this.contentSize = j;
    }

    public /* synthetic */ HttpResponse(Object obj, int i10, Map map, String str, String str2, String str3, long j, int i11, g gVar) {
        this(obj, (i11 & 2) != 0 ? 200 : i10, (i11 & 4) != 0 ? v.f21756a : map, (i11 & 8) != 0 ? "" : str, (i11 & 16) == 0 ? str2 : "", (i11 & 32) != 0 ? "unknown" : str3, (i11 & 64) != 0 ? -1L : j);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ HttpResponse copy$default(HttpResponse httpResponse, Object obj, int i10, Map map, String str, String str2, String str3, long j, int i11, Object obj2) {
        if ((i11 & 1) != 0) {
            obj = httpResponse.body;
        }
        if ((i11 & 2) != 0) {
            i10 = httpResponse.statusCode;
        }
        if ((i11 & 4) != 0) {
            map = httpResponse.headers;
        }
        if ((i11 & 8) != 0) {
            str = httpResponse.urlString;
        }
        if ((i11 & 16) != 0) {
            str2 = httpResponse.protocol;
        }
        if ((i11 & 32) != 0) {
            str3 = httpResponse.client;
        }
        if ((i11 & 64) != 0) {
            j = httpResponse.contentSize;
        }
        long j10 = j;
        String str4 = str2;
        String str5 = str3;
        return httpResponse.copy(obj, i10, map, str, str4, str5, j10);
    }

    public final Object component1() {
        return this.body;
    }

    public final int component2() {
        return this.statusCode;
    }

    public final Map<String, List<String>> component3() {
        return this.headers;
    }

    public final String component4() {
        return this.urlString;
    }

    public final String component5() {
        return this.protocol;
    }

    public final String component6() {
        return this.client;
    }

    public final long component7() {
        return this.contentSize;
    }

    public final HttpResponse copy(Object obj, int i10, Map<String, ? extends List<String>> map, String str, String str2, String str3, long j) {
        return new HttpResponse(obj, i10, map, str, str2, str3, j);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof HttpResponse)) {
            return false;
        }
        HttpResponse httpResponse = (HttpResponse) obj;
        return l.a(this.body, httpResponse.body) && this.statusCode == httpResponse.statusCode && l.a(this.headers, httpResponse.headers) && l.a(this.urlString, httpResponse.urlString) && l.a(this.protocol, httpResponse.protocol) && l.a(this.client, httpResponse.client) && this.contentSize == httpResponse.contentSize;
    }

    public final Object getBody() {
        return this.body;
    }

    public final String getClient() {
        return this.client;
    }

    public final long getContentSize() {
        return this.contentSize;
    }

    public final Map<String, List<String>> getHeaders() {
        return this.headers;
    }

    public final String getProtocol() {
        return this.protocol;
    }

    public final int getStatusCode() {
        return this.statusCode;
    }

    public final String getUrlString() {
        return this.urlString;
    }

    public int hashCode() {
        int iA = a.a(a.a(a.a((this.headers.hashCode() + (((this.body.hashCode() * 31) + this.statusCode) * 31)) * 31, 31, this.urlString), 31, this.protocol), 31, this.client);
        long j = this.contentSize;
        return iA + ((int) (j ^ (j >>> 32)));
    }

    public String toString() {
        return "HttpResponse(body=" + this.body + ", statusCode=" + this.statusCode + ", headers=" + this.headers + ", urlString=" + this.urlString + ", protocol=" + this.protocol + ", client=" + this.client + ", contentSize=" + this.contentSize + ')';
    }
}
