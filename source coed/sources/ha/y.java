package ha;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f23932a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f23933b;

    /* JADX WARN: Code duplicated, block: B:21:0x0054  */
    public final boolean a() {
        boolean z10;
        String string;
        if (!com.huawei.openalliance.ad.ppskit.s.b(this.f23933b) || com.huawei.openalliance.ad.ppskit.utils.b.a(this.f23933b)) {
            return true;
        }
        if (!com.huawei.openalliance.ad.ppskit.s.a(this.f23933b).c()) {
            o oVarA = o.a(this.f23933b);
            oVarA.getClass();
            synchronized (o.f23908d) {
                string = oVarA.q().getString("legal_interest_click_next", null);
            }
            String strB = oVarA.b();
            Boolean bool = Boolean.TRUE;
            z10 = (TextUtils.equals(bool.toString(), string) || TextUtils.equals(bool.toString(), strB)) ? false : true;
        }
        return d().getBoolean("oaid_track_limit", z10);
    }

    public final String b() {
        String string = UUID.randomUUID().toString();
        if (!TextUtils.isEmpty(string)) {
            d().edit().putString("oaid", string).apply();
        }
        return string;
    }

    public final String c() {
        if (a()) {
            int iQ = ConfigSpHandler.a(this.f23933b).q();
            lw.b("PpsOpenDevicePreference", "getOaidMode: " + iQ);
            if (1 != iQ) {
                return aw.ex;
            }
        }
        return e();
    }

    public final SharedPreferences d() {
        return this.f23932a.getSharedPreferences("pps_opendevice", 4);
    }

    public final String e() {
        String string = d().getString("oaid", "");
        if (!TextUtils.isEmpty(string)) {
            return string;
        }
        String string2 = UUID.randomUUID().toString();
        d().edit().putString("oaid", string2).apply();
        return string2;
    }
}
