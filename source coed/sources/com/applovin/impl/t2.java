package com.applovin.impl;

import android.content.Context;
import android.text.SpannedString;
import android.text.TextUtils;
import com.applovin.sdk.R;

/* JADX INFO: loaded from: classes.dex */
public class t2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected c f8597a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected boolean f8598b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected SpannedString f8599c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected SpannedString f8600d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected String f8601e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected String f8602f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected int f8603g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected int f8604h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected int f8605i;
    protected int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected int f8606k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected int f8607l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected boolean f8608m;

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final c f8609a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f8610b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        SpannedString f8611c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        SpannedString f8612d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        String f8613e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        String f8614f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f8615g = 0;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f8616h = 0;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        int f8617i = -16777216;
        int j = -16777216;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        int f8618k = 0;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        int f8619l = 0;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        boolean f8620m;

        public b(c cVar) {
            this.f8609a = cVar;
        }

        public b a(int i10) {
            this.f8616h = i10;
            return this;
        }

        public b a(Context context) {
            this.f8616h = R.drawable.applovin_ic_disclosure_arrow;
            this.f8619l = context.getColor(R.color.applovin_sdk_disclosureButtonColor);
            return this;
        }

        public b a(SpannedString spannedString) {
            this.f8612d = spannedString;
            return this;
        }

        public b a(String str) {
            this.f8614f = str;
            return this;
        }

        public b a(boolean z10) {
            this.f8610b = z10;
            return this;
        }

        public t2 a() {
            int i10;
            if (this.f8610b && (i10 = this.f8616h) != 0 && i10 != R.drawable.applovin_ic_disclosure_arrow) {
                this.f8617i = -16776961;
            }
            return new t2(this);
        }

        public b b(int i10) {
            this.f8619l = i10;
            return this;
        }

        public b b(SpannedString spannedString) {
            this.f8611c = spannedString;
            return this;
        }

        public b b(String str) {
            this.f8613e = str;
            return this;
        }

        public b b(boolean z10) {
            this.f8620m = z10;
            return this;
        }

        public b c(int i10) {
            this.j = i10;
            return this;
        }

        public b c(String str) {
            return a(!TextUtils.isEmpty(str) ? new SpannedString(str) : null);
        }

        public b d(int i10) {
            this.f8617i = i10;
            return this;
        }

        public b d(String str) {
            return b(!TextUtils.isEmpty(str) ? new SpannedString(str) : null);
        }
    }

    public enum c {
        SECTION(0),
        SECTION_CENTERED(1),
        SIMPLE(2),
        DETAIL(3),
        RIGHT_DETAIL(4),
        COUNT(5);


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f8628a;

        c(int i10) {
            this.f8628a = i10;
        }

        public int b() {
            if (this == SECTION) {
                return R.layout.mediation_debugger_list_section;
            }
            if (this == SECTION_CENTERED) {
                return R.layout.mediation_debugger_list_section_centered;
            }
            if (this == SIMPLE) {
                return android.R.layout.simple_list_item_1;
            }
            return this == DETAIL ? R.layout.applovin_debugger_list_item_detail : R.layout.mediation_debugger_list_item_right_detail;
        }

        public int c() {
            return this.f8628a;
        }
    }

    private t2(b bVar) {
        this.f8603g = 0;
        this.f8604h = 0;
        this.f8605i = -16777216;
        this.j = -16777216;
        this.f8606k = 0;
        this.f8607l = 0;
        this.f8597a = bVar.f8609a;
        this.f8598b = bVar.f8610b;
        this.f8599c = bVar.f8611c;
        this.f8600d = bVar.f8612d;
        this.f8601e = bVar.f8613e;
        this.f8602f = bVar.f8614f;
        this.f8603g = bVar.f8615g;
        this.f8604h = bVar.f8616h;
        this.f8605i = bVar.f8617i;
        this.j = bVar.j;
        this.f8606k = bVar.f8618k;
        this.f8607l = bVar.f8619l;
        this.f8608m = bVar.f8620m;
    }

    public t2(c cVar) {
        this.f8603g = 0;
        this.f8604h = 0;
        this.f8605i = -16777216;
        this.j = -16777216;
        this.f8606k = 0;
        this.f8607l = 0;
        this.f8597a = cVar;
    }

    public static b a() {
        return a(c.RIGHT_DETAIL);
    }

    public static b a(c cVar) {
        return new b(cVar);
    }

    public static int n() {
        return c.COUNT.c();
    }

    public String b() {
        return this.f8602f;
    }

    public String c() {
        return this.f8601e;
    }

    public int d() {
        return this.f8604h;
    }

    public int e() {
        return this.f8607l;
    }

    public SpannedString f() {
        return this.f8600d;
    }

    public int g() {
        return this.j;
    }

    public int h() {
        return this.f8603g;
    }

    public int i() {
        return this.f8606k;
    }

    public int j() {
        return this.f8597a.b();
    }

    public SpannedString k() {
        return this.f8599c;
    }

    public int l() {
        return this.f8605i;
    }

    public int m() {
        return this.f8597a.c();
    }

    public boolean o() {
        return this.f8598b;
    }

    public boolean p() {
        return this.f8608m;
    }
}
