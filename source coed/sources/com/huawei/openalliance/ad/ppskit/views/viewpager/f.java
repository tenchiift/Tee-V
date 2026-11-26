package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.database.DataSetObserver;

/* JADX INFO: loaded from: classes3.dex */
class f extends DataSetObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private PPSGalleryView f19807a;

    public f(PPSGalleryView pPSGalleryView) {
        this.f19807a = pPSGalleryView;
    }

    @Override // android.database.DataSetObserver
    public void onChanged() {
        this.f19807a.b();
    }

    @Override // android.database.DataSetObserver
    public void onInvalidated() {
        this.f19807a.b();
    }
}
