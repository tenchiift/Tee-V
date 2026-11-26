package com.applovin.shadow.okhttp3.internal.http;

import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class HttpMethod {
    public static final HttpMethod INSTANCE = new HttpMethod();

    private HttpMethod() {
    }

    public static final boolean permitsRequestBody(String str) {
        return (l.a(str, "GET") || l.a(str, "HEAD")) ? false : true;
    }

    public static final boolean requiresRequestBody(String str) {
        return l.a(str, "POST") || l.a(str, "PUT") || l.a(str, "PATCH") || l.a(str, "PROPPATCH") || l.a(str, "REPORT");
    }

    public final boolean invalidatesCache(String str) {
        return l.a(str, "POST") || l.a(str, "PATCH") || l.a(str, "PUT") || l.a(str, "DELETE") || l.a(str, "MOVE");
    }

    public final boolean redirectsToGet(String str) {
        return !l.a(str, "PROPFIND");
    }

    public final boolean redirectsWithBody(String str) {
        return l.a(str, "PROPFIND");
    }
}
