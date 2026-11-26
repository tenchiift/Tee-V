package com.huawei.openalliance.ad.utils;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.view.View;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class b {
    private static final String Code = "ActivityUtils";
    private static final int V = 5;

    public static String Code(Context context) {
        Activity activityV = V(context);
        if (activityV != null) {
            ex.Code(Code, "ana_tag  getActivityLocalClassName LocalClassName = %s", activityV.getLocalClassName());
            return activityV.getLocalClassName();
        }
        ex.Z(Code, "ana_tag  getActivityLocalClassName LocalClassName is null");
        return "";
    }

    public static String Code(Object obj) {
        String str;
        if (obj == null) {
            str = "ana_tag getActivityName obj is null, return";
        } else {
            if (obj instanceof View) {
                return Code(((View) obj).getContext());
            }
            str = "ana_tag  getActivityName activityname is not view";
        }
        ex.Z(Code, str);
        return null;
    }

    private static Activity V(Context context) {
        String str;
        if (context != null) {
            int i10 = 0;
            while (context instanceof ContextWrapper) {
                if (context instanceof Activity) {
                    return (Activity) context;
                }
                i10++;
                if (i10 > 5) {
                    str = "ana_tag getActivity loop too much times, return";
                } else {
                    context = ((ContextWrapper) context).getBaseContext();
                }
            }
            return null;
        }
        str = "ana_tag getActivity context is null, return";
        ex.Z(Code, str);
        return null;
    }
}
