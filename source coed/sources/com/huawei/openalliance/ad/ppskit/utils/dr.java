package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public class dr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18655a = "dr";

    public static boolean a(Context context, String str, long j) {
        if (de.a(str)) {
            lw.c(f18655a, "file path is empty");
            return false;
        }
        File fileB = ao.b(context, str, com.huawei.openalliance.ad.ppskit.constant.aw.hr);
        if (fileB == null) {
            return false;
        }
        return ao.a(fileB, j);
    }

    public static boolean a(Context context, String str, String str2) {
        if (de.a(str)) {
            lw.c(f18655a, "file path is empty");
            return false;
        }
        File fileB = ao.b(context, str, com.huawei.openalliance.ad.ppskit.constant.aw.hr);
        if (fileB == null) {
            return false;
        }
        return ao.a(str2, fileB);
    }
}
