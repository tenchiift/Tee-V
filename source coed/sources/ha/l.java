package ha;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.activity.SafeIntent;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.ht;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.we;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public final class l extends androidx.appcompat.view.menu.c {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final byte[] f23896f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static volatile l f23897g;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ht f23898d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final m f23899e;

    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            try {
                SafeIntent safeIntent = new SafeIntent(intent);
                String action = safeIntent.getAction();
                String dataString = safeIntent.getDataString();
                if (TextUtils.isEmpty(dataString)) {
                    lw.c("ATCOaidManager", "unInstallReceiver dataString is empty, " + action);
                    return;
                }
                String strSubstring = dataString.substring(8);
                if ("android.intent.action.PACKAGE_REMOVED".equals(action)) {
                    boolean booleanExtra = safeIntent.getBooleanExtra("android.intent.extra.REPLACING", false);
                    lw.b("ATCOaidManager", "isReplacing %s", Boolean.valueOf(booleanExtra));
                    if (booleanExtra) {
                        return;
                    }
                    l lVar = l.this;
                    if (TextUtils.isEmpty(strSubstring)) {
                        return;
                    }
                    com.huawei.openalliance.ad.ppskit.utils.r.d(new fa.d(1, lVar, strSubstring));
                }
            } catch (Throwable th2) {
                lw.d("ATCOaidManager", "unInstallReceiver exception, %s", th2.getClass().getSimpleName());
            }
        }
    }

    public l(Context context) {
        super(context, 1);
        IntentFilter intentFilter = new IntentFilter("android.intent.action.PACKAGE_REMOVED");
        a aVar = new a();
        this.f23898d = new ht();
        boolean zA = ((y) this.f1548b).a();
        this.f23899e = new m(this.f1547a, zA);
        we.a().a(aVar, intentFilter);
        if (!zA || Build.VERSION.SDK_INT < 24) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.r.m(new w(context, 0));
    }

    public static l e(Context context) {
        if (f23897g == null) {
            synchronized (f23896f) {
                try {
                    if (f23897g == null) {
                        f23897g = new l(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f23897g;
    }

    public final void f(List<String> list) {
        synchronized (this.f1549c) {
            try {
                m mVar = this.f23899e;
                mVar.getClass();
                if (!br.a(list)) {
                    SharedPreferences.Editor editorEdit = mVar.c().edit();
                    for (String str : list) {
                        if (!TextUtils.equals("app_track", str) && !TextUtils.isEmpty(str)) {
                            editorEdit.remove(str);
                        }
                    }
                    editorEdit.apply();
                }
            } catch (Throwable th2) {
                lw.c("ATCOaidManager", "deleteAppTrackSwitches ex %s ", th2.getClass().getSimpleName());
            }
        }
    }

    public final boolean g(String str) {
        long jCurrentTimeMillis;
        boolean z10;
        Context context = this.f1547a;
        boolean z11 = true;
        if (com.huawei.openalliance.ad.ppskit.utils.b.a(context) || TextUtils.isEmpty(str) || TextUtils.equals(str, "UNKNOWN")) {
            return true;
        }
        boolean zA = this.f23898d.a(context, str);
        m mVar = this.f23899e;
        if (zA) {
            mVar.getClass();
            if (!TextUtils.isEmpty(str) && !TextUtils.equals("app_track", str)) {
                mVar.c().edit().remove(str).apply();
            }
            return mVar.b();
        }
        SharedPreferences sharedPreferencesC = mVar.c();
        if (sharedPreferencesC.contains(str)) {
            return sharedPreferencesC.getBoolean(str, false);
        }
        SharedPreferences.Editor editorEdit = sharedPreferencesC.edit();
        boolean z12 = mVar.f23902b;
        SharedPreferences sharedPreferences = mVar.f23903c.f23931a.getSharedPreferences("atc_app_ins", 4);
        if (sharedPreferences.contains("atc_update_time")) {
            jCurrentTimeMillis = sharedPreferences.getLong("atc_update_time", 0L);
        } else {
            jCurrentTimeMillis = System.currentTimeMillis();
            sharedPreferences.edit().putLong("atc_update_time", jCurrentTimeMillis).apply();
        }
        if (com.huawei.openalliance.ad.ppskit.utils.n.l(mVar.f23901a, str) >= jCurrentTimeMillis) {
            z12 = false;
        }
        if (!z12 && mVar.b()) {
            resetAnonymousId(Boolean.TRUE);
        }
        Iterator<Map.Entry<String, ?>> it = sharedPreferencesC.getAll().entrySet().iterator();
        while (true) {
            if (!it.hasNext()) {
                z10 = false;
                break;
            }
            Map.Entry<String, ?> next = it.next();
            if (next != null && (next.getValue() instanceof Boolean)) {
                String key = next.getKey();
                if (!TextUtils.isEmpty(key) && !TextUtils.equals(key, "app_track") && !TextUtils.equals(key, "UNKNOWN") && ((Boolean) next.getValue()).booleanValue()) {
                    z10 = true;
                    break;
                }
            }
        }
        if (!z12 && !z10) {
            z11 = false;
        }
        editorEdit.putBoolean("app_track", z11);
        editorEdit.putBoolean(str, z12);
        editorEdit.apply();
        return z12;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public final String getOpenAnonymousID(String str) {
        String strE;
        synchronized (this.f1549c) {
            try {
                try {
                    y yVar = (y) this.f1548b;
                    if (isLimitTracking(str)) {
                        yVar.getClass();
                        strE = aw.ex;
                    } else {
                        strE = yVar.e();
                    }
                } catch (Throwable th2) {
                    lw.c("ATCOaidManager", "getOpenAnonymousID %s", th2.getClass().getSimpleName());
                    return "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return strE;
    }

    public final String h() {
        boolean z10 = com.huawei.openalliance.ad.ppskit.utils.b.a(this.f1547a) || this.f23899e.b();
        y yVar = (y) this.f1548b;
        if (!z10) {
            return yVar.e();
        }
        yVar.getClass();
        return aw.ex;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public final boolean isLimitTracking(String str) {
        boolean zG;
        synchronized (this.f1549c) {
            try {
                try {
                    zG = g(str);
                    lw.a("ATCOaidManager", "check %s track limit: %s", str, Boolean.valueOf(zG));
                    v.c(this.f1547a, (y) this.f1548b, h(), Boolean.FALSE, false, false, false);
                } catch (Throwable th2) {
                    lw.c("ATCOaidManager", "isLimitTracking ".concat(th2.getClass().getSimpleName()));
                    return true;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return zG;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public final String resetAnonymousId(Boolean bool) {
        String strB;
        synchronized (this.f1549c) {
            try {
                try {
                    lw.a("ATCOaidManager", "resetAnonymousId");
                    strB = ((y) this.f1548b).b();
                    v.c(this.f1547a, (y) this.f1548b, h(), Boolean.TRUE, true, true, false);
                } catch (Throwable th2) {
                    lw.c("ATCOaidManager", "resetAnonymousId ".concat(th2.getClass().getSimpleName()));
                    return "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return strB;
    }
}
