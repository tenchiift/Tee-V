package com.huawei.openalliance.ad.ppskit.msgnotify;

import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.r;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class PersistentMessageCenter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16982a = "PersistentMessageCenter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static PersistentMessageCenter f16983b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f16984c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final byte[] f16985d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Map<String, Set<b>> f16986e = new HashMap();

    private PersistentMessageCenter() {
    }

    @OuterVisible
    public static PersistentMessageCenter getInstance() {
        PersistentMessageCenter persistentMessageCenter;
        synchronized (f16984c) {
            try {
                if (f16983b == null) {
                    f16983b = new PersistentMessageCenter();
                }
                persistentMessageCenter = f16983b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return persistentMessageCenter;
    }

    public void a() {
        lw.b(f16982a, "clearAll");
        synchronized (this.f16985d) {
            this.f16986e.clear();
        }
    }

    public void a(String str, String str2, b bVar) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || bVar == null) {
            return;
        }
        synchronized (this.f16985d) {
            try {
                String str3 = str + "_" + str2;
                lw.b(f16982a, "register notify: " + str3);
                Set<b> hashSet = this.f16986e.get(str3);
                if (hashSet == null) {
                    hashSet = new HashSet<>();
                    this.f16986e.put(str3, hashSet);
                }
                hashSet.add(bVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(String str, String str2, b bVar) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || bVar == null) {
            return;
        }
        synchronized (this.f16985d) {
            try {
                String str3 = str + "_" + str2;
                lw.b(f16982a, "unregister notify: " + str3);
                Set<b> set = this.f16986e.get(str3);
                if (set != null) {
                    set.remove(bVar);
                    if (set.isEmpty()) {
                        this.f16986e.remove(str3);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @OuterVisible
    public void notifyMessage(String str, final String str2, final Intent intent) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        synchronized (this.f16985d) {
            try {
                String str3 = str + "_" + str2;
                lw.b(f16982a, "notifyMessage " + str3);
                Set<b> set = this.f16986e.get(str3);
                if (set != null) {
                    for (final b bVar : set) {
                        if (bVar != null) {
                            r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    bVar.a(str2, intent);
                                }
                            });
                        }
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @OuterVisible
    public void registerNotifyCallbackFromSdk(String str, String str2, final Object obj) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || obj == null) {
            return;
        }
        a(str, str2, new b() { // from class: com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter.1
            @Override // com.huawei.openalliance.ad.ppskit.msgnotify.b
            public void a(String str3, Intent intent) {
                cs.a(obj, "onMessageNotify", (Class<?>[]) new Class[]{String.class, Intent.class}, new Object[]{str3, intent});
            }
        });
    }

    @OuterVisible
    public void unregisterAll(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        synchronized (this.f16985d) {
            String str3 = str + "_" + str2;
            lw.b(f16982a, "unregister all notify: " + str3);
            this.f16986e.remove(str3);
        }
    }
}
