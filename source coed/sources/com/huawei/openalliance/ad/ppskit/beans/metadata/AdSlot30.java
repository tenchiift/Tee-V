package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.CachedContentTplate;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AdSlot30 {

    @d(a = "h")
    private Integer adHeight;

    @d(a = "w")
    private Integer adWidth;
    private int adtype;
    private Integer amttpv;
    private Integer bsrSet;
    private List<CachedContentTplate> cachedContentTplates;
    private List<String> detailedCreativeTypeList;
    private int fcFlag;
    private int height;

    @a
    private List<ImpEX> impEXs;
    private Integer isSmart;
    private Integer linkedMode;
    private Integer maxCount;
    private Integer orientation;
    private String slotid;
    private Integer splashStartMode;
    private Integer splashType;
    private String templateEnginVer;
    private List<String> templateIds;
    private int test;
    private Integer totalDuration;
    private int width;

    public AdSlot30() {
        this.test = 0;
        this.adtype = 1;
        this.fcFlag = 0;
    }

    public AdSlot30(String str, int i10, int i11, int i12, boolean z10) {
        this.fcFlag = 0;
        this.slotid = str;
        this.width = i10;
        this.height = i11;
        this.test = z10 ? 1 : 0;
        this.adtype = i12;
    }

    public AdSlot30(String str, int i10, int i11, int i12, boolean z10, Integer num, Integer num2, Integer num3, Integer num4) {
        this(str, i10, i11, i12, z10);
        this.maxCount = num;
        this.isSmart = num2;
        this.adWidth = num3;
        this.adHeight = num4;
    }

    public String a() {
        return this.slotid;
    }

    public void a(int i10) {
        this.width = i10;
    }

    public void a(Integer num) {
        this.maxCount = num;
    }

    public void a(String str) {
        this.slotid = str;
    }

    public void a(List<ImpEX> list) {
        this.impEXs = list;
    }

    public int b() {
        return this.width;
    }

    public void b(int i10) {
        this.height = i10;
    }

    public void b(Integer num) {
        this.isSmart = num;
    }

    public void b(String str) {
        this.templateEnginVer = str;
    }

    public void b(List<String> list) {
        this.detailedCreativeTypeList = list;
    }

    public int c() {
        return this.height;
    }

    public void c(int i10) {
        this.adtype = i10;
    }

    public void c(Integer num) {
        this.adWidth = num;
    }

    public void c(List<String> list) {
        this.templateIds = list;
    }

    public int d() {
        return this.adtype;
    }

    public void d(int i10) {
        this.test = i10;
    }

    public void d(Integer num) {
        this.adHeight = num;
    }

    public void d(List<CachedContentTplate> list) {
        this.cachedContentTplates = list;
    }

    public int e() {
        return this.test;
    }

    public void e(int i10) {
        this.fcFlag = i10;
    }

    public void e(Integer num) {
        this.amttpv = num;
    }

    public Integer f() {
        return this.maxCount;
    }

    public void f(Integer num) {
        this.totalDuration = num;
    }

    public Integer g() {
        return this.isSmart;
    }

    public void g(Integer num) {
        this.linkedMode = num;
    }

    public Integer h() {
        return this.adWidth;
    }

    public void h(Integer num) {
        this.splashType = num;
    }

    public Integer i() {
        return this.adHeight;
    }

    public void i(Integer num) {
        this.splashStartMode = num;
    }

    public Integer j() {
        return this.amttpv;
    }

    public void j(Integer num) {
        this.orientation = num;
    }

    public List<ImpEX> k() {
        return this.impEXs;
    }

    public void k(Integer num) {
        this.bsrSet = num;
    }

    public Integer l() {
        return this.totalDuration;
    }

    public Integer m() {
        return this.linkedMode;
    }

    public Integer n() {
        return this.splashType;
    }

    public Integer o() {
        return this.splashStartMode;
    }

    public Integer p() {
        return this.orientation;
    }

    public Integer q() {
        return this.bsrSet;
    }

    public List<String> r() {
        return this.detailedCreativeTypeList;
    }

    public String s() {
        return this.templateEnginVer;
    }

    public List<String> t() {
        return this.templateIds;
    }

    public List<CachedContentTplate> u() {
        return this.cachedContentTplates;
    }

    public int v() {
        return this.fcFlag;
    }
}
