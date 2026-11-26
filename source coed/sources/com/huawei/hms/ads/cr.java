package com.huawei.hms.ads;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import com.hihonor.android.util.HwNotchSizeUtil;

/* JADX INFO: loaded from: classes3.dex */
public class cr extends co {
    private static final String B = "true";
    private static final String C = "156";
    private static final String I = "HnDeviceImpl";
    private static final byte[] S = new byte[0];
    private static cw Z;

    private cr(Context context) {
        super(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String F() {
        String strV = V("msc.build.platform.version");
        this.V.V(strV);
        return strV;
    }

    private static cw I(Context context) {
        cw cwVar;
        synchronized (S) {
            try {
                if (Z == null) {
                    Z = new cr(context);
                }
                cwVar = Z;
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
        return com.huawei.openalliance.ad.utils.bb.Code("msc.sys.country");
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
        return "156".equals(com.huawei.openalliance.ad.utils.bb.Code("msc.config.optb"));
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public boolean S() {
        return "true".equalsIgnoreCase(com.huawei.openalliance.ad.utils.bb.Code("msc.pure_mode.enable"));
    }

    @Override // com.huawei.hms.ads.cn, com.huawei.hms.ads.cw
    public String Z() {
        String strC = this.V.C();
        if (TextUtils.isEmpty(strC)) {
            strC = F();
        } else {
            com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.hms.ads.cr.1
                @Override // java.lang.Runnable
                public void run() {
                    cr.this.F();
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strC)) {
            return null;
        }
        return strC;
    }
}
