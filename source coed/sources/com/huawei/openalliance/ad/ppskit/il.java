package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.db.bean.AnalysisEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.AppDownloadRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ClickEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecordV3;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventMonitorRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ImpEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.MgtCertRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ThirdPartyEventRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.UserCloseRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.a;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class il extends ig {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16154d = "DbUpdateHelper";

    public il(ih ihVar) {
        super(ihVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public void a() {
        this.f16129b.add(new EventRecord());
        this.f16129b.add(new ContentRecord());
        this.f16129b.add(new ThirdPartyEventRecord());
        this.f16129b.add(new TemplateRecord());
        this.f16129b.add(new UserCloseRecord());
        this.f16129b.add(new AppDownloadRecord());
        this.f16129b.add(new AnalysisEventRecord());
        this.f16129b.add(new ClickEventRecord());
        this.f16129b.add(new ImpEventRecord());
        this.f16129b.add(new ContentResource());
        this.f16129b.add(new EventMonitorRecord());
        this.f16129b.add(new MgtCertRecord());
        this.f16129b.add(new ContentTemplateRecord());
        this.f16129b.add(new TemplateStyleRecord());
        this.f16129b.add(new ContentRecordV3());
        this.f16130c.add(new EventRecord());
        this.f16130c.add(new ContentRecord());
        this.f16130c.add(new ThirdPartyEventRecord());
        this.f16130c.add(new TemplateRecord());
        this.f16130c.add(new UserCloseRecord());
        this.f16130c.add(new AppDownloadRecord());
        this.f16130c.add(new AnalysisEventRecord());
        this.f16130c.add(new ClickEventRecord());
        this.f16130c.add(new ImpEventRecord());
        this.f16130c.add(new ContentResource());
        this.f16130c.add(new EventMonitorRecord());
        this.f16130c.add(new MgtCertRecord());
        this.f16130c.add(new ContentTemplateRecord());
        this.f16130c.add(new TemplateStyleRecord());
        this.f16130c.add(new ContentRecordV3());
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public /* bridge */ /* synthetic */ boolean a(String str) {
        return super.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public String b() {
        return f16154d;
    }

    public Map<String, String> c() {
        if (this.f16130c.size() <= 0 || this.f16130c.size() != this.f16129b.size()) {
            return null;
        }
        HashMap map = new HashMap();
        for (a aVar : this.f16130c) {
            map.put(aVar.getClass().getSimpleName(), aVar.bo());
        }
        return map;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public /* bridge */ /* synthetic */ void d() {
        super.d();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public /* bridge */ /* synthetic */ void e() {
        super.e();
    }
}
