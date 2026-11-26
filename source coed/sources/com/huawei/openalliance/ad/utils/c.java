package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import com.huawei.hms.ads.base.R;
import com.huawei.openalliance.ad.beans.metadata.CtrlExt;
import com.huawei.openalliance.ad.beans.metadata.PromoteInfo;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.AppInfo;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    private static final String Code = "AdDataUtil";

    private static String Code(Context context, AdContentData adContentData) {
        String strV;
        int i10 = adContentData.i();
        if (i10 == 0) {
            return null;
        }
        PromoteInfo promoteInfoY = adContentData.y();
        if (i10 == 10) {
            if (promoteInfoY != null && promoteInfoY.Code() == 2 && !TextUtils.isEmpty(promoteInfoY.V())) {
                return context.getResources().getString(R.string.hiad_wechat_mini_spec, promoteInfoY.V());
            }
            String string = context.getResources().getString(R.string.hiad_wechat_mini_spec, "");
            if (string == null) {
                return null;
            }
            return string.trim();
        }
        if (promoteInfoY != null) {
            strV = promoteInfoY.V();
            if (promoteInfoY.Code() == 1) {
                boolean zIsEmpty = TextUtils.isEmpty(strV);
                Resources resources = context.getResources();
                if (!zIsEmpty) {
                    return resources.getString(R.string.hiad_fast_app_spec, strV);
                }
                String string2 = resources.getString(R.string.hiad_fast_app_spec, "");
                if (string2 == null) {
                    return null;
                }
                return string2.trim();
            }
        } else {
            strV = null;
        }
        if (TextUtils.isEmpty(strV)) {
            AppInfo appInfoX = adContentData.x();
            if (appInfoX == null) {
                return null;
            }
            if (!TextUtils.isEmpty(appInfoX.L()) && f.Code(context, appInfoX.Code())) {
                return appInfoX.L();
            }
        }
        return strV;
    }

    public static String Code(Context context, AdContentData adContentData, int i10) {
        if (context == null || adContentData == null) {
            return null;
        }
        String strCode = Code(context, adContentData);
        if (TextUtils.isEmpty(strCode)) {
            return null;
        }
        Resources resources = context.getResources();
        return i10 == 0 ? resources.getString(R.string.hiad_touch_jump_to, strCode) : resources.getString(R.string.hiad_jump_to, strCode);
    }

    public static boolean Code(CtrlExt ctrlExt) {
        if (ctrlExt == null) {
            return false;
        }
        return "1".equals(ctrlExt.Code());
    }

    public static boolean Code(CtrlExt ctrlExt, Integer num) {
        return Code(ctrlExt) && Code(num);
    }

    public static boolean Code(Integer num) {
        if (num == null) {
            return false;
        }
        int iIntValue = num.intValue();
        if (iIntValue != 1 && iIntValue != 2 && iIntValue != 6) {
            switch (iIntValue) {
                case 12:
                case 13:
                case 14:
                    break;
                default:
                    return false;
            }
        }
        return true;
    }
}
