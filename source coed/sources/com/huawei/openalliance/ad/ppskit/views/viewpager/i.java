package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.view.View;
import java.io.Serializable;
import java.util.Comparator;

/* JADX INFO: loaded from: classes3.dex */
class i implements Serializable, Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final long f19815a = 30460300;

    @Override // java.util.Comparator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compare(View view, View view2) {
        h hVar = (h) view.getLayoutParams();
        h hVar2 = (h) view2.getLayoutParams();
        boolean z10 = hVar.f19809b;
        if (z10 != hVar2.f19809b) {
            return z10 ? 1 : -1;
        }
        return hVar.f19813f - hVar2.f19813f;
    }
}
