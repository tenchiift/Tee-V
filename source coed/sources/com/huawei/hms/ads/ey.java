package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public class ey {
    private static final String Code = "HiAdSDKLog";
    private static final int I = 10;
    private static final String V = "HiAdSDK.";
    private static fc Z = fd.Code();
    private String C;
    private int B = 4;
    private boolean S = false;

    private fe I(int i10, String str, String str2) {
        fe feVar = new fe(this.C, i10, str);
        feVar.Code(str2);
        return feVar;
    }

    public fc Code() {
        return Z;
    }

    public void Code(int i10, String str, String str2) {
        this.B = i10;
        this.C = str2;
        Z.Code(str, Code);
        this.S = true;
    }

    public void Code(int i10, String str, String str2, Throwable th2) {
        if (th2 != null) {
            Code(i10);
        }
    }

    public void Code(int i10, String str, Throwable th2) {
        if (th2 != null) {
            Code(i10);
        }
    }

    public void Code(String str, String str2) {
        Z.Code(I(4, str, str2), 4, str);
    }

    public boolean Code(int i10) {
        return this.S && i10 >= this.B;
    }

    public void V(int i10, String str, String str2) {
        if (Code(i10)) {
            String strE = androidx.appcompat.widget.y.e(V, str);
            Z.Code(I(i10, strE, str2), i10, strE);
        }
    }
}
