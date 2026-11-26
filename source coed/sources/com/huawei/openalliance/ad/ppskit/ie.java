package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.a;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class ie extends ig {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f16124d = "BFEDbUpdateHelper";

    public ie(id idVar) {
        super(idVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public void a() {
        this.f16129b.add(new AdSampleRecord());
        this.f16130c.add(new AdSampleRecord());
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public /* bridge */ /* synthetic */ boolean a(String str) {
        return super.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ig
    public String b() {
        return f16124d;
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
