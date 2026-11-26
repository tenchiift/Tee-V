package com.huawei.openalliance.ad.ppskit;

import android.view.View;
import com.huawei.openalliance.ad.ppskit.activity.PPSActivity;
import com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class lk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16688a = "LinkedLandVideoViewAdapter";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static ArrayList<Integer> f16689c = new ArrayList<Integer>() { // from class: com.huawei.openalliance.ad.ppskit.lk.1
        {
            add(3);
            add(1);
        }
    };

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static ArrayList<Integer> f16690d = new ArrayList<Integer>() { // from class: com.huawei.openalliance.ad.ppskit.lk.2
        {
            add(12);
        }
    };

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private PPSActivity.c f16691b;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private lm f16692e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private PPSWebView f16693f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private nz f16694g;

    public lk(lm lmVar, nz nzVar, PPSWebView pPSWebView) {
        this.f16692e = lmVar;
        this.f16694g = nzVar;
        this.f16693f = pPSWebView;
    }

    private void e() {
        nz nzVar = this.f16694g;
        if (nzVar instanceof LinkedLandView) {
            ((LinkedLandView) nzVar).setPlayModeChangeListener(this.f16691b);
        }
    }

    public View a() {
        lm lmVar = this.f16692e;
        if (lmVar != null && lmVar.T()) {
            lm lmVar2 = this.f16692e;
            if (lmVar2 instanceof ll) {
                nz nzVar = this.f16694g;
                if ((nzVar instanceof LinkedLandView) && this.f16693f != null) {
                    LinkedLandView linkedLandView = (LinkedLandView) nzVar;
                    linkedLandView.a(lmVar2);
                    linkedLandView.a(this.f16693f);
                    e();
                    return linkedLandView;
                }
            }
            return this.f16693f;
        }
        return this.f16693f;
    }

    public void a(PPSActivity.c cVar) {
        this.f16691b = cVar;
    }

    public void b() {
        lw.a(f16688a, "destroy adapter");
        nz nzVar = this.f16694g;
        if (nzVar instanceof LinkedLandView) {
            ((LinkedLandView) nzVar).a();
        }
    }

    public void c() {
        nz nzVar = this.f16694g;
        if (nzVar instanceof LinkedLandView) {
            ((LinkedLandView) nzVar).b();
        }
    }

    public void d() {
        nz nzVar = this.f16694g;
        if (nzVar instanceof LinkedLandView) {
            ((LinkedLandView) nzVar).c();
        }
    }
}
