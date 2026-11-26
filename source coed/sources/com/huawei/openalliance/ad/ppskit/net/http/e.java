package com.huawei.openalliance.ad.ppskit.net.http;

import android.net.Uri;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final String f17126a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final String f17127b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final int f17128c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final List<String> f17129d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final List<String> f17130e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final String f17131f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final boolean f17132g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final String f17133h;

    public static class a {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private static final String f17134i = "HttpUrl.Builder";

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        String f17135a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f17136b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f17137c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final List<String> f17138d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        List<String> f17139e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        String f17140f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        boolean f17141g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        String f17142h;

        public a() {
            this.f17138d = new ArrayList();
            this.f17139e = new ArrayList();
            this.f17141g = false;
        }

        public a(e eVar) {
            ArrayList arrayList = new ArrayList();
            this.f17138d = arrayList;
            this.f17139e = new ArrayList();
            if (eVar == null) {
                return;
            }
            this.f17141g = eVar.f17132g;
            this.f17142h = eVar.f17133h;
            this.f17135a = eVar.f17126a;
            this.f17136b = eVar.f17127b;
            this.f17137c = eVar.f17128c;
            List<String> list = eVar.f17129d;
            if (list != null) {
                arrayList.addAll(list);
            }
            this.f17139e = eVar.f17130e;
        }

        public a(boolean z10) {
            this.f17138d = new ArrayList();
            this.f17139e = new ArrayList();
            this.f17141g = z10;
        }

        public a a(String str) {
            if (TextUtils.isEmpty(str)) {
                return this;
            }
            this.f17142h = str;
            Uri uri = Uri.parse(str);
            this.f17135a = uri.getScheme();
            this.f17136b = uri.getHost();
            this.f17137c = uri.getPort();
            List<String> pathSegments = uri.getPathSegments();
            if (pathSegments != null) {
                this.f17138d.addAll(pathSegments);
            }
            String encodedQuery = uri.getEncodedQuery();
            if (!TextUtils.isEmpty(encodedQuery)) {
                for (String str2 : encodedQuery.split("&")) {
                    this.f17139e.add(str2);
                }
            }
            this.f17140f = uri.getEncodedFragment();
            return this;
        }

        public a a(List<String> list) {
            if (list != null) {
                this.f17139e.addAll(list);
            }
            return this;
        }

        public e a() {
            return new e(this);
        }
    }

    public e(a aVar) {
        this.f17126a = aVar.f17135a;
        this.f17127b = aVar.f17136b;
        this.f17128c = aVar.f17137c;
        this.f17129d = aVar.f17138d;
        this.f17130e = aVar.f17139e;
        this.f17131f = aVar.f17140f;
        this.f17132g = aVar.f17141g;
        this.f17133h = aVar.f17142h;
    }

    public boolean a() {
        return this.f17132g;
    }

    public String b() {
        return this.f17133h;
    }

    public String c() {
        int size;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f17126a);
        sb2.append("://");
        sb2.append(this.f17127b);
        if (this.f17128c > 0) {
            sb2.append(':');
            sb2.append(this.f17128c);
        }
        sb2.append('/');
        List<String> list = this.f17129d;
        if (list != null) {
            int size2 = list.size();
            for (int i10 = 0; i10 < size2; i10++) {
                sb2.append(this.f17129d.get(i10));
                sb2.append('/');
            }
        }
        de.a(sb2, '/');
        List<String> list2 = this.f17130e;
        if (list2 != null && (size = list2.size()) > 0) {
            sb2.append('?');
            for (int i11 = 0; i11 < size; i11++) {
                sb2.append(this.f17130e.get(i11));
                sb2.append('&');
            }
            de.a(sb2, '&');
        }
        if (!TextUtils.isEmpty(this.f17131f)) {
            sb2.append('#');
            sb2.append(this.f17131f);
        }
        return sb2.toString();
    }

    public Uri d() {
        return Uri.parse(c());
    }
}
