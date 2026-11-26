package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class nx implements ny {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected ContentRecord f17192a;

    /* JADX INFO: Incorrect field signature: TV; */
    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private nz f17193b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Map<String, Boolean> f17194c = new HashMap();

    private boolean a(String str) {
        return this.f17194c.containsKey(str) && this.f17194c.get(str).booleanValue();
    }

    public void a(long j) {
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord != null) {
            contentRecord.g(j);
        }
    }

    public void a(Context context, long j, long j10) {
        String str;
        ContentRecord contentRecord = this.f17192a;
        if (contentRecord == null || !contentRecord.aT()) {
            return;
        }
        if (j >= j10) {
            str = "complete";
            if (a("complete")) {
                return;
            }
        } else {
            long j11 = j10 / 4;
            if (j > 3 * j11) {
                str = "thirdQuartile";
                if (a("thirdQuartile")) {
                    return;
                }
            } else if (j > j10 / 2) {
                str = "midpoint";
                if (a("midpoint")) {
                    return;
                }
            } else if (j > j11) {
                str = "firstQuartile";
                if (a("firstQuartile")) {
                    return;
                }
            } else {
                if (j <= 0) {
                    return;
                }
                str = "start";
                if (a("start")) {
                    return;
                }
            }
        }
        th.a(context, this.f17192a, str);
        this.f17194c.put(str, Boolean.TRUE);
    }

    /* JADX WARN: Incorrect types in method signature: (TV;)V */
    @Override // com.huawei.openalliance.ad.ppskit.ny
    public void a(nz nzVar) {
        this.f17193b = nzVar;
    }

    /* JADX WARN: Incorrect return type in method signature: ()TV; */
    @Override // com.huawei.openalliance.ad.ppskit.ny
    public nz f() {
        return this.f17193b;
    }

    public String g() {
        int[] iArrA = dh.a(f());
        return iArrA[0] + "," + iArrA[1];
    }
}
