package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import com.huawei.android.util.HwNotchSizeUtil;

/* JADX INFO: loaded from: classes3.dex */
public class ct extends co {
    private static final String B = "display_notch_status";
    private static final int C = 0;
    private static final byte[] D = new byte[0];
    private static cw F = null;
    private static final String I = "HwDeviceImpl";
    private static final String S = "true";
    private static final String Z = "156";

    private ct(Context context) {
        super(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String F() {
        String strV = V("hw_sc.build.platform.version");
        this.V.V(strV);
        return strV;
    }

    private static cw I(Context context) {
        cw cwVar;
        synchronized (D) {
            try {
                if (F == null) {
                    F = new ct(context);
                }
                cwVar = F;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cwVar;
    }

    public static cw V(Context context) {
        return I(context);
    }

    private String V(String str) {
        String strCode = com.huawei.openalliance.ad.utils.bb.Code(str);
        return strCode == null ? "NOT_FOUND" : strCode;
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean B() {
        return !TextUtils.isEmpty(Z());
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public String C() {
        return com.huawei.openalliance.ad.utils.bb.Code("ro.hw.country");
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public int Code(View view) {
        try {
            if (!HwNotchSizeUtil.hasNotchInScreen()) {
                return 0;
            }
            int[] notchSize = HwNotchSizeUtil.getNotchSize();
            if (notchSize.length >= 2) {
                return notchSize[1];
            }
            return 0;
        } catch (Exception e10) {
            ex.I(I, "getNotchHeight error:".concat(e10.getClass().getSimpleName()));
            return 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("getNotchHeight error:", I, th2);
            return 0;
        }
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean Code() {
        return "156".equals(com.huawei.openalliance.ad.utils.bb.Code("ro.config.hw_optb"));
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean I() {
        return com.huawei.openalliance.ad.utils.m.Code(this.Code);
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean S() {
        return "true".equalsIgnoreCase(com.huawei.openalliance.ad.utils.bb.Code("hw_mc.pure_mode.enable"));
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public String Z() {
        String strC = this.V.C();
        if (TextUtils.isEmpty(strC)) {
            strC = F();
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.ct.1
                @Override // java.lang.Runnable
                public void run() {
                    ct.this.F();
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strC)) {
            return null;
        }
        return strC;
    }
}
