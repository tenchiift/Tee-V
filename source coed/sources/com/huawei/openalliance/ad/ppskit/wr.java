package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.EventRecord;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class wr implements uu.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20115a = "clickInfoFormatStrategy";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20116b = "__HW_SLD__";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f20117c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f20118d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f20119e = 2;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f20120f = 3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f20121g = "3";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f20122h = "__HW_DENSITY__";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f20123i = "__HW_W__";
    private static final String j = "__HW_H__";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f20124k = "__HW_DOWN_X__";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f20125l = "__HW_DOWN_Y__";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f20126m = "__HW_UP_X__";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f20127n = "__HW_UP_Y__";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private EventRecord f20128o;

    public wr(EventRecord eventRecord) {
        this.f20128o = eventRecord;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:39:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:42:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:43:0x00f3  */
    @Override // com.huawei.openalliance.ad.ppskit.uu.a
    public String a(String str) {
        EventRecord eventRecord;
        String strValueOf;
        String str2;
        String strReplace;
        String strAa;
        if (TextUtils.isEmpty(str) || (eventRecord = this.f20128o) == null) {
            lw.a(f20115a, "invalid para");
            return str;
        }
        if (!"click".equals(eventRecord.i())) {
            lw.a(f20115a, "event type not match click, is %s", this.f20128o.i());
            return str;
        }
        lw.a(f20115a, "sld = %s", Integer.valueOf(this.f20128o.ah()));
        int iAh = this.f20128o.ah();
        if (iAh != 0) {
            if (iAh == 1 || iAh == 2 || iAh == 3) {
            }
            if (this.f20128o.ai() < 0.0f) {
                strValueOf = f20122h;
            } else {
                strValueOf = String.valueOf(this.f20128o.ai());
            }
            String strReplace2 = str.replace(f20122h, strValueOf);
            if (this.f20128o.ah() == -111111) {
                str2 = f20116b;
            } else {
                str2 = "3";
            }
            strReplace = strReplace2.replace(f20116b, str2);
            strAa = this.f20128o.aa();
            if (strAa == null && strAa.trim().length() > 2) {
                String[] strArrSplit = strAa.trim().split("\\*");
                return (strArrSplit.length != 2 || de.g(strArrSplit[0]) == null || de.g(strArrSplit[1]) == null) ? strReplace : strReplace.replace(f20123i, de.g(strArrSplit[0]).toString()).replace(j, de.g(strArrSplit[1]).toString());
            }
        }
        str = str.replace(f20124k, this.f20128o.Y() < 0 ? f20124k : String.valueOf(this.f20128o.Y())).replace(f20125l, this.f20128o.Z() < 0 ? f20125l : String.valueOf(this.f20128o.Z())).replace(f20126m, this.f20128o.aj() < 0 ? f20126m : String.valueOf(this.f20128o.aj())).replace(f20127n, this.f20128o.ak() < 0 ? f20127n : String.valueOf(this.f20128o.ak()));
        str = str.replace(f20116b, String.valueOf(this.f20128o.ah()));
        if (this.f20128o.ai() < 0.0f) {
            strValueOf = f20122h;
        } else {
            strValueOf = String.valueOf(this.f20128o.ai());
        }
        String strReplace3 = str.replace(f20122h, strValueOf);
        if (this.f20128o.ah() == -111111) {
            str2 = f20116b;
        } else {
            str2 = "3";
        }
        strReplace = strReplace3.replace(f20116b, str2);
        strAa = this.f20128o.aa();
        return strAa == null ? strReplace : strReplace;
    }
}
