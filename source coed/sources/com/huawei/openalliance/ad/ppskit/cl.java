package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.msgnotify.b;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class cl extends bk {

    public class a implements b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private d f14080b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f14081c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f14082d;

        public a(String str, String str2, d dVar) {
            this.f14080b = dVar;
            this.f14081c = str;
            this.f14082d = str2;
        }

        @Override // com.huawei.openalliance.ad.ppskit.msgnotify.b
        public void a(String str, Intent intent) {
            String strA = com.huawei.openalliance.ad.ppskit.msgnotify.a.a(this.f14081c, str, intent);
            if (TextUtils.isEmpty(strA)) {
                return;
            }
            bk.a(this.f14080b, this.f14082d, 200, strA);
        }
    }

    public cl() {
        super("message_notify_handler");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("msg_name");
        String string2 = jSONObject.getString("msg_action");
        if (TextUtils.equals(string2, "msg_register")) {
            PersistentMessageCenter.getInstance().a(str, string, new a(str, this.f14037a, dVar));
        } else if (TextUtils.equals(string2, "msg_unregister")) {
            PersistentMessageCenter.getInstance().unregisterAll(str, string);
        }
    }
}
