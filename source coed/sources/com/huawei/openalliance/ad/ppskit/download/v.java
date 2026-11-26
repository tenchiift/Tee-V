package com.huawei.openalliance.ad.ppskit.download;

import android.view.View;
import android.view.ViewGroup;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class v extends com.huawei.openalliance.ad.ppskit.views.viewpager.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    List<View> f15535a;

    public v(List<View> list) {
        this.f15535a = list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.e
    public int a() {
        List<View> list = this.f15535a;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.e
    public Object a(ViewGroup viewGroup, int i10) {
        List<View> list = this.f15535a;
        if (list == null) {
            return null;
        }
        viewGroup.addView(list.get(i10));
        return this.f15535a.get(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.e
    public void a(ViewGroup viewGroup, int i10, Object obj) {
        List<View> list = this.f15535a;
        if (list != null) {
            viewGroup.removeView(list.get(i10));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.e
    public boolean a(View view, Object obj) {
        return view == obj;
    }
}
