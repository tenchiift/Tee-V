package com.huawei.openalliance.ad.ppskit.inter.data;

import com.huawei.openalliance.ad.ppskit.beans.inner.AdEventReport;

/* JADX INFO: loaded from: classes3.dex */
public class MaterialClickInfo {
    private Integer clickX;
    private Integer clickY;
    private String creativeSize;
    private Float density;
    private Integer sld;
    private Integer upX;
    private Integer upY;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Integer f16176a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Integer f16177b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f16178c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private Integer f16179d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private Integer f16180e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Integer f16181f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private Float f16182g;

        public a a(Float f10) {
            this.f16182g = f10;
            return this;
        }

        public a a(Integer num) {
            this.f16176a = num;
            return this;
        }

        public a a(String str) {
            this.f16178c = str;
            return this;
        }

        public MaterialClickInfo a() {
            return new MaterialClickInfo(this);
        }

        public a b(Integer num) {
            this.f16177b = num;
            return this;
        }

        public a c(Integer num) {
            this.f16179d = num;
            return this;
        }

        public a d(Integer num) {
            this.f16180e = num;
            return this;
        }

        public a e(Integer num) {
            this.f16181f = num;
            return this;
        }
    }

    public MaterialClickInfo(a aVar) {
        this.clickX = aVar.f16176a;
        this.clickY = aVar.f16177b;
        this.creativeSize = aVar.f16178c;
        this.sld = aVar.f16179d;
        this.density = aVar.f16182g;
        this.upX = aVar.f16180e;
        this.upY = aVar.f16181f;
    }

    public MaterialClickInfo(Integer num, Integer num2, String str) {
        this.clickX = num;
        this.clickY = num2;
        this.creativeSize = str;
    }

    public static MaterialClickInfo a(AdEventReport adEventReport) {
        if (adEventReport == null) {
            return null;
        }
        return new a().a(adEventReport.C()).b(adEventReport.D()).a(adEventReport.E()).a(adEventReport.V()).c(adEventReport.S()).d(adEventReport.T()).e(adEventReport.U()).a();
    }

    public Integer a() {
        return this.sld;
    }

    public void a(Float f10) {
        this.density = f10;
    }

    public void a(Integer num) {
        this.sld = num;
    }

    public Integer b() {
        return this.upX;
    }

    public void b(Integer num) {
        this.upX = num;
    }

    public Integer c() {
        return this.upY;
    }

    public void c(Integer num) {
        this.upY = num;
    }

    public Float d() {
        return this.density;
    }

    public Integer e() {
        return this.clickX;
    }

    public Integer f() {
        return this.clickY;
    }

    public String g() {
        return this.creativeSize;
    }

    public String toString() {
        return "MaterialClickInfo{clickX=" + this.clickX + ", clickY=" + this.clickY + ", creativeSize='" + this.creativeSize + "', sld=" + this.sld + ", density=" + this.density + ", upX=" + this.upX + ", upY=" + this.upY + '}';
    }
}
