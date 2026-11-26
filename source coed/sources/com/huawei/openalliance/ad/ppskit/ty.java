package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public class ty {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17977b = "SystemActionProcessor";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    b f17978a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private a f17979c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17980d;

    public interface a {
        void a(ty tyVar, String str);
    }

    public class b extends BroadcastReceiver {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f17981b = "reason";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f17982c = "homekey";

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final String f17983d = "recentapps";

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static final String f17984e = "screenoff";

        public b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                String action = intent.getAction();
                if (!"android.intent.action.CLOSE_SYSTEM_DIALOGS".equals(action)) {
                    if ("android.intent.action.SCREEN_OFF".equals(action)) {
                        lw.b(ty.f17977b, "receive screen off");
                        if (com.huawei.openalliance.ad.ppskit.utils.ah.z(context)) {
                            ty.this.a(f17984e);
                            return;
                        } else {
                            ty.this.a(f17982c);
                            return;
                        }
                    }
                    return;
                }
                String stringExtra = intent.getStringExtra("reason");
                lw.a(ty.f17977b, "systemReason:%s", stringExtra);
                if (TextUtils.isEmpty(stringExtra)) {
                    return;
                }
                if (stringExtra.equalsIgnoreCase(f17982c)) {
                    lw.b(ty.f17977b, "closedialog SYSTEM_HOME_KEY");
                } else if (!stringExtra.equalsIgnoreCase(f17983d)) {
                    return;
                } else {
                    lw.b(ty.f17977b, "closedialog SYSTEM_RECENT_APPS");
                }
                ty.this.a(stringExtra);
            } catch (RuntimeException e10) {
                androidx.appcompat.view.menu.r.h(e10, "onReceive ", ty.f17977b);
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("onReceive ex: ", ty.f17977b, th2);
            }
        }
    }

    public ty(Context context) {
        this.f17980d = context;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        a aVar = this.f17979c;
        if (aVar != null) {
            aVar.a(this, str);
        }
    }

    public void a() {
        b bVar = this.f17978a;
        if (bVar != null) {
            this.f17980d.unregisterReceiver(bVar);
            this.f17978a = null;
            this.f17979c = null;
        }
    }

    public void a(a aVar) {
        this.f17979c = aVar;
        if (this.f17978a == null) {
            this.f17978a = new b();
            IntentFilter intentFilter = new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS");
            intentFilter.addAction("android.intent.action.SCREEN_OFF");
            this.f17980d.registerReceiver(this.f17978a, intentFilter, "android.permission.WRITE_SECURE_SETTINGS", null);
        }
    }
}
