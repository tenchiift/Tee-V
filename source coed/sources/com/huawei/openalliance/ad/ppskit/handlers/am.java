package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.db.bean.UserCloseRecord;
import com.huawei.openalliance.ad.ppskit.kq;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class am extends d implements kq {
    private am(Context context) {
        super(context);
    }

    public static am a(Context context) {
        return new am(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kq
    public List<UserCloseRecord> a(String str, long j, long j10) {
        return a(UserCloseRecord.class, null, ah.USER_CLOSE_QUERY_BY_TIME_WHERE, new String[]{str, String.valueOf(j), String.valueOf(j10)}, null, null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kq
    public void a(long j) {
        a(UserCloseRecord.class, ah.USER_CLOSE_DELETE_EXPIRE_WHERE, new String[]{String.valueOf(j)});
    }

    @Override // com.huawei.openalliance.ad.ppskit.kq
    public void a(UserCloseRecord userCloseRecord) {
        a(UserCloseRecord.class, userCloseRecord.a(this.f15957b));
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.i, com.huawei.openalliance.ad.ppskit.ka
    public void b(String str) {
        super.b(str);
        a(UserCloseRecord.class, (ah) null, (String[]) null);
    }
}
