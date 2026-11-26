package com.applovin.impl;

import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinErrorCodes;
import com.applovin.sdk.AppLovinSdkUtils;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public abstract class n5 extends k5 implements x3.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected final com.applovin.impl.sdk.ad.b f7666g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private AppLovinAdLoadListener f7667h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected final String f7668i;
    private final com.applovin.impl.sdk.n j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final Collection f7669k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f7670l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final Object f7671m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected ExecutorService f7672n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected ExecutorService f7673o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected List f7674p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private d0 f7675q;

    public class a implements e0.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ e0.a f7676a;

        public a(e0.a aVar) {
            this.f7676a = aVar;
        }

        @Override // com.applovin.impl.e0.a
        public void a(Uri uri) {
            if (uri == null) {
                com.applovin.impl.sdk.p pVar = n5.this.f7031c;
                if (com.applovin.impl.sdk.p.a()) {
                    n5 n5Var = n5.this;
                    n5Var.f7031c.b(n5Var.f7030b, "Failed to cache video");
                }
                n5.this.a(AppLovinErrorCodes.UNABLE_TO_PRECACHE_VIDEO_RESOURCES);
                Bundle bundle = new Bundle();
                bundle.putLong("ad_id", n5.this.f7666g.getAdIdNumber());
                n5.this.f7029a.u().a(bundle, "video_caching_failed");
                return;
            }
            com.applovin.impl.sdk.p pVar2 = n5.this.f7031c;
            if (com.applovin.impl.sdk.p.a()) {
                n5 n5Var2 = n5.this;
                n5Var2.f7031c.a(n5Var2.f7030b, "Finish caching video for ad #" + n5.this.f7666g.getAdIdNumber() + ". Updating ad with cachedVideoURL = " + uri);
            }
            this.f7676a.a(uri);
        }
    }

    public class b implements d0.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ c f7678a;

        public b(c cVar) {
            this.f7678a = cVar;
        }

        @Override // com.applovin.impl.d0.d
        public void a(String str, boolean z10) {
            if (z10) {
                n5.this.a(AppLovinErrorCodes.UNABLE_TO_PRECACHE_HTML_RESOURCES);
                return;
            }
            c cVar = this.f7678a;
            if (cVar != null) {
                cVar.a(str);
            }
        }
    }

    public interface c {
        void a(String str);
    }

    public n5(String str, com.applovin.impl.sdk.ad.b bVar, com.applovin.impl.sdk.l lVar, AppLovinAdLoadListener appLovinAdLoadListener) {
        super(str, lVar);
        this.f7668i = UUID.randomUUID().toString();
        this.f7671m = new Object();
        if (bVar == null) {
            throw new IllegalArgumentException("No ad specified.");
        }
        this.f7666g = bVar;
        this.f7667h = appLovinAdLoadListener;
        this.j = lVar.I();
        this.f7669k = g();
        if (((Boolean) lVar.a(z4.J0)).booleanValue()) {
            if (lVar.s0().e()) {
                this.f7672n = lVar.s0().a();
                this.f7673o = lVar.s0().d();
            } else {
                String mediationServeId = StringUtils.isValidString(bVar.getMediationServeId()) ? bVar.getMediationServeId() : UUID.randomUUID().toString();
                this.f7672n = lVar.s0().a(androidx.appcompat.widget.y.e("com.applovin.sdk.caching.", mediationServeId), ((Integer) lVar.a(z4.L0)).intValue());
                this.f7673o = lVar.s0().a(androidx.appcompat.widget.y.e("com.applovin.sdk.caching.html.", mediationServeId), ((Integer) lVar.a(z4.M0)).intValue());
            }
        }
    }

    private Uri a(String str, String str2) {
        File fileA = this.j.a(q7.a(Uri.parse(str2), this.f7666g.getCachePrefix(), this.f7029a), com.applovin.impl.sdk.l.p());
        if (fileA == null) {
            return null;
        }
        String strD = a9.a.d(str, str2);
        if (!this.j.a(fileA, strD, Arrays.asList(str), this.f7029a.I().a(strD, this.f7666g), this.f7668i, h2.a((AppLovinAdImpl) this.f7666g))) {
            return null;
        }
        return Uri.parse(et.f14873c + fileA.getAbsolutePath());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(AppLovinAdLoadListener appLovinAdLoadListener) {
        appLovinAdLoadListener.adReceived(this.f7666g);
    }

    private String b(String str, List list, com.applovin.impl.sdk.ad.b bVar) {
        if (!TextUtils.isEmpty(str)) {
            if (((Boolean) this.f7029a.a(z4.F0)).booleanValue()) {
                StringBuilder sb2 = new StringBuilder(str);
                List listS = bVar.S();
                List listJ = bVar.J();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    String str2 = (String) it.next();
                    int iIndexOf = 0;
                    int i10 = 0;
                    while (iIndexOf < sb2.length()) {
                        if (!i()) {
                            iIndexOf = sb2.indexOf(str2, i10);
                            if (iIndexOf == -1) {
                                break;
                            }
                            int length = sb2.length();
                            int i11 = iIndexOf;
                            while (!this.f7669k.contains(Character.valueOf(sb2.charAt(i11))) && i11 < length) {
                                i11++;
                            }
                            if (i11 > iIndexOf && i11 != length) {
                                String strSubstring = sb2.substring(str2.length() + iIndexOf, i11);
                                String strD = a9.a.d(str2, strSubstring);
                                if (StringUtils.isValidString(strSubstring) && !listJ.contains(strD)) {
                                    Uri uriA = a(str2, strSubstring);
                                    if (uriA != null) {
                                        sb2.replace(iIndexOf, i11, uriA.toString());
                                        bVar.a(uriA.toString(), strD);
                                    } else {
                                        if (listS.contains(strD)) {
                                            a(AppLovinErrorCodes.UNABLE_TO_PRECACHE_HTML_RESOURCES);
                                            this.f7670l = true;
                                        }
                                        if (com.applovin.impl.sdk.p.a()) {
                                            this.f7031c.b(this.f7030b, "Failed to cache HTML Resource: " + strD);
                                        }
                                        a(strD, "cacheHtmlResource", h2.a((AppLovinAdImpl) bVar));
                                    }
                                } else if (com.applovin.impl.sdk.p.a()) {
                                    a0.g.g("Skip caching of optional or non-resource: ", strSubstring, this.f7031c, this.f7030b);
                                }
                                i10 = i11;
                            } else if (com.applovin.impl.sdk.p.a()) {
                                this.f7031c.b(this.f7030b, "Unable to cache resource; ad HTML is invalid.");
                            }
                        }
                    }
                }
                return sb2.toString();
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Resource caching is disabled, skipping cache...");
                return str;
            }
        }
        return str;
    }

    private String c(String str, List list, com.applovin.impl.sdk.ad.b bVar) {
        if (!TextUtils.isEmpty(str)) {
            if (((Boolean) this.f7029a.a(z4.F0)).booleanValue()) {
                StringBuilder sb2 = new StringBuilder(str);
                List listS = bVar.S();
                List listJ = bVar.J();
                ArrayList arrayList = new ArrayList();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    String str2 = (String) it.next();
                    int iIndexOf = 0;
                    int i10 = 0;
                    while (iIndexOf < sb2.length()) {
                        if (!i()) {
                            iIndexOf = sb2.indexOf(str2, i10);
                            if (iIndexOf == -1) {
                                break;
                            }
                            int length = sb2.length();
                            int i11 = iIndexOf;
                            while (!this.f7669k.contains(Character.valueOf(sb2.charAt(i11))) && i11 < length) {
                                i11++;
                            }
                            if (i11 > iIndexOf && i11 != length) {
                                String strSubstring = sb2.substring(str2.length() + iIndexOf, i11);
                                String strD = a9.a.d(str2, strSubstring);
                                if (!StringUtils.isValidString(strSubstring) || listJ.contains(strD)) {
                                    if (com.applovin.impl.sdk.p.a()) {
                                        a0.g.g("Skip caching of optional or non-resource: ", strSubstring, this.f7031c, this.f7030b);
                                    }
                                } else if (listS.contains(strD)) {
                                    Uri uriA = a(str2, strSubstring);
                                    if (uriA != null) {
                                        sb2.replace(iIndexOf, i11, uriA.toString());
                                        bVar.a(uriA.toString(), strD);
                                    } else {
                                        a(AppLovinErrorCodes.UNABLE_TO_PRECACHE_HTML_RESOURCES);
                                        this.f7670l = true;
                                        if (com.applovin.impl.sdk.p.a()) {
                                            this.f7031c.b(this.f7030b, "Failed to cache HTML Resource: " + strD);
                                        }
                                        a(strD, "cacheHtmlResource", h2.a((AppLovinAdImpl) bVar));
                                    }
                                } else {
                                    if (com.applovin.impl.sdk.p.a()) {
                                        a0.g.g("Skip caching of uncategorized resource: ", strSubstring, this.f7031c, this.f7030b);
                                    }
                                    arrayList.add(strD);
                                }
                                i10 = i11;
                            } else if (com.applovin.impl.sdk.p.a()) {
                                this.f7031c.b(this.f7030b, "Unable to cache resource; ad HTML is invalid.");
                            }
                        }
                    }
                }
                bVar.a(arrayList);
                return sb2.toString();
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Resource caching is disabled, skipping cache...");
                return str;
            }
        }
        return str;
    }

    private Collection g() {
        HashSet hashSet = new HashSet();
        for (char c10 : ((String) this.f7029a.a(z4.E0)).toCharArray()) {
            hashSet.add(Character.valueOf(c10));
        }
        hashSet.add('\"');
        return hashSet;
    }

    public Uri a(String str, List list, boolean z10) {
        try {
            int iA = this.f7029a.I().a(str, this.f7666g);
            Map mapA = h2.a((AppLovinAdImpl) this.f7666g);
            String strA = this.j.a(a(), str, this.f7666g.getCachePrefix(), list, z10, iA, this.f7668i, mapA);
            if (!StringUtils.isValidString(strA)) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "Failed to cache image: " + str);
                }
                a(str, "cacheImageResource", mapA);
                return null;
            }
            File fileA = this.j.a(strA, a());
            if (fileA != null) {
                Uri uriFromFile = Uri.fromFile(fileA);
                if (uriFromFile != null) {
                    return uriFromFile;
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "Unable to extract Uri from image file");
                }
                a(strA, "extractUriFromImageFile", mapA);
                return null;
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to retrieve File from cached image filename = " + strA);
            }
            a(strA, "retrieveImageFile", mapA);
            return null;
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Failed to cache image at url = " + str, th2);
            }
            Map mapA2 = h2.a((AppLovinAdImpl) this.f7666g);
            CollectionUtils.putStringIfValid("url", str, mapA2);
            this.f7029a.E().a(this.f7030b, "cacheImageResource", th2, mapA2);
            return null;
        }
    }

    public d0 a(String str, List list, c cVar) {
        d0 d0Var = new d0(str, this.f7666g, list, this.f7673o, this.f7668i, this.f7029a, new b(cVar));
        this.f7675q = d0Var;
        return d0Var;
    }

    public e0 a(String str, e0.a aVar) {
        return a(str, this.f7666g.V(), true, aVar);
    }

    public e0 a(String str, List list, boolean z10, e0.a aVar) {
        if (TextUtils.isEmpty(str)) {
            if (!com.applovin.impl.sdk.p.a()) {
                return null;
            }
            this.f7031c.a(this.f7030b, "No video to cache, skipping...");
            return null;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Caching video " + str + "...");
        }
        return new e0(str, this.f7666g, list, z10, this.f7668i, this.f7029a, new a(aVar));
    }

    public String a(String str, List list, com.applovin.impl.sdk.ad.b bVar) {
        return ((Boolean) this.f7029a.a(z4.Z0)).booleanValue() ? c(str, list, bVar) : b(str, list, bVar);
    }

    public List a(List list) {
        this.f7674p = list;
        return this.f7029a.s0().a(list, this.f7672n);
    }

    public void a(int i10) {
        synchronized (this.f7671m) {
            try {
                if (this.f7667h == null) {
                    return;
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.a(this.f7030b, "Calling back ad load failed with error code: " + i10);
                }
                AppLovinAdLoadListener appLovinAdLoadListener = this.f7667h;
                this.f7667h = null;
                appLovinAdLoadListener.failedToReceiveAd(i10);
                f();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.applovin.impl.x3.a
    public void a(a3 a3Var) {
        if (a3Var.T().equalsIgnoreCase(this.f7666g.getMediationServeId())) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Updating flag for timeout...");
            }
            f();
        }
        this.f7029a.b0().b(this);
    }

    public void a(String str, String str2, Map map) {
        HashMap map2 = new HashMap(map);
        CollectionUtils.putStringIfValid("url", str, map2);
        this.f7029a.E().a(f2.V0, str2, map2);
    }

    public Uri b(String str) {
        return b(str, this.f7666g.V(), true);
    }

    public Uri b(String str, List list, boolean z10) {
        if (!StringUtils.isValidString(str)) {
            return null;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Caching video " + str + "...");
        }
        int iA = this.f7029a.I().a(str, this.f7666g);
        Map mapA = h2.a((AppLovinAdImpl) this.f7666g);
        String strA = this.j.a(a(), str, this.f7666g.getCachePrefix(), list, z10, iA, this.f7668i, mapA);
        if (!StringUtils.isValidString(strA)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Failed to cache video: " + str);
            }
            a(str, "cacheVideo", mapA);
            a(AppLovinErrorCodes.UNABLE_TO_PRECACHE_VIDEO_RESOURCES);
            return null;
        }
        File fileA = this.j.a(strA, a());
        if (fileA == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to retrieve File from cached video filename = " + strA);
            }
            a(strA, "retrieveVideoFile", mapA);
            return null;
        }
        Uri uriFromFile = Uri.fromFile(fileA);
        if (uriFromFile == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to create URI from cached video file = " + fileA);
            }
            a(strA, "extractUriFromVideoFile", mapA);
            return null;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Finish caching video for ad #" + this.f7666g.getAdIdNumber() + ". Updating ad with cachedVideoFilename = " + strA);
        }
        return uriFromFile;
    }

    public String c(String str, List list, boolean z10) {
        try {
            InputStream inputStreamA = this.j.a(str, list, z10, h2.a((AppLovinAdImpl) this.f7666g));
            if (inputStreamA == null) {
                if (inputStreamA == null) {
                    return null;
                }
                inputStreamA.close();
                return null;
            }
            try {
                String strA = this.j.a(inputStreamA);
                inputStreamA.close();
                return strA;
            } catch (Throwable th2) {
                try {
                    inputStreamA.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (Throwable th4) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Unknown failure to read input stream.", th4);
            }
            this.f7031c.a(this.f7030b, th4);
            this.f7029a.E().a(this.f7030b, "readInputStreamAsString", th4);
            return null;
        }
    }

    public void e() {
        synchronized (this.f7671m) {
            try {
                if (this.f7667h == null) {
                    return;
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.a(this.f7030b, "Rendered new ad:" + this.f7666g);
                }
                AppLovinAdLoadListener appLovinAdLoadListener = this.f7667h;
                this.f7667h = null;
                AppLovinSdkUtils.runOnUiThread(new ka(0, this, appLovinAdLoadListener));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void f() {
        this.f7670l = true;
        List list = this.f7674p;
        if (list != null && !list.isEmpty()) {
            Iterator it = this.f7674p.iterator();
            while (it.hasNext()) {
                ((c0) it.next()).a(true);
            }
        }
        if (this.f7029a.s0().e()) {
            d0 d0Var = this.f7675q;
            if (d0Var != null) {
                d0Var.c();
                return;
            }
            return;
        }
        ExecutorService executorService = this.f7672n;
        if (executorService != null) {
            executorService.shutdown();
            this.f7672n = null;
        }
        ExecutorService executorService2 = this.f7673o;
        if (executorService2 != null) {
            executorService2.shutdown();
            this.f7673o = null;
        }
    }

    public void h() {
        this.f7029a.b0().b(this);
        if (!this.f7029a.s0().e()) {
            ExecutorService executorService = this.f7672n;
            if (executorService != null) {
                executorService.shutdown();
                this.f7672n = null;
            }
            ExecutorService executorService2 = this.f7673o;
            if (executorService2 != null) {
                executorService2.shutdown();
                this.f7673o = null;
            }
        }
        MaxAdFormat maxAdFormatD = this.f7666g.getAdZone().d();
        if (((Boolean) this.f7029a.a(z4.f8995b1)).booleanValue() && maxAdFormatD != null && maxAdFormatD.isFullscreenAd()) {
            this.f7029a.i().b(this.f7666g);
        }
        this.f7029a.f0().a(this.f7668i);
    }

    public boolean i() {
        return this.f7670l;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.f7666g.b1()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Subscribing to timeout events...");
            }
            this.f7029a.b0().a(this);
        }
    }
}
