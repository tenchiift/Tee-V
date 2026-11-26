package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class av {
    private static final List<String> Code = new ArrayList();

    public static void Code(Context context) {
        List<String> list = Code;
        list.clear();
        list.add(au.Z(context));
        list.add(au.V(context));
        list.add(au.B(context));
        list.add(au.I(context));
    }

    public static boolean Code(String str) {
        List<String> list = Code;
        if (list.isEmpty() || TextUtils.isEmpty(str)) {
            return false;
        }
        return list.contains(str);
    }
}
