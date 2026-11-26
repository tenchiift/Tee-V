package com.huawei.openalliance.ad.ppskit.beans.server;

import android.content.Context;
import com.huawei.openalliance.ad.constant.bk;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class InstallAuthReq extends ReqBean {
    private String apkPkg;
    private String apkSha256;
    private long apkSize;
    private String appPkg;
    private String appSign;
    private String appVersionCode;
    private String channelInfo;

    @d(a = bk.f.Code)
    private String sdkVersion;

    @d(a = "slotid")
    private String slotId;
    private String taskinfo;
    private int appType = 1;
    private String version = "3.4";
    private String ppskitVersion = aq.f14160a;

    public InstallAuthReq() {
    }

    public InstallAuthReq(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, long j, String str9) {
        this.slotId = str;
        this.sdkVersion = str2;
        this.apkPkg = str3;
        this.taskinfo = str4;
        this.channelInfo = str5;
        this.appPkg = str6;
        this.appSign = str7;
        this.apkSha256 = str8;
        this.apkSize = j;
        this.appVersionCode = str9;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a() {
        return aw.aO;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a(Context context) {
        return context.getString(R.string.hiad_acd_server_sig);
    }

    public void a(int i10) {
        this.appType = i10;
    }

    public void a(long j) {
        this.apkSize = j;
    }

    public void a(String str) {
        this.version = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String b() {
        return "/installAuth";
    }

    public void b(String str) {
        this.slotId = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String c() {
        return aw.j;
    }

    public void c(String str) {
        this.sdkVersion = str;
    }

    public String d() {
        return this.version;
    }

    public void d(String str) {
        this.appPkg = str;
    }

    public String e() {
        return this.slotId;
    }

    public void e(String str) {
        this.appSign = str;
    }

    public String f() {
        return this.sdkVersion;
    }

    public void f(String str) {
        this.apkPkg = str;
    }

    public String g() {
        return this.appPkg;
    }

    public void g(String str) {
        this.apkSha256 = str;
    }

    public String h() {
        return this.appSign;
    }

    public void h(String str) {
        this.taskinfo = str;
    }

    public String i() {
        return this.apkPkg;
    }

    public void i(String str) {
        this.channelInfo = str;
    }

    public long j() {
        return this.apkSize;
    }

    public void j(String str) {
        this.ppskitVersion = str;
    }

    public String k() {
        return this.apkSha256;
    }

    public void k(String str) {
        this.appVersionCode = str;
    }

    public String l() {
        return this.taskinfo;
    }

    public String m() {
        return this.channelInfo;
    }

    public String n() {
        return this.ppskitVersion;
    }

    public String o() {
        return this.appVersionCode;
    }

    public int p() {
        return this.appType;
    }
}
