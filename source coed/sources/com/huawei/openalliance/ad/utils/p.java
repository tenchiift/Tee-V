package com.huawei.openalliance.ad.utils;

import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.ppskit.views.ParticleRelativeLayout;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class p {
    private static long Code = 0;
    private static final int I = 1500;
    private static long V;

    public static boolean Code() {
        if (Math.abs(System.currentTimeMillis() - Code) < 500 || Math.abs(System.currentTimeMillis() - V) < ParticleRelativeLayout.f19375b) {
            return true;
        }
        Code = System.currentTimeMillis();
        return false;
    }

    public static boolean Code(List<FeedbackInfo> list) {
        if (ad.Code(list)) {
            return false;
        }
        for (FeedbackInfo feedbackInfo : list) {
            if (feedbackInfo != null && feedbackInfo.Z()) {
                return true;
            }
        }
        return false;
    }

    public static void V() {
        V = System.currentTimeMillis();
    }
}
