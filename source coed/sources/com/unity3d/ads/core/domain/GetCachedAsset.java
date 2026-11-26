package com.unity3d.ads.core.domain;

import android.content.Context;
import android.net.Uri;
import android.webkit.WebResourceResponse;
import cc.k;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.ads.core.data.model.CacheResult;
import com.unity3d.ads.core.data.repository.CacheRepository;
import com.unity3d.ads.core.extensions.StringExtensionsKt;
import com.unity3d.services.UnityAdsConstants;
import dc.v;
import gc.g;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import xc.n;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class GetCachedAsset {
    private final CacheRepository cacheRepository;
    private final CacheWebViewAssets cacheWebViewAssets;
    private final Context context;

    public GetCachedAsset(CacheRepository cacheRepository, Context context, CacheWebViewAssets cacheWebViewAssets) {
        this.cacheRepository = cacheRepository;
        this.context = context;
        this.cacheWebViewAssets = cacheWebViewAssets;
    }

    private final WebResourceResponse getBundledAsset(Uri uri) {
        String strD0 = n.d0(String.valueOf(uri.getPath()), "/");
        try {
            return new WebResourceResponse(StringExtensionsKt.guessMimeType(strD0), null, this.context.getAssets().open(strD0));
        } catch (Exception unused) {
            return getNotFoundResponse();
        }
    }

    private final WebResourceResponse getCachedAsset(Uri uri) {
        Object aVar;
        CacheResult cacheResult = (CacheResult) f.c(g.f23466a, new GetCachedAsset$getCachedAsset$result$1(this, n.g0(uri.toString(), "/"), null));
        if (!(cacheResult instanceof CacheResult.Success)) {
            return getNotFoundResponse();
        }
        File file = ((CacheResult.Success) cacheResult).getCachedFile().getFile();
        if (file != null) {
            try {
                aVar = new FileInputStream(file);
            } catch (Throwable th2) {
                aVar = new k.a(th2);
            }
            if (aVar instanceof k.a) {
                aVar = null;
            }
            FileInputStream fileInputStream = (FileInputStream) aVar;
            if (fileInputStream != null) {
                return new WebResourceResponse(StringExtensionsKt.guessMimeType(file.getAbsolutePath()), null, fileInputStream);
            }
        }
        return null;
    }

    private final WebResourceResponse getNotFoundResponse() {
        return new WebResourceResponse("text/html", "utf-8", 404, "Not Found", v.f21756a, new ByteArrayInputStream(new byte[0]));
    }

    public static /* synthetic */ WebResourceResponse invoke$default(GetCachedAsset getCachedAsset, Uri uri, String str, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            str = "";
        }
        return getCachedAsset.invoke(uri, str);
    }

    private final WebResourceResponse tryGetWebViewAsset(Uri uri, String str) {
        Object aVar;
        String str2 = str + '/' + n.g0(n.i0(uri.toString(), aw.f3do), "/");
        File file = this.cacheWebViewAssets.getCached().get(str2);
        if (file != null) {
            try {
                aVar = new FileInputStream(file);
            } catch (Throwable th2) {
                aVar = new k.a(th2);
            }
            if (aVar instanceof k.a) {
                aVar = null;
            }
            FileInputStream fileInputStream = (FileInputStream) aVar;
            if (fileInputStream != null) {
                return new WebResourceResponse(StringExtensionsKt.guessMimeType(str2), null, fileInputStream);
            }
        }
        return null;
    }

    public final WebResourceResponse invoke(Uri uri, String str) {
        String host = uri.getHost();
        if (host != null) {
            int iHashCode = host.hashCode();
            if (iHashCode != -1921537799) {
                if (iHashCode == -1920242293 && host.equals(UnityAdsConstants.DefaultUrls.AD_CACHE_DOMAIN)) {
                    return getCachedAsset(uri);
                }
            } else if (host.equals(UnityAdsConstants.DefaultUrls.AD_ASSET_DOMAIN)) {
                return getBundledAsset(uri);
            }
        }
        return tryGetWebViewAsset(uri, str);
    }
}
