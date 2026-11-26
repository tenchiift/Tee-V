package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bs {
    public static int Code(int i10) {
        if (i10 == -1) {
            return br.S;
        }
        if (i10 == 200) {
            return 1000;
        }
        if (i10 == 204) {
            return 1005;
        }
        if (i10 == 496) {
            return br.F;
        }
        if (i10 == 498 || i10 == 804) {
            return 1001;
        }
        if (i10 == 1001) {
            return 1002;
        }
        if (i10 == 1100) {
            return 1005;
        }
        if (i10 == 704) {
            return br.D;
        }
        if (i10 == 705) {
            return br.L;
        }
        if (i10 == 801) {
            return 1004;
        }
        if (i10 == 802) {
            return 1003;
        }
        switch (i10) {
            case 700:
                return 1005;
            case 701:
                return 1004;
            case 702:
                return 1003;
            default:
                switch (i10) {
                    case 900:
                        return 1005;
                    case 901:
                        return 1004;
                    case 902:
                        return 1003;
                    default:
                        return br.f12679a;
                }
        }
    }
}
