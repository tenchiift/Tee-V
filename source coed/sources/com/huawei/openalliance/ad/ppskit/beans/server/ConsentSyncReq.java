package com.huawei.openalliance.ad.ppskit.beans.server;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.g;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class ConsentSyncReq extends ReqBean {

    @a
    private String accessToken;
    private List<String> adProviderIds;
    private int consentStatus;

    @g
    private String deviceId;
    private String pkgName;
    private Long timestamp;
    private int deviceIdType = 1;
    private String sdkversion = aq.f14160a;

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a() {
        return aw.f14251bh;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a(Context context) {
        return context.getString(R.string.hiad_content_server_sig);
    }

    public void a(int i10) {
        this.deviceIdType = i10;
    }

    public void a(Long l10) {
        this.timestamp = l10;
    }

    public void a(String str) {
        this.deviceId = str;
    }

    public void a(List<String> list) {
        this.adProviderIds = list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String b() {
        return "/contserver/syncConsent";
    }

    public void b(int i10) {
        this.consentStatus = i10;
    }

    public void b(String str) {
        this.accessToken = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String c() {
        return aw.j;
    }

    public void c(String str) {
        this.pkgName = str;
    }

    public String d() {
        return this.deviceId;
    }

    public void d(String str) {
        this.sdkversion = str;
    }

    public int e() {
        return this.deviceIdType;
    }

    public String f() {
        return this.accessToken;
    }

    public List<String> g() {
        return this.adProviderIds;
    }

    public int h() {
        return this.consentStatus;
    }

    public String i() {
        return this.pkgName;
    }

    public String j() {
        return this.sdkversion;
    }

    public Long k() {
        return this.timestamp;
    }
}
