package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.annotations.a;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AppCollection {
    private String acceler;

    @a
    private List<AppCollectInfo> appInfos;
    private Integer appUsageCollect;
    private String baro;
    private String battery;

    @a
    private List<BluetoothInfo> blueToothList;
    private String brand;
    private String buildVer;
    private String charging;
    private String cpuCoreCnt;
    private String cpuModel;
    private String cpuSpeed;
    private Long dataTime;
    private String emuiVer;
    private String eventType;
    private String extra1;
    private String extra2;
    private String extra3;
    private String extra4;
    private String extra5;
    private String freeSto;

    @a
    private String gaid;

    @a
    private String gaidTrackingEnabled;
    private String gpuModel;
    private String gyro;
    private String hmsVersion;
    private String internetAccess;

    @a
    private Integer isOaidTrackingEnabled;
    private String kitVersion;
    private String lang;
    private String magicUIVer;
    private String magnet;
    private String maker;
    private String mcc;
    private String mnc;
    private String model;

    @a
    private String oaid;

    @a
    private String odid;
    private String pdtName;
    private Long reportTimestamp;
    private String routerCountry;
    private String seqId;
    private String timeZone;
    private String totalMem;
    private String totalSto;

    @a
    private String udid;

    @a
    private String uuid;
    private String vendCountry;
    private String vendor;
    private String wifi;

    @a
    private List<WifiInfo> wifiList;

    public String A() {
        return this.lang;
    }

    public void A(String str) {
        this.gpuModel = str;
    }

    public String B() {
        return this.pdtName;
    }

    public void B(String str) {
        this.totalMem = str;
    }

    public String C() {
        return this.cpuModel;
    }

    public void C(String str) {
        this.totalSto = str;
    }

    public String D() {
        return this.cpuCoreCnt;
    }

    public void D(String str) {
        this.freeSto = str;
    }

    public String E() {
        return this.cpuSpeed;
    }

    public void E(String str) {
        this.vendor = str;
    }

    public String F() {
        return this.gpuModel;
    }

    public void F(String str) {
        this.vendCountry = str;
    }

    public String G() {
        return this.totalMem;
    }

    public void G(String str) {
        this.routerCountry = str;
    }

    public String H() {
        return this.totalSto;
    }

    public void H(String str) {
        this.gyro = str;
    }

    public String I() {
        return this.freeSto;
    }

    public void I(String str) {
        this.acceler = str;
    }

    public String J() {
        return this.vendor;
    }

    public void J(String str) {
        this.magnet = str;
    }

    public String K() {
        return this.vendCountry;
    }

    public void K(String str) {
        this.baro = str;
    }

    public String L() {
        return this.routerCountry;
    }

    public void L(String str) {
        this.battery = str;
    }

    public String M() {
        return this.gyro;
    }

    public void M(String str) {
        this.charging = str;
    }

    public String N() {
        return this.acceler;
    }

    public void N(String str) {
        this.uuid = str;
    }

    public String O() {
        return this.magnet;
    }

    public void O(String str) {
        this.gaid = str;
    }

    public String P() {
        return this.baro;
    }

    public void P(String str) {
        this.gaidTrackingEnabled = str;
    }

    public String Q() {
        return this.battery;
    }

    public void Q(String str) {
        this.maker = str;
    }

    public String R() {
        return this.charging;
    }

    public void R(String str) {
        this.brand = str;
    }

    public String S() {
        return this.uuid;
    }

    public List<BluetoothInfo> T() {
        return this.blueToothList;
    }

    public List<WifiInfo> U() {
        return this.wifiList;
    }

    public String V() {
        return this.gaid;
    }

    public String W() {
        return this.gaidTrackingEnabled;
    }

    public String X() {
        return this.maker;
    }

    public String Y() {
        return this.brand;
    }

    public Long a() {
        return this.reportTimestamp;
    }

    public void a(Integer num) {
        this.appUsageCollect = num;
    }

    public void a(Long l10) {
        this.reportTimestamp = l10;
    }

    public void a(String str) {
        this.seqId = str;
    }

    public void a(List<AppCollectInfo> list) {
        this.appInfos = list;
    }

    public String b() {
        return this.seqId;
    }

    public void b(Integer num) {
        this.isOaidTrackingEnabled = num;
    }

    public void b(Long l10) {
        this.dataTime = l10;
    }

    public void b(String str) {
        this.model = str;
    }

    public void b(List<BluetoothInfo> list) {
        this.blueToothList = list;
    }

    public String c() {
        return this.model;
    }

    public void c(String str) {
        this.buildVer = str;
    }

    public void c(List<WifiInfo> list) {
        this.wifiList = list;
    }

    public String d() {
        return this.buildVer;
    }

    public void d(String str) {
        this.emuiVer = str;
    }

    public String e() {
        return this.emuiVer;
    }

    public void e(String str) {
        this.magicUIVer = str;
    }

    public String f() {
        return this.magicUIVer;
    }

    public void f(String str) {
        this.timeZone = str;
    }

    public Long g() {
        return this.dataTime;
    }

    public void g(String str) {
        this.oaid = str;
    }

    public Integer h() {
        return this.appUsageCollect;
    }

    public void h(String str) {
        this.udid = str;
    }

    public String i() {
        return this.timeZone;
    }

    public void i(String str) {
        this.extra1 = str;
    }

    public String j() {
        return this.oaid;
    }

    public void j(String str) {
        this.extra2 = str;
    }

    public Integer k() {
        return this.isOaidTrackingEnabled;
    }

    public void k(String str) {
        this.extra3 = str;
    }

    public String l() {
        return this.udid;
    }

    public void l(String str) {
        this.extra4 = str;
    }

    public String m() {
        return this.eventType;
    }

    public void m(String str) {
        this.extra5 = str;
    }

    public String n() {
        return this.extra1;
    }

    public void n(String str) {
        this.eventType = str;
    }

    public String o() {
        return this.extra2;
    }

    public void o(String str) {
        this.odid = str;
    }

    public String p() {
        return this.extra3;
    }

    public void p(String str) {
        this.hmsVersion = str;
    }

    public String q() {
        return this.extra4;
    }

    public void q(String str) {
        this.kitVersion = str;
    }

    public String r() {
        return this.extra5;
    }

    public void r(String str) {
        this.internetAccess = str;
    }

    public String s() {
        return this.odid;
    }

    public void s(String str) {
        this.mnc = str;
    }

    public List<AppCollectInfo> t() {
        return this.appInfos;
    }

    public void t(String str) {
        this.mcc = str;
    }

    public String u() {
        return this.hmsVersion;
    }

    public void u(String str) {
        this.wifi = str;
    }

    public String v() {
        return this.kitVersion;
    }

    public void v(String str) {
        this.lang = str;
    }

    public String w() {
        return this.internetAccess;
    }

    public void w(String str) {
        this.pdtName = str;
    }

    public String x() {
        return this.mnc;
    }

    public void x(String str) {
        this.cpuModel = str;
    }

    public String y() {
        return this.mcc;
    }

    public void y(String str) {
        this.cpuCoreCnt = str;
    }

    public String z() {
        return this.wifi;
    }

    public void z(String str) {
        this.cpuSpeed = str;
    }
}
