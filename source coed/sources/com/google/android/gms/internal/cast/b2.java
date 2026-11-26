package com.google.android.gms.internal.cast;

import android.os.Bundle;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.math.BigInteger;
import java.util.Map;
import org.checkerframework.dataflow.qual.Pure;

/* JADX INFO: loaded from: classes.dex */
public final class b2 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final o7.b f10909d = new o7.b("ApplicationAnalyticsUtils");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f10910e = "20.1.0";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10911a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map<Integer, Integer> f10912b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<Integer, Integer> f10913c;

    public b2(Bundle bundle, String str) {
        this.f10911a = str;
        this.f10912b = q4.a(bundle, "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_ERROR");
        this.f10913c = q4.a(bundle, "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_CHANGE_REASON");
    }

    /* JADX WARN: Code duplicated, block: B:15:0x004f  */
    /* JADX WARN: Code duplicated, block: B:8:0x002d  */
    @Pure
    public final x2 a(a2 a2Var, int i10) {
        int iIntValue;
        int iIntValue2;
        w2 w2VarB = b(a2Var);
        o2 o2VarJ = p2.j(((x2) w2VarB.f11005b).i());
        Map<Integer, Integer> map = this.f10913c;
        if (map != null) {
            Integer numValueOf = Integer.valueOf(i10);
            if (map.containsKey(numValueOf)) {
                Integer num = map.get(numValueOf);
                t7.g.f(num);
                iIntValue = num.intValue();
            } else {
                iIntValue = i10 + 10000;
            }
        } else {
            iIntValue = i10 + 10000;
        }
        o2VarJ.g(iIntValue);
        Map<Integer, Integer> map2 = this.f10912b;
        if (map2 != null) {
            Integer numValueOf2 = Integer.valueOf(i10);
            if (map2.containsKey(numValueOf2)) {
                Integer num2 = map2.get(numValueOf2);
                t7.g.f(num2);
                iIntValue2 = num2.intValue();
            } else {
                iIntValue2 = i10 + 10000;
            }
        } else {
            iIntValue2 = i10 + 10000;
        }
        if (o2VarJ.f11006c) {
            o2VarJ.f();
            o2VarJ.f11006c = false;
        }
        p2.s((p2) o2VarJ.f11005b, iIntValue2);
        w2VarB.g((p2) o2VarJ.d());
        return (x2) w2VarB.d();
    }

    public final w2 b(a2 a2Var) {
        long jLongValue;
        w2 w2VarJ = x2.j();
        long j = a2Var.f10891c;
        if (w2VarJ.f11006c) {
            w2VarJ.f();
            w2VarJ.f11006c = false;
        }
        x2.s((x2) w2VarJ.f11005b, j);
        int i10 = a2Var.f10892d;
        a2Var.f10892d = i10 + 1;
        if (w2VarJ.f11006c) {
            w2VarJ.f();
            w2VarJ.f11006c = false;
        }
        x2.o((x2) w2VarJ.f11005b, i10);
        String str = a2Var.f10890b;
        if (str != null) {
            if (w2VarJ.f11006c) {
                w2VarJ.f();
                w2VarJ.f11006c = false;
            }
            x2.v((x2) w2VarJ.f11005b, str);
        }
        String str2 = a2Var.f10895g;
        if (str2 != null) {
            if (w2VarJ.f11006c) {
                w2VarJ.f();
                w2VarJ.f11006c = false;
            }
            x2.t((x2) w2VarJ.f11005b, str2);
        }
        m2 m2VarI = n2.i();
        if (m2VarI.f11006c) {
            m2VarI.f();
            m2VarI.f11006c = false;
        }
        n2.l((n2) m2VarI.f11005b, f10910e);
        if (m2VarI.f11006c) {
            m2VarI.f();
            m2VarI.f11006c = false;
        }
        n2.k((n2) m2VarI.f11005b, this.f10911a);
        n2 n2Var = (n2) m2VarI.d();
        if (w2VarJ.f11006c) {
            w2VarJ.f();
            w2VarJ.f11006c = false;
        }
        x2.q((x2) w2VarJ.f11005b, n2Var);
        o2 o2VarI = p2.i();
        if (a2Var.f10889a != null) {
            e3 e3VarI = f3.i();
            String str3 = a2Var.f10889a;
            if (e3VarI.f11006c) {
                e3VarI.f();
                e3VarI.f11006c = false;
            }
            f3.k((f3) e3VarI.f11005b, str3);
            f3 f3Var = (f3) e3VarI.d();
            if (o2VarI.f11006c) {
                o2VarI.f();
                o2VarI.f11006c = false;
            }
            p2.o((p2) o2VarI.f11005b, f3Var);
        }
        if (o2VarI.f11006c) {
            o2VarI.f();
            o2VarI.f11006c = false;
        }
        p2.p((p2) o2VarI.f11005b, false);
        String str4 = a2Var.f10893e;
        if (str4 != null) {
            try {
                String strReplace = str4.replace(aw.ky, "");
                jLongValue = new BigInteger(strReplace.substring(0, Math.min(16, strReplace.length())), 16).longValue();
            } catch (NumberFormatException e10) {
                Object[] objArr = {str4};
                o7.b bVar = f10909d;
                Log.w(bVar.f29671a, bVar.d("receiverSessionId %s is not valid for hash", objArr), e10);
                jLongValue = 0;
            }
            if (o2VarI.f11006c) {
                o2VarI.f();
                o2VarI.f11006c = false;
            }
            p2.q((p2) o2VarI.f11005b, jLongValue);
        }
        int i11 = a2Var.f10894f;
        if (o2VarI.f11006c) {
            o2VarI.f();
            o2VarI.f11006c = false;
        }
        p2.t((p2) o2VarI.f11005b, i11);
        if (w2VarJ.f11006c) {
            w2VarJ.f();
            w2VarJ.f11006c = false;
        }
        x2.p((x2) w2VarJ.f11005b, (p2) o2VarI.d());
        return w2VarJ;
    }
}
