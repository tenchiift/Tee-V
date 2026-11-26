package com.huawei.openalliance.ad.ppskit.linked.view;

import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.ll;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16644a = "LinkedDetailViewControlBridge";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private LinkedAppDetailView f16645b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ll f16646c;

    public void a() {
        if (this.f16645b == null || this.f16646c == null || !b()) {
            return;
        }
        this.f16645b.setAdLandingData(this.f16646c.a());
        this.f16645b.setVisibility(0);
    }

    public void a(LinkedAppDetailView linkedAppDetailView) {
        this.f16645b = linkedAppDetailView;
    }

    public void a(ll llVar) {
        this.f16646c = llVar;
    }

    public boolean b() {
        ContentRecord contentRecordA;
        ll llVar = this.f16646c;
        return (llVar == null || (contentRecordA = llVar.a()) == null || contentRecordA.P() == null) ? false : true;
    }

    public void c() {
        LinkedAppDetailView linkedAppDetailView = this.f16645b;
        if (linkedAppDetailView != null) {
            linkedAppDetailView.setVisibility(8);
        }
    }

    public boolean d() {
        LinkedAppDetailView linkedAppDetailView = this.f16645b;
        return linkedAppDetailView != null && linkedAppDetailView.getVisibility() == 0;
    }
}
