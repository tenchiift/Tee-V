package com.huawei.openalliance.ad.ppskit;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;

/* JADX INFO: loaded from: classes3.dex */
public class io {
    public static int a(int i10) {
        if (i10 == 1) {
            return 6999;
        }
        if (i10 == 3) {
            return 2999;
        }
        if (i10 == 12) {
            return 1999;
        }
        if (i10 == 60) {
            return 4999;
        }
        if (i10 == 7) {
            return 3999;
        }
        if (i10 != 8) {
            return 5;
        }
        return Comparator.UNDECIDABLE;
    }
}
