package com.huawei.openalliance.ad.ppskit.beans.apidesign;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ParamFromServer;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ApiAdData {
    private int atp;
    private String cid;
    private String crid;
    private int crt;
    private String cts;
    private Long edt;
    private int ldt;
    private String lpwl;
    private List<ApiMonitor> mt;

    @a
    private ApiMetaData mtd;
    private String pkg;
    private ParamFromServer ps;
    private String stid;
    private String tkid;
    private String tkif;
    private Long tt;
    private String wcg;
    private String wxid;
    private String wxl;

    public String a() {
        return this.cid;
    }

    public void a(int i10) {
        this.atp = i10;
    }

    public void a(ApiMetaData apiMetaData) {
        this.mtd = apiMetaData;
    }

    public void a(ParamFromServer paramFromServer) {
        this.ps = paramFromServer;
    }

    public void a(Long l10) {
        this.edt = l10;
    }

    public void a(String str) {
        this.cid = str;
    }

    public void a(List<ApiMonitor> list) {
        this.mt = list;
    }

    public String b() {
        return this.crid;
    }

    public void b(int i10) {
        this.crt = i10;
    }

    public void b(Long l10) {
        this.tt = l10;
    }

    public void b(String str) {
        this.crid = str;
    }

    public int c() {
        return this.atp;
    }

    public void c(int i10) {
        this.ldt = i10;
    }

    public void c(String str) {
        this.stid = str;
    }

    public int d() {
        return this.crt;
    }

    public void d(String str) {
        this.tkid = str;
    }

    public String e() {
        return this.stid;
    }

    public void e(String str) {
        this.wcg = str;
    }

    public Long f() {
        return this.edt;
    }

    public void f(String str) {
        this.cts = str;
    }

    public ParamFromServer g() {
        return this.ps;
    }

    public void g(String str) {
        this.tkif = str;
    }

    public ApiMetaData h() {
        return this.mtd;
    }

    public void h(String str) {
        this.lpwl = str;
    }

    public String i() {
        return this.tkid;
    }

    public void i(String str) {
        this.pkg = str;
    }

    public List<ApiMonitor> j() {
        return this.mt;
    }

    public void j(String str) {
        this.wxl = str;
    }

    public int k() {
        return this.ldt;
    }

    public void k(String str) {
        this.wxid = str;
    }

    public String l() {
        return this.wcg;
    }

    public String m() {
        return this.cts;
    }

    public String n() {
        return this.tkif;
    }

    public String o() {
        return this.lpwl;
    }

    public Long p() {
        return this.tt;
    }

    public String q() {
        return this.pkg;
    }

    public String r() {
        return this.wxl;
    }

    public String s() {
        return this.wxid;
    }
}
