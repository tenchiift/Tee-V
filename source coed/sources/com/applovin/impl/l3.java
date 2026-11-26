package com.applovin.impl;

import com.applovin.mediation.MaxAdFormat;
import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public class l3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f7080a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final MaxAdFormat f7081b;

    public l3(String str, MaxAdFormat maxAdFormat) {
        this.f7080a = str;
        this.f7081b = maxAdFormat;
    }

    public static l3 a(String str) {
        String[] strArrSplit = str.split(aw.ky);
        return new l3(strArrSplit[0], MaxAdFormat.formatFromString(strArrSplit[1]));
    }

    public MaxAdFormat a() {
        return this.f7081b;
    }

    public boolean a(Object obj) {
        return obj instanceof l3;
    }

    public String b() {
        return this.f7080a;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof l3)) {
            return false;
        }
        l3 l3Var = (l3) obj;
        if (!l3Var.a(this)) {
            return false;
        }
        String strB = b();
        String strB2 = l3Var.b();
        if (strB != null ? !strB.equals(strB2) : strB2 != null) {
            return false;
        }
        MaxAdFormat maxAdFormatA = a();
        MaxAdFormat maxAdFormatA2 = l3Var.a();
        return maxAdFormatA != null ? maxAdFormatA.equals(maxAdFormatA2) : maxAdFormatA2 == null;
    }

    public int hashCode() {
        String strB = b();
        int iHashCode = strB == null ? 43 : strB.hashCode();
        MaxAdFormat maxAdFormatA = a();
        return ((iHashCode + 59) * 59) + (maxAdFormatA != null ? maxAdFormatA.hashCode() : 43);
    }

    public String toString() {
        return this.f7080a + aw.ky + this.f7081b.getLabel();
    }
}
