package com.huawei.hms.ads.templatead;

import android.view.View;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface TemplateAd {
    void destroy();

    String getContentId();

    Map<String, String> getExt();

    View getTemplateAdView();

    String getUniqueId();

    boolean isExpire();

    void render();
}
