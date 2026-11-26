package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class pd extends pc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17254a = "DoubleDataConverter";

    @Override // com.huawei.openalliance.ad.ppskit.pc
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Double a(String str) {
        String str2;
        Double dValueOf = Double.valueOf(0.0d);
        try {
            return Double.valueOf(Double.parseDouble(str));
        } catch (NumberFormatException unused) {
            str2 = "convertStringToData NumberFormatException";
            lw.c(f17254a, str2);
            return dValueOf;
        } catch (Exception unused2) {
            str2 = "convertStringToData Exception";
            lw.c(f17254a, str2);
            return dValueOf;
        }
    }
}
