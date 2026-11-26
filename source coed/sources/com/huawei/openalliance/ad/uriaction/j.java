package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.hms.ads.ck;
import com.huawei.hms.ads.ep;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jf;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.ax;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class j extends q {
    private static final String V = "InnerWebAction";
    private final boolean C;
    protected ep Code;
    private boolean S;

    public j(Context context, AdContentData adContentData, boolean z10) {
        super(context, adContentData);
        this.Code = new ep();
        this.S = false;
        this.C = z10;
    }

    public j(Context context, AdContentData adContentData, boolean z10, Map<String, String> map) {
        super(context, adContentData);
        this.Code = new ep();
        this.S = false;
        this.C = z10;
        Code(map);
    }

    private boolean Code(AdContentData adContentData) {
        if (!jf.Code(this.Z.u()) && !al.Z(this.I)) {
            return V();
        }
        Code("web");
        ck.Code(this.I, adContentData, this.Code, this.S);
        return true;
    }

    public void Code(Map<String, String> map) {
        String str;
        String str2;
        String str3;
        String str4;
        Object orDefault;
        ex.Code(V, "buildLinkedAdConfig");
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
        Integer numF = ax.F(str);
        if (numF != null) {
            this.Code.V(numF.intValue());
        } else {
            this.Code.V(0);
        }
        this.Code.V(str2);
        Integer numF2 = ax.F(str4);
        if (numF2 != null) {
            this.Code.Code(numF2.intValue());
            ex.V(V, "set progress from native view " + numF2);
        } else {
            this.Code.Code(0);
        }
        this.Code.Code(str5);
        this.Code.Code("true".equals(str3));
    }

    public void Code(boolean z10) {
        this.S = z10;
    }

    @Override // com.huawei.openalliance.ad.uriaction.q
    public boolean Code() {
        if (this.Z == null) {
            return V();
        }
        ex.V(V, "handle inner web action");
        this.Z.I(this.C);
        ex.V(V, "needAppDownload: %s", Boolean.valueOf(this.C));
        return TextUtils.isEmpty(this.Z.h()) ? V() : Code(this.Z);
    }
}
