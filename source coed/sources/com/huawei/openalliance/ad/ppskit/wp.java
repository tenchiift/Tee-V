package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;

/* JADX INFO: loaded from: classes3.dex */
public class wp implements uu.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20108a = "appsFlyer";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20109b = "af_engagement_type";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20110c = "click_to_store";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20111d = "click_to_download";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private EventRecord f20112e;

    public wp(EventRecord eventRecord) {
        this.f20112e = eventRecord;
    }

    private boolean b(String str) {
        return "app".equals(str) || "harmonyApp".equals(str) || "download".equals(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.uu.a
    public String a(String str) {
        EventRecord eventRecord;
        if (TextUtils.isEmpty(str) || (eventRecord = this.f20112e) == null) {
            lw.a(f20108a, "invalid para");
            return str;
        }
        if (!"click".equals(eventRecord.i())) {
            lw.a(f20108a, "event type not match %s", this.f20112e.i());
            return str;
        }
        String strB = this.f20112e.b();
        if (!b(strB)) {
            lw.a(f20108a, "click destination not match app or harmonyApp or download, is %s", strB);
            return str;
        }
        if (str.indexOf(f20109b) == -1) {
            lw.a(f20108a, "af key not exist");
            return str;
        }
        if (str.indexOf(f20110c) != -1) {
            return str.replace(f20110c, f20111d);
        }
        lw.a(f20108a, "af value replacement not exist");
        return str;
    }
}
