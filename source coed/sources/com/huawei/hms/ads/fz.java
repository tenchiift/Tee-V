package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class fz implements ga {
    protected AdContentData Code;
    private Map<String, Boolean> I = new HashMap();

    /* JADX INFO: Incorrect field signature: TV; */
    private gb V;

    private boolean V(String str) {
        return this.I.containsKey(str) && this.I.get(str).booleanValue();
    }

    public String B() {
        return com.huawei.openalliance.ad.utils.bb.Code(I());
    }

    public void Code(long j) {
        AdContentData adContentData = this.Code;
        if (adContentData != null) {
            adContentData.Z(j);
        }
    }

    public void Code(Context context, long j, long j10) {
        String str;
        if (j >= j10) {
            str = "complete";
            if (V("complete")) {
                return;
            }
        } else {
            long j11 = j10 / 4;
            if (j > 3 * j11) {
                str = "thirdQuartile";
                if (V("thirdQuartile")) {
                    return;
                }
            } else if (j > j10 / 2) {
                str = "midpoint";
                if (V("midpoint")) {
                    return;
                }
            } else if (j > j11) {
                str = "firstQuartile";
                if (V("firstQuartile")) {
                    return;
                }
            } else {
                if (j <= 0) {
                    return;
                }
                str = "start";
                if (V("start")) {
                    return;
                }
            }
        }
        jh.V(context, this.Code, str);
        this.I.put(str, Boolean.TRUE);
    }

    /* JADX WARN: Incorrect types in method signature: (TV;)V */
    @Override // com.huawei.hms.ads.ga
    public void Code(gb gbVar) {
        this.V = gbVar;
    }

    public void Code(String str) {
        AdContentData adContentData = this.Code;
        if (adContentData == null) {
            return;
        }
        adContentData.I(str);
        Z();
    }

    /* JADX WARN: Incorrect return type in method signature: ()TV; */
    @Override // com.huawei.hms.ads.ga
    public gb I() {
        return this.V;
    }

    public void Z() {
        Map<String, Boolean> map = this.I;
        if (map == null) {
            return;
        }
        map.clear();
    }
}
