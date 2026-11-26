package com.huawei.openalliance.ad.inter;

import android.content.Context;
import com.huawei.hms.ads.jh;
import com.huawei.openalliance.ad.constant.v;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AdEventRecord;
import com.huawei.openalliance.ad.inter.data.AdEventType;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.w;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class f {
    private static f Code;
    private static final byte[] V = new byte[0];
    private Context I;

    private f(Context context) {
        this.I = context.getApplicationContext();
    }

    @com.huawei.openalliance.ad.annotations.b
    public static f Code(Context context) {
        return V(context);
    }

    private void Code(AdContentData adContentData, Long l10, boolean z10) {
        if (adContentData == null) {
            return;
        }
        adContentData.I(String.valueOf(w.Code()));
        jh.Code(this.I, adContentData, (String) null, l10, Boolean.valueOf(z10));
    }

    private void Code(com.huawei.openalliance.ad.inter.data.d dVar, Long l10, boolean z10) {
        Code(dVar.m(), l10, z10);
        jh.Code(this.I, dVar.m(), Long.valueOf(Math.min(dVar.f() - dVar.e(), dVar.s())), Integer.valueOf(dVar.t()), (Integer) 7, l10, Boolean.valueOf(z10));
    }

    private static f V(Context context) {
        f fVar;
        synchronized (V) {
            try {
                if (Code == null) {
                    Code = new f(context);
                }
                fVar = Code;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return fVar;
    }

    @com.huawei.openalliance.ad.annotations.b
    public void Code(List<AdEventRecord> list) {
        com.huawei.openalliance.ad.inter.data.d dVarCode;
        if (ad.Code(list)) {
            return;
        }
        int size = list.size();
        int i10 = 0;
        while (i10 < size) {
            AdEventRecord adEventRecord = list.get(i10);
            if (adEventRecord != null && (dVarCode = adEventRecord.Code()) != null && dVarCode.y()) {
                String strZ = adEventRecord.Z();
                Long lValueOf = Long.valueOf(adEventRecord.B() == null ? w.Code() : adEventRecord.B().longValue());
                boolean z10 = i10 >= size + (-1);
                if ("imp".equalsIgnoreCase(strZ)) {
                    Code(dVarCode, lValueOf, z10);
                } else if (AdEventType.SHOW_START.equalsIgnoreCase(strZ)) {
                    Code(dVarCode.m(), lValueOf, z10);
                } else if ("click".equalsIgnoreCase(strZ)) {
                    jh.Code(this.I, dVarCode.m(), null, 0, 0, v.D, 12, null, lValueOf, Boolean.valueOf(z10), null);
                } else if ("intentSuccess".equalsIgnoreCase(strZ)) {
                    jh.Code(this.I, dVarCode.m(), "intentSuccess", (Integer) 1, (Integer) null, lValueOf, Boolean.valueOf(z10));
                }
            }
            i10++;
        }
    }
}
