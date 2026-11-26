package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.ks;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public class ao implements ks {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15887a = "UuidSpHandler";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15888b = "HiAd_adsUUID";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15889c = "uuid";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f15890d = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static ao f15891f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final byte[] f15892e = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Context f15893g;

    private ao(Context context) {
        this.f15893g = com.huawei.openalliance.ad.ppskit.utils.ah.f(context);
    }

    public static ks a(Context context) {
        ao aoVar;
        synchronized (f15890d) {
            try {
                if (f15891f == null) {
                    f15891f = new ao(context);
                }
                aoVar = f15891f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return aoVar;
    }

    private void a(String str) {
        synchronized (this.f15892e) {
            SharedPreferences.Editor editorEdit = b().edit();
            editorEdit.putString("uuid", str);
            editorEdit.apply();
        }
    }

    private SharedPreferences b() {
        return this.f15893g.getSharedPreferences(f15888b, 4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ks
    public String a() {
        String string;
        synchronized (this.f15892e) {
            try {
                string = b().getString("uuid", "");
                if (TextUtils.isEmpty(string)) {
                    string = UUID.randomUUID().toString();
                    a(string);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return string;
    }
}
