package com.applovin.impl;

import android.content.Context;
import android.text.SpannedString;
import android.text.TextUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class m extends u2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final n f7119e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final o f7120f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final k8 f7121g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f7122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final List f7123i;
    private final List j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final List f7124k;

    public enum a {
        INFO,
        BIDDERS,
        WATERFALL,
        COUNT
    }

    public class b extends b4 {

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        private final k8 f7130p;

        public b(k8 k8Var, String str, boolean z10) {
            super(k8Var.b().d(), m.this.f8685a);
            this.f7130p = k8Var;
            this.f8599c = StringUtils.createSpannedString(k8Var.b().a(), -16777216, 18, 1);
            this.f8600d = !TextUtils.isEmpty(str) ? new SpannedString(str) : null;
            this.f8598b = z10;
        }

        @Override // com.applovin.impl.t2
        public int g() {
            return -12303292;
        }

        @Override // com.applovin.impl.b4, com.applovin.impl.t2
        public boolean o() {
            return this.f8598b;
        }

        public k8 v() {
            return this.f7130p;
        }
    }

    public m(n nVar, o oVar, k8 k8Var, Context context) {
        super(context);
        this.f7119e = nVar;
        this.f7121g = k8Var;
        this.f7120f = oVar != null ? oVar : nVar.f();
        this.f7122h = oVar != null ? oVar.c() : nVar.d();
        this.f7123i = h();
        this.j = e();
        this.f7124k = l();
        notifyDataSetChanged();
    }

    private t2 d() {
        return t2.a().d("Ad Format").c(this.f7119e.b()).a();
    }

    private List e() {
        k8 k8Var = this.f7121g;
        if (k8Var != null && !k8Var.d()) {
            return new ArrayList();
        }
        List<k8> listA = this.f7120f.a();
        ArrayList arrayList = new ArrayList(listA.size());
        for (k8 k8Var2 : listA) {
            k8 k8Var3 = this.f7121g;
            if (k8Var3 == null || k8Var3.b().c().equals(k8Var2.b().c())) {
                arrayList.add(new b(k8Var2, k8Var2.a() != null ? k8Var2.a().a() : "", this.f7121g == null));
            }
        }
        return arrayList;
    }

    private t2 f() {
        return t2.a().d("AB Test Experiment Name").c(j().b()).a();
    }

    private t2 g() {
        return t2.a().d(DTDParser.TYPE_ID).c(this.f7119e.c()).a();
    }

    private List h() {
        ArrayList arrayList = new ArrayList(2);
        arrayList.add(g());
        arrayList.add(d());
        if (this.f7120f.b() != null) {
            arrayList.add(f());
        }
        if (this.f7121g != null) {
            arrayList.add(i());
        }
        return arrayList;
    }

    private t2 i() {
        return t2.a().d("Selected Network").c(this.f7121g.b().a()).a();
    }

    private List l() {
        k8 k8Var = this.f7121g;
        if (k8Var != null && k8Var.d()) {
            return new ArrayList();
        }
        List<k8> listE = this.f7120f.e();
        ArrayList arrayList = new ArrayList(listE.size());
        for (k8 k8Var2 : listE) {
            k8 k8Var3 = this.f7121g;
            if (k8Var3 == null || k8Var3.b().c().equals(k8Var2.b().c())) {
                arrayList.add(new b(k8Var2, null, this.f7121g == null));
                for (c4 c4Var : k8Var2.c()) {
                    arrayList.add(t2.a().d(c4Var.a()).c(c4Var.b()).b(true).a());
                }
            }
        }
        return arrayList;
    }

    @Override // com.applovin.impl.u2
    public int b() {
        return a.COUNT.ordinal();
    }

    @Override // com.applovin.impl.u2
    public List c(int i10) {
        if (i10 == a.INFO.ordinal()) {
            return this.f7123i;
        }
        return i10 == a.BIDDERS.ordinal() ? this.j : this.f7124k;
    }

    @Override // com.applovin.impl.u2
    public int d(int i10) {
        if (i10 == a.INFO.ordinal()) {
            return this.f7123i.size();
        }
        return i10 == a.BIDDERS.ordinal() ? this.j.size() : this.f7124k.size();
    }

    @Override // com.applovin.impl.u2
    public t2 e(int i10) {
        if (i10 == a.INFO.ordinal()) {
            return new x4("INFO");
        }
        return i10 == a.BIDDERS.ordinal() ? new x4("BIDDERS") : new x4("WATERFALL");
    }

    public o j() {
        return this.f7120f;
    }

    public String k() {
        return this.f7122h;
    }
}
