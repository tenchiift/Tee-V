package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final List<String> f18603a = new ArrayList();

    public static void a(Context context) {
        Context contextF = ah.f(context);
        List<String> list = f18603a;
        list.clear();
        list.add(db.b(contextF));
        list.add(db.e(contextF));
        list.add(db.c(contextF));
        list.add(db.f(contextF));
    }

    public static boolean a(String str) {
        List<String> list = f18603a;
        if (list.isEmpty() || TextUtils.isEmpty(str)) {
            return false;
        }
        return list.contains(str);
    }
}
