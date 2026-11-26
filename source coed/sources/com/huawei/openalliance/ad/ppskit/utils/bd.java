package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;

/* JADX INFO: loaded from: classes3.dex */
public class bd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18385a = "ILandingJs";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ContentRecord f18386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f18387c;

    public bd(Context context, ContentRecord contentRecord) {
        lw.b(f18385a, "ILandingJs added");
        this.f18386b = contentRecord;
        this.f18387c = context;
    }

    private void a(String str, String str2, boolean z10) {
        lw.b(f18385a, "call event report from js");
        if (!a(this.f18386b)) {
            lw.c(f18385a, "has no permission to report event");
        } else if (TextUtils.isEmpty(str2)) {
            lw.c(f18385a, "additionalinfo is null");
        } else {
            th.a(this.f18387c, this.f18386b, str, str2, z10);
        }
    }

    private boolean a(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return false;
        }
        return "2".equals(contentRecord.aa()) || "1".equals(contentRecord.aa());
    }

    @JavascriptInterface
    public void eventReport(String str, String str2) {
        a(str, str2, false);
    }

    @JavascriptInterface
    public void eventReport(String str, String str2, boolean z10) {
        a(str, str2, z10);
    }
}
