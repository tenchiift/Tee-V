package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ReduceDisturbRule;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Rule;
import com.huawei.openalliance.ad.ppskit.db.bean.UserCloseRecord;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.Date;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class wo implements wy {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private kq f20100a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private kl f20101b;

    public wo(Context context) {
        this.f20101b = null;
        this.f20101b = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        this.f20100a = com.huawei.openalliance.ad.ppskit.handlers.am.a(context);
    }

    private boolean a(String str, Rule rule) {
        return rule != null && rule.a() <= this.f20101b.r(str) && rule.a() >= 1 && rule.b() > 0 && rule.c() > 0 && rule.d() > 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(String str) {
        ReduceDisturbRule reduceDisturbRule;
        List<Rule> listB;
        String strD = this.f20101b.d(str);
        if (de.a(strD) || (reduceDisturbRule = (ReduceDisturbRule) bq.b(strD, ReduceDisturbRule.class, new Class[0])) == null || (listB = reduceDisturbRule.b()) == null) {
            return;
        }
        long jD = com.huawei.openalliance.ad.ppskit.utils.ay.d();
        long jD2 = 0;
        for (Rule rule : listB) {
            if (a(str, rule)) {
                String str2 = str;
                int size = this.f20100a.a(str2, com.huawei.openalliance.ad.ppskit.utils.ay.a(new Date(), rule.a()).getTime(), jD).size();
                if (size >= rule.b() && size <= rule.c() && jD2 <= rule.d()) {
                    jD2 = rule.d();
                }
                str = str2;
            }
        }
        this.f20101b.a(str, jD2 + jD);
    }

    @Override // com.huawei.openalliance.ad.ppskit.wy
    public void a(final String str) {
        final UserCloseRecord userCloseRecord = new UserCloseRecord();
        userCloseRecord.a(com.huawei.openalliance.ad.ppskit.utils.ay.d());
        userCloseRecord.a(com.huawei.openalliance.ad.ppskit.utils.ay.b("yyyy-MM-dd HH:mm:ss"));
        userCloseRecord.b(str);
        final long time = com.huawei.openalliance.ad.ppskit.utils.ay.a(new Date(), this.f20101b.r(str)).getTime();
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.wo.1
            @Override // java.lang.Runnable
            public void run() {
                wo.this.f20100a.a(userCloseRecord);
                wo.this.f20100a.a(time);
                wo.this.c(str);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.wy
    public void b(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.wo.2
            @Override // java.lang.Runnable
            public void run() {
                String strB = com.huawei.openalliance.ad.ppskit.utils.ay.b("yyyy-MM-dd");
                if (!strB.equals(wo.this.f20101b.t(str))) {
                    wo.this.f20101b.d(str, strB);
                    wo.this.f20101b.b(str, 0);
                }
                wo.this.f20101b.b(str, wo.this.f20101b.u(str) + 1);
            }
        });
    }
}
