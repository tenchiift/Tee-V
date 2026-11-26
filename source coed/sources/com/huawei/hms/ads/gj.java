package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class gj {
    private static final String B = "NotificationActionManager";
    public static final String Code = "com.huawei.ads.notification.action.CLICK";
    public static final int I = 1;
    private static gj S = null;
    public static final String V = "com.huawei.ads.notification.action.DELETE";
    public static final String Z = "type";
    private Context D;
    private ec L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Map<String, Class<? extends gi>> f12825a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private BroadcastReceiver f12826b = new BroadcastReceiver() { // from class: com.huawei.hms.ads.gj.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null || TextUtils.isEmpty(intent.getAction())) {
                ex.Code(gj.B, "intent or action maybe empty.");
            } else {
                ex.Code(gj.B, " action name:%s", intent.getAction());
                gj.this.Code(context, intent);
            }
        }
    };
    private static final byte[] C = new byte[0];
    private static final byte[] F = new byte[0];

    private gj(Context context) {
        this.D = context.getApplicationContext();
        this.L = ec.Code(context);
    }

    public static gj Code(Context context) {
        synchronized (C) {
            try {
                if (S == null) {
                    S = new gj(context);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return S;
    }

    private void V() {
        this.f12825a.put("com.huawei.ads.notification.action.CLICK1", gd.class);
        this.f12825a.put("com.huawei.ads.notification.action.DELETE1", gf.class);
    }

    public void Code() {
        String str;
        try {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(V);
            this.D.registerReceiver(this.f12826b, intentFilter);
        } catch (IllegalStateException unused) {
            str = "init IllegalStateException";
            ex.I(B, str);
        } catch (Exception unused2) {
            str = "init Exception";
            ex.I(B, str);
        }
        V();
    }

    public void Code(Context context, Intent intent) {
        String str;
        try {
            int intExtra = intent.getIntExtra("type", 1);
            String str2 = intent.getAction() + intExtra;
            Class<? extends gi> cls = this.f12825a.get(str2);
            if (cls != null) {
                try {
                    cls.newInstance().Code(this.D, intent);
                } catch (InstantiationException unused) {
                    str = "InstantiationException can not instantiation notification Action";
                    ex.I(B, str);
                } catch (Throwable unused2) {
                    str = "Throwable can not instantiation notification Action";
                    ex.I(B, str);
                }
            } else {
                ex.V(B, "can not find action key:" + str2);
            }
        } catch (IllegalStateException e10) {
            ex.I(B, "actionReceiver.onReceive IllegalStateException:".concat(e10.getClass().getSimpleName()));
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("actionReceiver.onReceive Exception:", B, th2);
        }
    }

    public void Code(String str) {
        if (TextUtils.isEmpty(str)) {
            ex.V(B, "add packageName is Empty.");
            return;
        }
        synchronized (F) {
            try {
                Set<String> setAi = this.L.ai();
                if (setAi != null) {
                    setAi.add(str);
                    ec.Code(this.D).Code(setAi);
                }
            } catch (Throwable th2) {
                ex.V(B, "addPackage".concat(th2.getClass().getSimpleName()));
            }
        }
    }

    public boolean I(String str) {
        if (TextUtils.isEmpty(str)) {
            ex.V(B, "isPackageExist packageName is Empty.");
            return false;
        }
        synchronized (F) {
            try {
                Set<String> setAi = this.L.ai();
                if (setAi == null) {
                    return false;
                }
                return setAi.contains(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void V(String str) {
        if (TextUtils.isEmpty(str)) {
            ex.V(B, "remove packageName is Empty.");
            return;
        }
        synchronized (F) {
            try {
                Set<String> setAi = this.L.ai();
                if (setAi != null) {
                    setAi.remove(str);
                    ec.Code(this.D).Code(setAi);
                }
            } catch (Throwable th2) {
                ex.V(B, "removePackage".concat(th2.getClass().getSimpleName()));
            }
        }
    }
}
