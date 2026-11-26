package j$.util;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.time.Instant;
import java.util.Date;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class DateRetargetClass {
    public static Instant toInstant(Date date) {
        long time = date.getTime();
        Instant instant = Instant.f24599c;
        long j = 1000;
        return Instant.C(j$.com.android.tools.r8.a.A(time, j), ((int) j$.com.android.tools.r8.a.z(time, j)) * aw.fU);
    }
}
