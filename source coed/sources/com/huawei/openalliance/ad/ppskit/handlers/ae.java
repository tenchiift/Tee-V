package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import com.huawei.openalliance.ad.ppskit.kk;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ae implements kk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15809a = "hiad_slot_cfg_";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15810b = "recommendEnabled";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f15811c = "recommendPath";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final byte[] f15812d = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static kk f15813f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Context f15814e;

    private ae(Context context) {
        this.f15814e = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
    }

    public static kk a(Context context) {
        return b(context);
    }

    private SharedPreferences b(String str) {
        return this.f15814e.getSharedPreferences(f15809a + str, 0);
    }

    private static kk b(Context context) {
        kk kkVar;
        synchronized (f15812d) {
            try {
                if (f15813f == null) {
                    f15813f = new ae(context);
                }
                kkVar = f15813f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kkVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x002b  */
    @Override // com.huawei.openalliance.ad.ppskit.kk
    public void a(String str, Map<String, String> map) {
        boolean z10;
        SharedPreferences.Editor editorEdit = b(str).edit();
        Integer numF = de.f(map.get(com.huawei.openalliance.ad.ppskit.constant.b.f14359c));
        Integer numF2 = de.f(map.get(com.huawei.openalliance.ad.ppskit.constant.b.f14360d));
        if (numF != null) {
            z10 = numF.intValue() == 1;
        }
        editorEdit.putBoolean(f15810b, z10);
        editorEdit.putInt(f15811c, numF2 != null ? numF2.intValue() : 0);
        editorEdit.apply();
    }

    @Override // com.huawei.openalliance.ad.ppskit.kk
    public boolean a(String str) {
        return b(str).getBoolean(f15810b, false);
    }
}
