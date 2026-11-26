package ha;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.handlers.ab;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.cw;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.xu;
import com.huawei.opendevice.open.IOaidManager;

/* JADX INFO: loaded from: classes3.dex */
public abstract class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f23919a = "";

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Context f23920a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ y f23921b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Boolean f23922c;

        public a(Context context, y yVar, Boolean bool) {
            this.f23920a = context;
            this.f23921b = yVar;
            this.f23922c = bool;
        }

        @Override // java.lang.Runnable
        public final void run() {
            y yVar = this.f23921b;
            Context context = this.f23920a;
            if (context == null) {
                return;
            }
            try {
                ContentResolver contentResolver = context.getContentResolver();
                if (contentResolver == null) {
                    return;
                }
                String strC = yVar.c();
                String strValueOf = String.valueOf(yVar.a());
                if (!TextUtils.isEmpty(strC) && !TextUtils.isEmpty(strValueOf)) {
                    String string = Settings.Global.getString(contentResolver, "pps_oaid");
                    String string2 = Settings.Global.getString(contentResolver, "pps_track_limit");
                    v.d(contentResolver, "pps_oaid_digest");
                    v.d(contentResolver, "pps_oaid_digest_pss");
                    if (!TextUtils.equals(strC, string) || !TextUtils.equals(strValueOf, string2)) {
                        if (lw.a()) {
                            lw.a("OaidSettingsUtil", "rewrite oaid: %s limit: %s", dp.a(strC), strValueOf);
                        }
                        Settings.Global.putString(contentResolver, "pps_oaid", strC);
                        Settings.Global.putString(contentResolver, "pps_track_limit", strValueOf);
                    }
                    Boolean bool = this.f23922c;
                    if (bool == null || !bool.booleanValue()) {
                        return;
                    }
                    v.f(context);
                    return;
                }
                lw.b("OaidSettingsUtil", "oaid or limitTracking is empty");
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("exception happen ", "OaidSettingsUtil", th2);
            }
        }
    }

    public static class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Context f23923a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f23924b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f23925c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ boolean f23926d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ Boolean f23927e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ y f23928f;

        public b(Context context, String str, boolean z10, boolean z11, Boolean bool, y yVar) {
            this.f23923a = context;
            this.f23924b = str;
            this.f23925c = z10;
            this.f23926d = z11;
            this.f23927e = bool;
            this.f23928f = yVar;
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0090 A[Catch: all -> 0x0109, TryCatch #0 {all -> 0x0109, blocks: (B:3:0x0008, B:11:0x002f, B:25:0x0073, B:34:0x00f6, B:38:0x0103, B:37:0x0100, B:27:0x0090, B:32:0x00e1, B:33:0x00e9, B:15:0x003e, B:17:0x0046, B:19:0x0051, B:18:0x004f, B:10:0x001e, B:7:0x0012), top: B:43:0x0008, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:30:0x00de  */
        /* JADX WARN: Code duplicated, block: B:32:0x00e1 A[Catch: all -> 0x0109, TryCatch #0 {all -> 0x0109, blocks: (B:3:0x0008, B:11:0x002f, B:25:0x0073, B:34:0x00f6, B:38:0x0103, B:37:0x0100, B:27:0x0090, B:32:0x00e1, B:33:0x00e9, B:15:0x003e, B:17:0x0046, B:19:0x0051, B:18:0x004f, B:10:0x001e, B:7:0x0012), top: B:43:0x0008, inners: #1 }] */
        @Override // java.lang.Runnable
        public final void run() {
            boolean z10;
            String packageName;
            kl klVarA;
            long jCurrentTimeMillis;
            boolean z11;
            Context context = this.f23923a;
            try {
                ContentResolver contentResolver = context.getContentResolver();
                if (contentResolver == null) {
                    return;
                }
                try {
                    v.d(contentResolver, "pps_oaid_digest");
                    v.d(contentResolver, "pps_oaid_digest_pss");
                } catch (Throwable th2) {
                    lw.c("OaidSettingsUtil", "clearDigestSettings ex: %s", th2.getClass().getSimpleName());
                }
                String string = Settings.Global.getString(contentResolver, xu.f20213a);
                boolean zIsEmpty = TextUtils.isEmpty(string);
                String str = this.f23924b;
                if (zIsEmpty) {
                    z10 = true;
                } else {
                    String strB = TextUtils.isEmpty(v.f23919a) ? com.huawei.openalliance.ad.ppskit.utils.j.b(string, cw.b(context)) : v.f23919a;
                    lw.a("OaidSettingsUtil", "o: %s, so: %s", dp.a(str), dp.a(strB));
                    z10 = !TextUtils.equals(str, strB);
                }
                boolean z12 = this.f23925c;
                boolean z13 = this.f23926d;
                if (z12 || z13 || z10) {
                    lw.a("OaidSettingsUtil", "oaid reset: %s, switch change: %s, oaid settings change: %s", Boolean.valueOf(z12), Boolean.valueOf(z13), Boolean.valueOf(z10));
                    lw.a("OaidSettingsUtil", "refresh oaid");
                    af.a(context).o(context.getPackageName(), System.currentTimeMillis());
                    packageName = context.getPackageName();
                    klVarA = af.a(context);
                    jCurrentTimeMillis = System.currentTimeMillis();
                    z11 = jCurrentTimeMillis - klVarA.cb(packageName) < ConfigSpHandler.a(context).aV() || z13;
                    if (z11) {
                        lw.a("OaidSettingsUtil", "refresh oaid work key");
                        klVarA.n(packageName, jCurrentTimeMillis);
                    }
                    Settings.Global.putString(contentResolver, xu.f20213a, com.huawei.openalliance.ad.ppskit.utils.j.a(str, cw.a(context, z11)));
                    v.f23919a = str;
                } else {
                    if (System.currentTimeMillis() - af.a(context).cc(context.getPackageName()) >= ConfigSpHandler.a(context).aW()) {
                        lw.a("OaidSettingsUtil", "oaid reset: %s, switch change: %s, oaid settings change: %s", Boolean.valueOf(z12), Boolean.valueOf(z13), Boolean.valueOf(z10));
                        lw.a("OaidSettingsUtil", "refresh oaid");
                        af.a(context).o(context.getPackageName(), System.currentTimeMillis());
                        packageName = context.getPackageName();
                        klVarA = af.a(context);
                        jCurrentTimeMillis = System.currentTimeMillis();
                        if (jCurrentTimeMillis - klVarA.cb(packageName) < ConfigSpHandler.a(context).aV()) {
                        }
                        if (z11) {
                            lw.a("OaidSettingsUtil", "refresh oaid work key");
                            klVarA.n(packageName, jCurrentTimeMillis);
                        }
                        Settings.Global.putString(contentResolver, xu.f20213a, com.huawei.openalliance.ad.ppskit.utils.j.a(str, cw.a(context, z11)));
                        v.f23919a = str;
                    }
                }
                if (this.f23927e.booleanValue() || z10) {
                    v.f(context);
                }
                v.a(contentResolver, this.f23928f, z13);
            } catch (Throwable th3) {
                androidx.appcompat.widget.q.e("exception happen ", "OaidSettingsUtil", th3);
            }
        }
    }

    public static void a(ContentResolver contentResolver, y yVar, boolean z10) {
        try {
            boolean z11 = yVar.d().getBoolean("user_oper_atc_switch", false);
            if (z10 || z11) {
                if (!z11) {
                    yVar.d().edit().putBoolean("user_oper_atc_switch", true).apply();
                }
                e(contentResolver, aw.ex, Boolean.TRUE.toString());
            } else {
                String string = Settings.Global.getString(contentResolver, "pps_oaid");
                String string2 = Settings.Global.getString(contentResolver, "pps_track_limit");
                if (TextUtils.equals(string, aw.ex) && TextUtils.equals(Boolean.TRUE.toString(), string2)) {
                    return;
                }
                e(contentResolver, yVar.c(), String.valueOf(yVar.a()));
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("exception happen ", "OaidSettingsUtil", th2);
        }
    }

    public static void b(Context context, y yVar, Boolean bool, boolean z10) {
        if (!z10 && !dh.N(context)) {
            lw.b("OaidSettingsUtil", "Current Used UserId is different from Current Process UserId.");
        } else if (Build.VERSION.SDK_INT >= 24) {
            com.huawei.openalliance.ad.ppskit.utils.r.m(new a(context, yVar, bool));
        }
    }

    public static void c(Context context, y yVar, String str, Boolean bool, boolean z10, boolean z11, boolean z12) {
        if (context == null) {
            return;
        }
        if (!z10 && !dh.N(context)) {
            lw.b("OaidSettingsUtil", "Current Used UserId is different from Current Process UserId.");
        } else {
            if (dh.m()) {
                return;
            }
            com.huawei.openalliance.ad.ppskit.utils.r.m(new b(context, str, z11, z12, bool, yVar));
        }
    }

    public static void d(ContentResolver contentResolver, String str) {
        if (TextUtils.isEmpty(Settings.Global.getString(contentResolver, str))) {
            return;
        }
        Settings.Global.putString(contentResolver, str, null);
    }

    public static void e(ContentResolver contentResolver, String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            lw.b("OaidSettingsUtil", "oaid or limitTracking is empty");
            return;
        }
        String string = Settings.Global.getString(contentResolver, "pps_oaid");
        String string2 = Settings.Global.getString(contentResolver, "pps_track_limit");
        if (TextUtils.equals(str, string) && TextUtils.equals(str2, string2)) {
            return;
        }
        lw.a("OaidSettingsUtil", "rewrite oaid: %s limit: %s", dp.a(str), str2);
        Settings.Global.putString(contentResolver, "pps_oaid", str);
        Settings.Global.putString(contentResolver, "pps_track_limit", str2);
    }

    public static void f(Context context) {
        if (ay.b(context)) {
            IOaidManager iOaidManagerA = s.a(context);
            iOaidManagerA.setResetOaid(true);
            ab abVarA = ab.a(context);
            long jA = abVarA.a();
            lw.b("OaidSettingsUtil", "LastSendTime is %s", Long.valueOf(jA));
            if (System.currentTimeMillis() - jA < 60000) {
                lw.b("OaidSettingsUtil", "oaidchanged Broadcast send too frequently!");
                return;
            }
            abVarA.a(System.currentTimeMillis());
            iOaidManagerA.setResetOaid(false);
            Intent intent = new Intent(aw.ij);
            intent.setPackage(context.getPackageName());
            context.sendBroadcast(intent, aw.ik);
            lw.b("OaidSettingsUtil", "oaidchanged sendBroadcast successfully!");
        }
    }
}
