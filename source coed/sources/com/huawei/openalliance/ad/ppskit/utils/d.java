package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18599a = "ActivityUtils";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18600b = 5;

    public static String a(Context context) {
        Activity activity = null;
        if (context == null) {
            lw.d(f18599a, "ana_tag getActivityName context is null, return");
            return null;
        }
        int i10 = 0;
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                activity = (Activity) context;
                break;
            }
            i10++;
            if (i10 > 5) {
                lw.d(f18599a, "ana_tag getActivityName loop too much times, return");
                break;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        if (activity != null) {
            lw.a(f18599a, "ana_tag  getActivityName activityname = %s", activity.getLocalClassName());
            return activity.getLocalClassName();
        }
        lw.d(f18599a, "ana_tag  getActivityName activityname is null");
        return "";
    }

    public static String a(Object obj) {
        String str;
        if (obj == null) {
            str = "ana_tag getActivityName obj is null, return";
        } else {
            if (obj instanceof View) {
                return a(((View) obj).getContext());
            }
            str = "ana_tag  getActivityName activityname is not view";
        }
        lw.d(f18599a, str);
        return null;
    }
}
