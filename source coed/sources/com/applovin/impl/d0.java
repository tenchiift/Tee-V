package com.applovin.impl;

import android.net.Uri;
import android.text.TextUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public class d0 extends c0 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f6399f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.ad.b f6400g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final List f6401h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final d f6402i;
    private StringBuffer j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final Object f6403k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final ExecutorService f6404l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final String f6405m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private List f6406n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private List f6407o;

    public class a implements e0.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f6408a;

        public a(String str) {
            this.f6408a = str;
        }

        @Override // com.applovin.impl.e0.a
        public void a(Uri uri) {
            if (uri != null) {
                if (((Boolean) d0.this.f6320a.a(z4.U0)).booleanValue()) {
                    synchronized (d0.this.f6403k) {
                        StringUtils.replaceAll(d0.this.j, this.f6408a, uri.toString());
                    }
                } else {
                    StringUtils.replaceAll(d0.this.j, this.f6408a, uri.toString());
                }
                d0.this.f6400g.a(uri.toString(), this.f6408a);
                return;
            }
            com.applovin.impl.sdk.p pVar = d0.this.f6322c;
            if (com.applovin.impl.sdk.p.a()) {
                d0 d0Var = d0.this;
                androidx.appcompat.app.q.f(new StringBuilder("Failed to cache JavaScript resource "), this.f6408a, d0Var.f6322c, d0Var.f6321b);
            }
            if (d0.this.f6402i != null) {
                d0.this.f6402i.a(d0.this.f6399f, true);
            }
        }
    }

    public class b implements e0.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f6410a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f6411b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f6412c;

        public b(String str, String str2, String str3) {
            this.f6410a = str;
            this.f6411b = str2;
            this.f6412c = str3;
        }

        @Override // com.applovin.impl.e0.a
        public void a(Uri uri) {
            if (uri != null) {
                if (((Boolean) d0.this.f6320a.a(z4.U0)).booleanValue()) {
                    synchronized (d0.this.f6403k) {
                        StringUtils.replaceAll(d0.this.j, this.f6410a, uri.toString());
                    }
                } else {
                    StringUtils.replaceAll(d0.this.j, this.f6410a, uri.toString());
                }
                d0.this.f6400g.a(uri.toString(), this.f6410a);
                return;
            }
            if (!d0.this.f6400g.S().contains(this.f6411b + this.f6412c) || d0.this.f6402i == null) {
                return;
            }
            d0.this.f6402i.a(d0.this.f6399f, true);
        }
    }

    public class c implements e0.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f6414a;

        public c(String str) {
            this.f6414a = str;
        }

        @Override // com.applovin.impl.e0.a
        public void a(Uri uri) {
            if (uri == null) {
                if (d0.this.f6402i != null) {
                    d0.this.f6402i.a(d0.this.f6399f, true);
                }
            } else {
                if (((Boolean) d0.this.f6320a.a(z4.U0)).booleanValue()) {
                    synchronized (d0.this.f6403k) {
                        StringUtils.replaceAll(d0.this.j, this.f6414a, uri.toString());
                    }
                } else {
                    StringUtils.replaceAll(d0.this.j, this.f6414a, uri.toString());
                }
                d0.this.f6400g.a(uri.toString(), this.f6414a);
            }
        }
    }

    public interface d {
        void a(String str, boolean z10);
    }

    public d0(String str, com.applovin.impl.sdk.ad.b bVar, List list, ExecutorService executorService, String str2, com.applovin.impl.sdk.l lVar, d dVar) {
        super("AsyncTaskCacheHTMLResources", lVar);
        this.f6399f = str;
        this.f6400g = bVar;
        this.f6401h = list;
        this.f6404l = executorService;
        this.f6405m = str2;
        this.f6402i = dVar;
        this.j = new StringBuffer(str);
        this.f6403k = new Object();
    }

    private void a(String str) {
        d dVar;
        if (this.f6324e.get() || (dVar = this.f6402i) == null) {
            return;
        }
        dVar.a(str, false);
    }

    private void a(List list) {
        ArrayList arrayList = new ArrayList(list.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(this.f6404l.submit((e0) it.next()));
        }
        this.f6407o = arrayList;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            try {
                ((Future) obj).get();
            } catch (Throwable unused) {
            }
        }
    }

    private HashSet d() {
        HashSet hashSet = new HashSet();
        List listJ = this.f6400g.J();
        Collection collectionG = g();
        for (String str : this.f6401h) {
            int iIndexOf = 0;
            int i10 = 0;
            while (iIndexOf < this.f6399f.length()) {
                if (this.f6324e.get()) {
                    return null;
                }
                iIndexOf = this.f6399f.indexOf(str, i10);
                if (iIndexOf == -1) {
                    break;
                }
                int length = this.f6399f.length();
                int i11 = iIndexOf;
                while (!collectionG.contains(Character.valueOf(this.f6399f.charAt(i11))) && i11 < length) {
                    i11++;
                }
                if (i11 <= iIndexOf || i11 == length) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6322c.b(this.f6321b, "Unable to cache resource; ad HTML is invalid.");
                    }
                    return null;
                }
                String strSubstring = this.f6399f.substring(str.length() + iIndexOf, i11);
                String strD = a9.a.d(str, strSubstring);
                if (StringUtils.isValidString(strSubstring) && !listJ.contains(strD)) {
                    hashSet.add(new e0(strD, this.f6400g, Arrays.asList(str), true, this.f6405m, this.f6320a, new b(strD, str, strSubstring)));
                } else if (com.applovin.impl.sdk.p.a()) {
                    a0.g.g("Skip caching of optional or non-resource ", strSubstring, this.f6322c, this.f6321b);
                }
                i10 = i11;
            }
        }
        return hashSet;
    }

    private HashSet e() {
        List list;
        HashSet hashSet = new HashSet();
        List listS = this.f6400g.S();
        List listJ = this.f6400g.J();
        ArrayList arrayList = new ArrayList();
        Collection collectionG = g();
        for (String str : this.f6401h) {
            int iIndexOf = 0;
            int i10 = 0;
            while (iIndexOf < this.f6399f.length()) {
                if (this.f6324e.get()) {
                    return null;
                }
                iIndexOf = this.f6399f.indexOf(str, i10);
                if (iIndexOf == -1) {
                    break;
                }
                int length = this.f6399f.length();
                int i11 = iIndexOf;
                while (!collectionG.contains(Character.valueOf(this.f6399f.charAt(i11))) && i11 < length) {
                    i11++;
                }
                if (i11 <= iIndexOf || i11 == length) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6322c.b(this.f6321b, "Unable to cache resource; ad HTML is invalid.");
                    }
                    return null;
                }
                String strSubstring = this.f6399f.substring(str.length() + iIndexOf, i11);
                String strD = a9.a.d(str, strSubstring);
                if (!StringUtils.isValidString(strSubstring) || listJ.contains(strD)) {
                    list = listS;
                    if (com.applovin.impl.sdk.p.a()) {
                        a0.g.g("Skip caching of optional or non-resource ", strSubstring, this.f6322c, this.f6321b);
                    }
                } else if (listS.contains(strD)) {
                    list = listS;
                    hashSet.add(new e0(strD, this.f6400g, Arrays.asList(str), true, this.f6405m, this.f6320a, new c(strD)));
                } else {
                    list = listS;
                    if (com.applovin.impl.sdk.p.a()) {
                        a0.g.g("Skip caching of uncategorized resource: ", strSubstring, this.f6322c, this.f6321b);
                    }
                    arrayList.add(strD);
                }
                i10 = i11;
                listS = list;
            }
        }
        this.f6400g.a(arrayList);
        return hashSet;
    }

    private HashSet f() {
        HashSet hashSet = new HashSet();
        for (String str : StringUtils.getRegexMatches(StringUtils.match(this.f6399f, (String) this.f6320a.a(z4.f9097m5)), 1)) {
            if (this.f6324e.get()) {
                return null;
            }
            if (StringUtils.isValidString(str)) {
                hashSet.add(new e0(str, this.f6400g, Collections.EMPTY_LIST, false, this.f6405m, this.f6320a, new a(str)));
            } else if (com.applovin.impl.sdk.p.a()) {
                a0.g.g("Skip caching of non-resource ", str, this.f6322c, this.f6321b);
            }
        }
        return hashSet;
    }

    private Collection g() {
        HashSet hashSet = new HashSet();
        for (char c10 : ((String) this.f6320a.a(z4.E0)).toCharArray()) {
            hashSet.add(Character.valueOf(c10));
        }
        hashSet.add('\"');
        return hashSet;
    }

    @Override // java.util.concurrent.Callable
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Boolean call() throws InterruptedException {
        HashSet hashSetF;
        if (this.f6324e.get()) {
            return Boolean.FALSE;
        }
        if (TextUtils.isEmpty(this.f6399f)) {
            a(this.f6399f);
            return Boolean.FALSE;
        }
        if (!((Boolean) this.f6320a.a(z4.F0)).booleanValue()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6322c.a(this.f6321b, "Resource caching is disabled, skipping cache...");
            }
            a(this.f6399f);
            return Boolean.FALSE;
        }
        HashSet hashSet = new HashSet();
        HashSet hashSetE = ((Boolean) this.f6320a.a(z4.Z0)).booleanValue() ? e() : d();
        if (hashSetE != null) {
            hashSet.addAll(hashSetE);
        }
        if (((Boolean) this.f6320a.a(z4.f9088l5)).booleanValue() && (hashSetF = f()) != null) {
            hashSet.addAll(hashSetF);
        }
        this.f6406n = new ArrayList(hashSet);
        if (this.f6324e.get()) {
            return Boolean.FALSE;
        }
        List list = this.f6406n;
        if (list == null || list.isEmpty()) {
            a(this.f6399f);
            return Boolean.FALSE;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6322c.a(this.f6321b, "Executing " + this.f6406n.size() + " caching operations...");
        }
        if (this.f6320a.s0().e()) {
            a(this.f6406n);
        } else {
            this.f6404l.invokeAll(this.f6406n);
        }
        if (((Boolean) this.f6320a.a(z4.U0)).booleanValue()) {
            synchronized (this.f6403k) {
                a(this.j.toString());
            }
        } else {
            a(this.j.toString());
        }
        return Boolean.TRUE;
    }

    public void c() {
        List list = this.f6406n;
        if (list != null) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ((e0) it.next()).a(true);
            }
        }
        List<Future> list2 = this.f6407o;
        if (list2 != null) {
            for (Future future : list2) {
                if (!future.isDone()) {
                    future.cancel(true);
                }
            }
        }
    }
}
