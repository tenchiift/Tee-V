package qg;

import android.content.Context;
import androidx.appcompat.widget.q;
import androidx.mediarouter.media.x;
import cc.j;
import dc.k;
import java.util.Locale;
import kg.g3;
import kotlin.jvm.internal.l;
import studio.scillarium.ottnavigator.R;
import uc.f;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j<Integer, Integer> f31803a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Integer f31804b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Double f31805c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Integer f31806d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Integer f31807e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Integer f31808f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Integer f31809g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f31810h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f31811i;
    public final Long j;

    public /* synthetic */ a(j jVar, Integer num, Double d10, Integer num2, Integer num3, Integer num4, Integer num5, int i10) {
        this((i10 & 1) != 0 ? null : jVar, (i10 & 2) != 0 ? null : num, (i10 & 4) != 0 ? null : d10, (i10 & 8) != 0 ? null : num2, (i10 & 16) != 0 ? null : num3, (i10 & 32) != 0 ? null : num4, (i10 & 64) != 0 ? null : num5, null, null, null);
    }

    public a(j<Integer, Integer> jVar, Integer num, Double d10, Integer num2, Integer num3, Integer num4, Integer num5, String str, String str2, Long l10) {
        this.f31803a = jVar;
        this.f31804b = num;
        this.f31805c = d10;
        this.f31806d = num2;
        this.f31807e = num3;
        this.f31808f = num4;
        this.f31809g = num5;
        this.f31810h = str;
        this.f31811i = str2;
        this.j = l10;
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00f5  */
    public final CharSequence a(Context context) {
        String str;
        String str2;
        String str3;
        String str4;
        Integer num;
        String str5;
        Integer num2;
        String str6;
        Integer num3;
        String str7;
        String str8;
        String strD;
        String str9;
        String upperCase;
        String strY = g3.f26770w3.y(true);
        if (!l.a(strY, "hd") && !l.a(strY, "num")) {
            strY = null;
        }
        if (strY == null) {
            return "";
        }
        boolean z10 = m1.f35931a;
        j<Integer, Integer> jVar = this.f31803a;
        if (jVar != null) {
            Object obj = jVar.f5588a;
            Object obj2 = jVar.f5589b;
            if (((Number) obj).intValue() < 1 || ((Number) obj2).intValue() < 1) {
                str = null;
            } else {
                if (strY.equals("hd")) {
                    int[] iArr = b.f31812a;
                    upperCase = b.d(((Number) obj2).intValue()).toUpperCase(Locale.ROOT);
                } else if (!strY.equals("num")) {
                    str = null;
                } else if (((Number) obj).intValue() == 1280 && ((Number) obj2).intValue() == 720) {
                    upperCase = "720p";
                } else if (((Number) obj).intValue() == 1920 && ((Number) obj2).intValue() == 1080) {
                    upperCase = "1080p";
                } else if (((Number) obj).intValue() == 2560 && ((Number) obj2).intValue() == 1440) {
                    upperCase = "1440p";
                } else if (((Number) obj).intValue() == 3840 && ((Number) obj2).intValue() == 2160) {
                    upperCase = "2160p";
                } else if (((Number) obj).intValue() == 7680 && ((Number) obj2).intValue() == 4320) {
                    upperCase = "4320p";
                } else {
                    upperCase = obj + "×" + obj2;
                }
                str = upperCase;
            }
        } else {
            str = null;
        }
        String str10 = !strY.equals("num") ? null : this.f31810h;
        Double d10 = this.f31805c;
        String strValueOf = (d10 == null || d10.doubleValue() <= 1.0d) ? null : String.valueOf(a4.b.l(d10.doubleValue()));
        Integer num4 = this.f31804b;
        if (num4 == null || num4.intValue() <= 1024) {
            str2 = null;
        } else {
            double d11 = 1024;
            double dIntValue = (((double) num4.intValue()) / d11) / d11;
            double d12 = 10;
            str2 = (Math.rint(dIntValue * d12) / d12) + "Mbps";
        }
        if (strY.equals("num")) {
            Integer num5 = this.f31806d;
            if (num5 != null && num5.intValue() == 1) {
                str3 = "mono";
            } else {
                f fVar = new f(2, 5, 1);
                if (num5 == null || !fVar.a(num5.intValue())) {
                    f fVar2 = new f(6, 7, 1);
                    if (num5 != null && fVar2.a(num5.intValue())) {
                        str3 = "5.1";
                    } else if (num5 != null && num5.intValue() == 8) {
                        str3 = "7.1";
                    }
                }
                str4 = null;
            }
            str4 = str3;
        } else {
            str4 = null;
        }
        String str11 = !strY.equals("num") ? null : this.f31811i;
        if (strY.equals("num") && (num = this.f31808f) != null && num.intValue() > 1) {
            str5 = "📹" + num;
        } else {
            str5 = null;
        }
        if (strY.equals("num") && (num2 = this.f31807e) != null && num2.intValue() > 1) {
            str6 = "🔉" + num2;
        } else {
            str6 = null;
        }
        if (strY.equals("num") && (num3 = this.f31809g) != null && num3.intValue() > 1) {
            str7 = "𝍁" + num3;
        } else {
            str7 = null;
        }
        Long l10 = this.j;
        if (l10 == null || l10.longValue() < 1) {
            str8 = null;
        } else {
            if (strY.equals("hd")) {
                str9 = "DVR";
            } else {
                int iLongValue = (int) (l10.longValue() / ((long) 60000));
                int i10 = iLongValue / 60;
                int i11 = iLongValue % 60;
                if (i10 <= 0 || i11 <= 0) {
                    strD = i10 > 0 ? q.d(i10, "«", "h") : q.d(i11, "«", "m");
                } else {
                    strD = x.c("«", i10, "h", i11, "m");
                }
                str9 = strD;
            }
            str8 = str9;
        }
        return m1.r(k.v(new String[]{str, str10, strValueOf, str2, str4, str11, str5, str6, str7, str8}), null, m1.c(R.attr.fg_normal, context), m1.c(R.attr.bg_light, context), Double.valueOf(0.3d), null, 146);
    }
}
