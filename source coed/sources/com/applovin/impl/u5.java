package com.applovin.impl;

import android.net.Uri;
import android.text.TextUtils;
import com.unity3d.services.core.network.model.HttpRequest;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class u5 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final b f8709g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f8710h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f8711i;

    public class a extends o6 {
        public a(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar) {
            super(aVar, lVar);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, String str3) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to fetch app-ads.txt due to: " + str2 + ", and received error code: " + i10);
            }
            u5.this.f8709g.a(b0.b.APPADSTXT_NOT_FOUND, u5.this.f8711i);
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, String str2, int i10) {
            if (TextUtils.isEmpty(str2)) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "No app-ads.txt found");
                }
                u5.this.f8709g.a(b0.b.APPADSTXT_NOT_FOUND, u5.this.f8711i);
            } else {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.a(this.f7030b, "Found app-ads.txt");
                }
                u5.this.f8709g.a(str2, u5.this.f8711i);
            }
        }
    }

    public interface b {
        void a(b0.b bVar, String str);

        void a(String str, String str2);
    }

    public u5(com.applovin.impl.sdk.l lVar, String str, b bVar) {
        super("TaskFetchAppAdsContent", lVar);
        this.f8710h = str;
        this.f8709g = bVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        ArrayList arrayList = new ArrayList(Arrays.asList(Uri.parse(this.f8710h).getAuthority().split("\\.")));
        if (arrayList.size() > 0) {
            String str = (String) arrayList.get(0);
            if ("www".equals(str) || "m".equals(str)) {
                arrayList.remove(0);
            }
        }
        String strJoin = TextUtils.join(".", arrayList);
        Uri uriBuild = new Uri.Builder().scheme(HttpRequest.DEFAULT_SCHEME).authority(strJoin).appendPath("app-ads.txt").build();
        com.applovin.impl.sdk.network.a aVarA = com.applovin.impl.sdk.network.a.a(this.f7029a).c("GET").b(uriBuild.toString()).a(new Uri.Builder().scheme("http").authority(strJoin).appendPath("app-ads.txt").build().toString()).a((Object) "").a(false).a();
        this.f8711i = uriBuild.toString();
        if (com.applovin.impl.sdk.p.a()) {
            androidx.appcompat.app.q.f(new StringBuilder("Looking up app-ads.txt at "), this.f8711i, this.f7031c, this.f7030b);
        }
        this.f7029a.s0().a(new a(aVarA, this.f7029a));
    }
}
