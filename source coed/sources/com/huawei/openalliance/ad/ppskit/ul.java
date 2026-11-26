package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;

/* JADX INFO: loaded from: classes3.dex */
public class ul {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f18035a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f18036b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f18037c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Integer f18038d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final MaterialClickInfo f18039e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f18040f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Long f18041g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Boolean f18042h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final int f18043i;
    private final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final int f18044k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f18045l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f18046m;

    public static class a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f18049c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private Integer f18050d;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f18047a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f18048b = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private MaterialClickInfo f18051e = null;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f18052f = null;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private Long f18053g = null;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private Boolean f18054h = null;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private int f18055i = 0;
        private int j = 0;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private int f18056k = 1;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private int f18057l = 0;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        private boolean f18058m = true;

        public a a(int i10) {
            this.f18047a = i10;
            return this;
        }

        public a a(MaterialClickInfo materialClickInfo) {
            this.f18051e = materialClickInfo;
            return this;
        }

        public a a(Boolean bool) {
            this.f18054h = bool;
            return this;
        }

        public a a(Integer num) {
            this.f18050d = num;
            return this;
        }

        public a a(Long l10) {
            this.f18053g = l10;
            return this;
        }

        public a a(String str) {
            this.f18049c = str;
            return this;
        }

        public a a(boolean z10) {
            this.f18058m = z10;
            return this;
        }

        public ul a() {
            return new ul(this);
        }

        public a b(int i10) {
            this.f18048b = i10;
            return this;
        }

        public a b(String str) {
            this.f18052f = str;
            return this;
        }

        public a c(int i10) {
            this.f18055i = i10;
            return this;
        }

        public a d(int i10) {
            this.j = i10;
            return this;
        }

        public a e(int i10) {
            this.f18056k = i10;
            return this;
        }

        public a f(int i10) {
            this.f18057l = i10;
            return this;
        }
    }

    public ul(a aVar) {
        this.f18045l = 0;
        this.f18046m = true;
        this.f18035a = aVar.f18047a;
        this.f18036b = aVar.f18048b;
        this.f18037c = aVar.f18049c;
        this.f18038d = aVar.f18050d;
        this.f18039e = aVar.f18051e;
        this.f18040f = aVar.f18052f;
        this.f18041g = aVar.f18053g;
        this.f18042h = aVar.f18054h;
        this.f18043i = aVar.f18055i;
        this.j = aVar.j;
        this.f18044k = aVar.f18056k;
        this.f18045l = aVar.f18057l;
        this.f18046m = aVar.f18058m;
    }

    public void a(Long l10) {
        this.f18041g = l10;
    }

    public void a(boolean z10) {
        this.f18046m = z10;
    }

    public boolean a() {
        return this.f18046m;
    }

    public int b() {
        return this.f18035a;
    }

    public int c() {
        return this.f18036b;
    }

    public String d() {
        return this.f18037c;
    }

    public Integer e() {
        return this.f18038d;
    }

    public MaterialClickInfo f() {
        return this.f18039e;
    }

    public String g() {
        return this.f18040f;
    }

    public Long h() {
        return this.f18041g;
    }

    public Boolean i() {
        return this.f18042h;
    }

    public int j() {
        return this.f18043i;
    }

    public int k() {
        return this.j;
    }

    public int l() {
        return this.f18044k;
    }

    public int m() {
        return this.f18045l;
    }
}
