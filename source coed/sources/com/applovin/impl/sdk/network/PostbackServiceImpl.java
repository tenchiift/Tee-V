package com.applovin.impl.sdk.network;

import com.applovin.impl.f6;
import com.applovin.impl.k5;
import com.applovin.impl.s5;
import com.applovin.impl.sdk.EventServiceImpl;
import com.applovin.impl.sdk.l;
import com.applovin.sdk.AppLovinPostbackListener;
import com.applovin.sdk.AppLovinPostbackService;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class PostbackServiceImpl implements AppLovinPostbackService {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8451a;

    public PostbackServiceImpl(l lVar) {
        this.f8451a = lVar;
    }

    private boolean a(e eVar) {
        Map mapI = eVar.i();
        if (mapI == null) {
            return false;
        }
        Object obj = mapI.get(fv.j);
        if ("postinstall".equals(obj)) {
            obj = mapI.get("sub_event");
        }
        return EventServiceImpl.ALLOW_PRE_INIT_EVENT_TYPES.contains(obj);
    }

    @Override // com.applovin.sdk.AppLovinPostbackService
    public void dispatchPostbackAsync(String str, AppLovinPostbackListener appLovinPostbackListener) {
        e.b(this.f8451a).b(str).a(false).a();
    }

    public void dispatchPostbackRequest(e eVar, f6.b bVar, AppLovinPostbackListener appLovinPostbackListener) {
        s5 s5Var = new s5(eVar, bVar, this.f8451a, appLovinPostbackListener);
        s5Var.a(a(eVar));
        this.f8451a.s0().a((k5) s5Var, bVar);
    }

    public void dispatchPostbackRequest(e eVar, AppLovinPostbackListener appLovinPostbackListener) {
        f6.b bVar = f6.b.OTHER;
    }

    public String toString() {
        return "PostbackService{}";
    }
}
