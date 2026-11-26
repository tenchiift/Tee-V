package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.webkit.JavascriptInterface;
import com.huawei.openalliance.ad.ppskit.constant.dw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;

/* JADX INFO: loaded from: classes3.dex */
public class bg {
    public bg(Context context, ContentRecord contentRecord, AppDownloadButton appDownloadButton, PPSWebView pPSWebView) {
        this(context, contentRecord, appDownloadButton, pPSWebView, null);
    }

    public bg(Context context, ContentRecord contentRecord, AppDownloadButton appDownloadButton, PPSWebView pPSWebView, dw dwVar) {
    }

    public void a(int i10) {
    }

    public void a(boolean z10) {
    }

    public boolean a() {
        return false;
    }

    public int b() {
        return -1;
    }

    @JavascriptInterface
    public void download() {
    }

    @JavascriptInterface
    public void download(String str) {
    }

    @JavascriptInterface
    public void download(String str, int i10) {
    }

    @JavascriptInterface
    public boolean isPreload() {
        return false;
    }

    @JavascriptInterface
    public void openApp() {
    }

    @JavascriptInterface
    public void pause() {
    }

    @JavascriptInterface
    public int privacyStyle() {
        return -1;
    }

    @JavascriptInterface
    public String queryDownloadStatus() {
        return "";
    }

    @JavascriptInterface
    public String queryInteractionCfg() {
        return null;
    }
}
