package com.unity3d.ads.core.domain;

import cc.r;
import com.unity3d.ads.core.data.model.WebViewConfiguration;
import gc.d;
import java.io.File;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface CacheWebViewAssets {
    Map<String, File> getCached();

    Object invoke(WebViewConfiguration webViewConfiguration, d<? super r> dVar);
}
