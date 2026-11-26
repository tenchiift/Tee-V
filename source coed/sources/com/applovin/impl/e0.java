package com.applovin.impl;

import android.net.Uri;
import android.text.TextUtils;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import java.io.File;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class e0 extends c0 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f6494f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.ad.b f6495g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final List f6496h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final boolean f6497i;
    private final String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6498k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final a f6499l;

    public interface a {
        void a(Uri uri);
    }

    public e0(String str, com.applovin.impl.sdk.ad.b bVar, List list, boolean z10, String str2, com.applovin.impl.sdk.l lVar, a aVar) {
        super("AsyncTaskCacheResource", lVar);
        this.f6494f = str;
        this.f6495g = bVar;
        this.f6496h = list;
        this.f6497i = z10;
        this.j = str2;
        this.f6498k = lVar;
        this.f6499l = aVar;
    }

    private void a(Uri uri) {
        a aVar;
        if (this.f6324e.get() || (aVar = this.f6499l) == null) {
            return;
        }
        aVar.a(uri);
    }

    @Override // java.util.concurrent.Callable
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Boolean call() {
        if (this.f6324e.get()) {
            return Boolean.FALSE;
        }
        String strA = this.f6498k.I().a(a(), this.f6494f, this.f6495g.getCachePrefix(), this.f6496h, this.f6497i, this.f6498k.I().a(this.f6494f, this.f6495g), this.j, h2.a((AppLovinAdImpl) this.f6495g));
        if (TextUtils.isEmpty(strA)) {
            a((Uri) null);
            return Boolean.FALSE;
        }
        if (this.f6324e.get()) {
            return Boolean.FALSE;
        }
        File fileA = this.f6498k.I().a(strA, a());
        if (fileA == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6322c.b(this.f6321b, "Unable to retrieve File for cached filename = " + strA);
            }
            a((Uri) null);
            return Boolean.FALSE;
        }
        if (this.f6324e.get()) {
            return Boolean.FALSE;
        }
        Uri uriFromFile = Uri.fromFile(fileA);
        if (uriFromFile == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6322c.b(this.f6321b, "Unable to extract Uri from file");
            }
            a((Uri) null);
            return Boolean.FALSE;
        }
        if (this.f6324e.get()) {
            return Boolean.FALSE;
        }
        a(uriFromFile);
        return Boolean.TRUE;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return this.f6494f.equals(((e0) obj).f6494f);
    }

    public int hashCode() {
        String str = this.f6494f;
        if (str != null) {
            return str.hashCode();
        }
        return 0;
    }
}
