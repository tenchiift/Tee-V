package com.huawei.openalliance.ad.ppskit;

import java.io.IOException;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.SocketAddress;
import java.net.URI;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class mt extends ProxySelector {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final List<Proxy> f16996a = Collections.singletonList(Proxy.NO_PROXY);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final ProxySelector f16997b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f16998c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f16999d;

    private mt(ProxySelector proxySelector, String str, int i10) {
        if (proxySelector == null || str == null) {
            throw null;
        }
        this.f16997b = proxySelector;
        this.f16998c = str;
        this.f16999d = i10;
    }

    public static void a(String str, int i10) {
        ProxySelector.setDefault(new mt(ProxySelector.getDefault(), str, i10));
    }

    @Override // java.net.ProxySelector
    public void connectFailed(URI uri, SocketAddress socketAddress, IOException iOException) {
        this.f16997b.connectFailed(uri, socketAddress, iOException);
    }

    @Override // java.net.ProxySelector
    public List<Proxy> select(URI uri) {
        return (this.f16998c.equals(uri.getHost()) && this.f16999d == uri.getPort()) ? f16996a : this.f16997b.select(uri);
    }
}
