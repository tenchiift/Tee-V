package com.huawei.openalliance.ad.ppskit.beans.server;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdEvent;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class EventReportReq extends ReqBean {
    private List<AdEvent> event;
    private String version = "3.4";
    private String sdkversion = aq.f14160a;

    public EventReportReq() {
    }

    public EventReportReq(List<AdEvent> list) {
        this.event = list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a() {
        return "action";
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a(Context context) {
        return context.getString(R.string.hiad_content_server_sig);
    }

    public void a(String str) {
        this.version = str;
    }

    public void a(List<AdEvent> list) {
        this.event = list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String b() {
        return "/contserver/newcontent/action";
    }

    public void b(String str) {
        this.sdkversion = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String c() {
        return aw.j;
    }

    public List<AdEvent> d() {
        return this.event;
    }

    public String e() {
        return this.version;
    }

    public String f() {
        return this.sdkversion;
    }
}
