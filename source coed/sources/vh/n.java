package vh;

import android.annotation.SuppressLint;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.text.SimpleDateFormat;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ag.x<SimpleDateFormat> f35940a = new ag.x(new ag.d0(17));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @SuppressLint({"SimpleDateFormat"})
    public static final ag.x<SimpleDateFormat> f35941b = new ag.x(new ag.e0(19));

    public static String a(long j) {
        if (-999 <= j && j < 1000) {
            return "0";
        }
        long jAbs = Math.abs(j);
        long j10 = 60;
        long j11 = (jAbs / ((long) 1000)) % j10;
        long j12 = (jAbs / ((long) 60000)) % j10;
        long j13 = jAbs / ((long) aw.bt);
        StringBuilder sb2 = new StringBuilder();
        if (j < 0) {
            sb2.append((char) 8211);
        }
        if (j13 > 0) {
            if (sb2.length() > 0) {
                sb2.append(" ");
            }
            sb2.append(j13);
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String strR0 = xc.o.r0(1, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours));
            if (strR0.length() != 0) {
                strR0 = strR0.toLowerCase(Locale.getDefault());
            }
            sb2.append(strR0);
        }
        if (j12 > 0) {
            if (sb2.length() > 0) {
                sb2.append(" ");
            }
            sb2.append(j12);
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String strR1 = xc.o.r0(1, studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes));
            if (strR1.length() != 0) {
                strR1 = strR1.toLowerCase(Locale.getDefault());
            }
            sb2.append(strR1);
        }
        if (j11 > 0) {
            if (sb2.length() > 0) {
                sb2.append(" ");
            }
            sb2.append(j11);
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            String strR2 = xc.o.r0(1, studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds));
            if (strR2.length() != 0) {
                strR2 = strR2.toLowerCase(Locale.getDefault());
            }
            sb2.append(strR2);
        }
        return sb2.toString();
    }
}
