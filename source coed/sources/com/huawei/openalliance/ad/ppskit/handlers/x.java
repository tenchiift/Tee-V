package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import com.huawei.openalliance.ad.ppskit.ke;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.Map;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class x implements ke {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16030a = "KitSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16031b = "HiAdSharedPreferences_Channels";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static ke f16032c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f16033d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final byte[] f16034e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f16035f;

    private x(Context context) {
        new q(context).a(f16031b);
        this.f16035f = com.huawei.openalliance.ad.ppskit.utils.ah.f(context);
    }

    private SharedPreferences a() {
        return this.f16035f.getSharedPreferences(f16031b, 4);
    }

    public static ke a(Context context) {
        return b(context);
    }

    private static ke b(Context context) {
        ke keVar;
        synchronized (f16033d) {
            try {
                if (f16032c == null) {
                    f16032c = new x(context);
                }
                keVar = f16032c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return keVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        Map<String, ?> all = a().getAll();
        if (all == null || all.size() <= 0) {
            return;
        }
        SharedPreferences.Editor editorEdit = a().edit();
        for (Map.Entry<String, ?> entry : all.entrySet()) {
            LocalChannelInfo localChannelInfo = (LocalChannelInfo) bq.b((String) entry.getValue(), LocalChannelInfo.class, new Class[0]);
            if (localChannelInfo == null || !localChannelInfo.l()) {
                editorEdit.remove(entry.getKey());
            }
        }
        editorEdit.commit();
    }

    private LocalChannelInfo d(String str) {
        lw.a(f16030a, "getInstallChannel, key:%s", str);
        LocalChannelInfo localChannelInfo = new LocalChannelInfo();
        if (TextUtils.isEmpty(str)) {
            localChannelInfo.d(5);
            localChannelInfo.a(-1L);
            return localChannelInfo;
        }
        synchronized (this.f16034e) {
            try {
                String string = this.f16035f.getSharedPreferences(f16031b, 4).getString(str, null);
                if (!TextUtils.isEmpty(string)) {
                    LocalChannelInfo localChannelInfo2 = (LocalChannelInfo) bq.b(string, LocalChannelInfo.class, new Class[0]);
                    localChannelInfo2.d(0);
                    return localChannelInfo2;
                }
                lw.a(f16030a, "channel info do not exist");
                localChannelInfo.d(6);
                localChannelInfo.a(-1L);
                return localChannelInfo;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ke
    public LocalChannelInfo a(String str) {
        LocalChannelInfo localChannelInfoD = d(str);
        if (localChannelInfoD.i() == 0) {
            if (localChannelInfoD.l()) {
                if (localChannelInfoD.h() < 101 && TextUtils.isEmpty(localChannelInfoD.g())) {
                    localChannelInfoD.b(UUID.randomUUID().toString());
                }
                localChannelInfoD.k();
                a(str, localChannelInfoD);
            } else {
                localChannelInfoD.d(7);
                lw.c(f16030a, "channel info is invalid or sign error");
            }
        }
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.x.1
            @Override // java.lang.Runnable
            public void run() {
                x.this.b();
            }
        });
        return localChannelInfoD;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ke
    public boolean a(String str, LocalChannelInfo localChannelInfo) {
        lw.a(f16030a, "saveInstallChannel, key:%s", str);
        if (TextUtils.isEmpty(str) || localChannelInfo == null) {
            return false;
        }
        String strB = bq.b(localChannelInfo);
        if (TextUtils.isEmpty(strB)) {
            lw.c(f16030a, "channel info is null");
            return false;
        }
        synchronized (this.f16034e) {
            SharedPreferences.Editor editorEdit = a().edit();
            editorEdit.putString(str, strB);
            editorEdit.commit();
        }
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ke
    public LocalChannelInfo b(String str) {
        LocalChannelInfo localChannelInfoD = d(str);
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.x.2
            @Override // java.lang.Runnable
            public void run() {
                x.this.b();
            }
        });
        return localChannelInfoD;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ke
    public void c(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        synchronized (this.f16034e) {
            a().edit().remove(str).commit();
        }
    }
}
