package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lr;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.xe;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class j extends xe {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18102b = "InnerWebAction";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected lr f18103a;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f18104f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f18105g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f18106h;

    public j(Context context, ContentRecord contentRecord, boolean z10, String str, Map<String, String> map) {
        super(context, contentRecord);
        this.f18103a = new lr();
        this.f18106h = false;
        this.f18104f = str;
        this.f18105g = z10;
        a(map);
    }

    public void a(Map<String, String> map) {
        String str;
        String str2;
        String str3;
        String str4;
        Object orDefault;
        lw.a(f18102b, "buildLinkedAdConfig");
        if (map == null || map.isEmpty()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 24) {
            str = (String) j$.util.Map.EL.getOrDefault(map, "linked_custom_linked_video_mode", String.valueOf(0));
            str2 = (String) j$.util.Map.EL.getOrDefault(map, "linked_custom_show_id", String.valueOf(0));
            str3 = (String) j$.util.Map.EL.getOrDefault(map, "linked_custom_return_ad_direct", "false");
            str4 = (String) j$.util.Map.EL.getOrDefault(map, "linked_custom_video_progress", null);
            orDefault = j$.util.Map.EL.getOrDefault(map, "linked_custom_mute_state", "n");
        } else {
            str = map.get("linked_custom_linked_video_mode");
            str2 = map.get("linked_custom_show_id");
            str3 = map.get("linked_custom_return_ad_direct");
            str4 = map.get("linked_custom_video_progress");
            orDefault = map.get("linked_custom_mute_state");
        }
        String str5 = (String) orDefault;
        Integer numF = de.f(str);
        if (numF != null) {
            this.f18103a.b(numF.intValue());
        } else {
            this.f18103a.b(0);
        }
        this.f18103a.b(str2);
        Integer numF2 = de.f(str4);
        if (numF2 != null) {
            this.f18103a.a(numF2.intValue());
            lw.b(f18102b, "set progress from native view " + numF2);
        } else {
            this.f18103a.a(0);
        }
        this.f18103a.a(str5);
        this.f18103a.a("true".equals(str3));
    }

    public void a(boolean z10) {
        this.f18106h = z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        if (this.f20141d == null) {
            return c();
        }
        lw.b(f18102b, "handle inner web action");
        if (!TextUtils.isEmpty(this.f20141d.w())) {
            return a(this.f20141d, this.f18104f);
        }
        lw.b(f18102b, "detail url is null");
        return c();
    }

    public boolean a(ContentRecord contentRecord, String str) {
        if (!tf.f(contentRecord.T()) && !cf.e(this.f20140c)) {
            return c();
        }
        b("web");
        com.huawei.openalliance.ad.ppskit.o.a(this.f20140c, contentRecord, str, this.f18105g, this.f18103a, this.f18106h);
        return true;
    }
}
