package vh;

import android.content.res.Resources;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.DesugarTimeZone;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class j1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile boolean f35898a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final e f35899b = new e();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f f35900c = new f();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final g f35901d = new g();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final h f35902e = new h();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final i f35903f = new i();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final j f35904g = new j();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final k f35905h = new k();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final l f35906i = new l();
    public static final m j = new m();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a f35907k = new a();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final b f35908l = new b();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final c f35909m = new c();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final String[] f35910n;

    public class a extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
        }
    }

    public class b extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("yyyy MMM dd", Locale.getDefault());
        }
    }

    public class c extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("MMM dd", Locale.getDefault());
        }
    }

    public class d extends ThreadLocal<DateFormat> {
        @Override // java.lang.ThreadLocal
        public final DateFormat initialValue() {
            return new SimpleDateFormat("yyyyMMddHHmmss ZZZ", Locale.US);
        }
    }

    public class e extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("H:mm:ss", Locale.getDefault());
            simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("GMT"));
            return simpleDateFormat;
        }
    }

    public class f extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("mm:ss", Locale.getDefault());
            simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("GMT"));
            return simpleDateFormat;
        }
    }

    public class g extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("HH:mm", Locale.getDefault());
        }
    }

    public class h extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("h:mm a", Locale.getDefault());
        }
    }

    public class i extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat(aw.jI, Locale.getDefault());
        }
    }

    public class j extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("h:mm:ss a", Locale.getDefault());
        }
    }

    public class k extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("EEEE, d MMMM", Locale.getDefault());
        }
    }

    public class l extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("EEE, d MMM", Locale.getDefault());
        }
    }

    public class m extends ThreadLocal<SimpleDateFormat> {
        @Override // java.lang.ThreadLocal
        public final SimpleDateFormat initialValue() {
            return new SimpleDateFormat("EEE", Locale.getDefault());
        }
    }

    static {
        new d();
        f35910n = new String[3];
    }

    public static String a(long j10, String str) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd:HH-mm", Locale.getDefault());
        if (str != null) {
            simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone(str));
        }
        return simpleDateFormat.format(Long.valueOf(j10));
    }

    public static String b(long j10) {
        return f35907k.get().format(Long.valueOf(k(j10)));
    }

    public static String c(long j10) {
        return f35908l.get().format(Long.valueOf(k(j10)));
    }

    public static String d(long j10, Resources resources) {
        String strC;
        cc.n nVar = ag.g0.f588c;
        long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
        int iAbs = (int) (Math.abs(jCurrentTimeMillis - j10) / 60000);
        String[] strArr = f35910n;
        String str = strArr[0];
        if (str == null) {
            str = resources.getString(R.string.days).charAt(0) + "";
            strArr[0] = str;
        }
        String str2 = strArr[1];
        if (str2 == null) {
            str2 = resources.getString(R.string.hours).charAt(0) + "";
            strArr[1] = str2;
        }
        if (jCurrentTimeMillis > j10) {
            int i10 = iAbs / 60;
            int i11 = i10 / 24;
            int i12 = iAbs % 60;
            int i13 = i10 % 24;
            if (i11 > 0) {
                strC = i11 + str + " " + i13 + str2 + " " + i12;
            } else if (i13 > 0) {
                strC = i13 + str2 + " " + i12;
            } else {
                strC = v8.c(i12, "");
            }
            return resources.getString(R.string.minutes_ago_10).replace("10", strC);
        }
        int i14 = iAbs / 60;
        int i15 = i14 / 24;
        int i16 = iAbs % 60;
        int i17 = i14 % 24;
        if (i15 > 0) {
            return resources.getString(R.string.in_n_minutes).replace("10", i15 + str + " " + i17 + str2 + " " + i16);
        }
        if (i17 <= 0) {
            if (i16 <= 1) {
                return resources.getString(R.string.in_1_minute);
            }
            return resources.getString(R.string.in_n_minutes).replace("10", "" + i16);
        }
        return resources.getString(R.string.in_n_minutes).replace("10", i17 + str2 + " " + i16);
    }

    public static String e(long j10) {
        return ((SimpleDateFormat) (f35898a ? f35904g : f35903f).get()).format(Long.valueOf(k(j10)));
    }

    public static String f(long j10, boolean z10) {
        return ((SimpleDateFormat) (z10 ? f35902e : f35901d).get()).format(Long.valueOf(k(j10)));
    }

    public static String g(long j10, Resources resources) {
        if (j10 == 1) {
            return resources.getString(R.string.in_1_minute);
        }
        if (j10 < 60) {
            return resources.getString(R.string.in_n_minutes).replace("10", "" + j10);
        }
        String[] strArr = f35910n;
        String str = strArr[1];
        if (str == null) {
            str = resources.getString(R.string.hours).charAt(0) + "";
            strArr[1] = str;
        }
        return resources.getString(R.string.in_n_minutes).replace("10", (j10 / 60) + str + " " + (j10 % 60));
    }

    public static String h(long j10) {
        return f35899b.get().format(Long.valueOf(j10));
    }

    public static String i(long j10) {
        return f35900c.get().format(Long.valueOf(j10));
    }

    public static long j(String str) {
        int iT;
        int iT2;
        int iT3;
        if (str.isEmpty()) {
            return 0L;
        }
        int iIndexOf = str.indexOf(46);
        int iT4 = 0;
        if (iIndexOf != -1) {
            iT = androidx.lifecycle.s.t(0, str.substring(iIndexOf + 1));
            str = str.substring(0, iIndexOf);
        } else {
            iT = 0;
        }
        int iLastIndexOf = str.lastIndexOf(58);
        if (iLastIndexOf == -1) {
            iT3 = androidx.lifecycle.s.t(0, str);
            iT2 = 0;
        } else {
            int iT5 = androidx.lifecycle.s.t(0, str.substring(iLastIndexOf + 1));
            String strSubstring = str.substring(0, iLastIndexOf);
            int iLastIndexOf2 = strSubstring.lastIndexOf(58);
            if (iLastIndexOf2 == -1) {
                iT2 = androidx.lifecycle.s.t(0, strSubstring);
            } else {
                int iT6 = androidx.lifecycle.s.t(0, strSubstring.substring(iLastIndexOf2 + 1));
                strSubstring = strSubstring.substring(0, iLastIndexOf2);
                iT2 = iT6;
            }
            iT4 = strSubstring.isEmpty() ? 0 : androidx.lifecycle.s.t(0, strSubstring);
            iT3 = iT5;
        }
        return (((long) (iT4 * 3600)) * 1000) + (((long) (iT2 * 60)) * 1000) + (((long) iT3) * 1000) + ((long) iT);
    }

    public static long k(long j10) {
        cc.n nVar = ag.g0.f588c;
        return (j10 - ag.g0.f586a) + ag.g0.f587b;
    }

    public static String l(long j10) {
        return f35905h.get().format(Long.valueOf(k(j10)));
    }

    public static String m(long j10) {
        return f35906i.get().format(Long.valueOf(k(j10)));
    }

    public static String n(long j10) {
        Integer num = 1;
        String strM = m(j10);
        cc.n nVar = ag.g0.f588c;
        if (strM.equals(m(System.currentTimeMillis() + ag.g0.f586a))) {
            return studio.scillarium.ottnavigator.b.f33462g.getString(R.string.today);
        }
        double d10 = 86400000L;
        if (strM.equals(m((System.currentTimeMillis() + ag.g0.f586a) - ((long) (num.doubleValue() * d10))))) {
            return studio.scillarium.ottnavigator.b.f33462g.getString(R.string.yesterday);
        }
        return strM.equals(m((System.currentTimeMillis() + ag.g0.f586a) + ((long) (num.doubleValue() * d10)))) ? studio.scillarium.ottnavigator.b.f33462g.getString(R.string.tomorrow) : strM;
    }
}
