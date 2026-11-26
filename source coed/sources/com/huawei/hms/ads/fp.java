package com.huawei.hms.ads;

/* JADX INFO: loaded from: classes3.dex */
public class fp {
    private static final String Code = "fp";

    public static fo Code(int i10, ka kaVar) {
        ex.V(Code, "create ad mediator: %s", Integer.valueOf(i10));
        return (i10 == 2 || i10 == 3) ? new fr(kaVar) : new fq(kaVar);
    }
}
