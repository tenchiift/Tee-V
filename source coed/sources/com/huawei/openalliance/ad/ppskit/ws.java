package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.SparseArray;
import java.lang.ref.SoftReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ws {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static List<Integer> f20129a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static SparseArray<SoftReference<wz>> f20130b = new SparseArray<>();

    static {
        f20129a.add(1);
        f20129a.add(16);
        f20129a.add(-1);
        f20129a.add(60);
        f20129a.add(7);
        f20129a.add(3);
        f20129a.add(9);
        f20129a.add(12);
        f20129a.add(8);
        f20129a.add(13);
        f20129a.add(18);
    }

    public static wz a(Context context, int i10) {
        SoftReference<wz> softReference = f20130b.get(i10);
        wz wzVar = softReference != null ? softReference.get() : null;
        if (wzVar != null) {
            return wzVar;
        }
        wz wzVarB = b(context, i10);
        f20130b.put(i10, new SoftReference<>(wzVarB));
        return wzVarB;
    }

    public static void a(String str, Context context) {
        if (context == null) {
            return;
        }
        Iterator<Integer> it = f20129a.iterator();
        while (it.hasNext()) {
            a(context, it.next().intValue()).d(str);
        }
    }

    private static wz b(Context context, int i10) {
        if (i10 == -1) {
            return new wn(context);
        }
        if (i10 != 1) {
            if (i10 == 7) {
                return new ww(context);
            }
            if (i10 == 12) {
                return new wt(context);
            }
            if (i10 != 16 && i10 != 18) {
                return i10 != 60 ? new wu(context, i10) : new wv(context);
            }
        }
        return new wx(context, i10);
    }
}
