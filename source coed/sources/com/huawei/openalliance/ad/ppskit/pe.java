package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class pe extends pc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17255a = "FloatDataConverter";

    @Override // com.huawei.openalliance.ad.ppskit.pc
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Float a(String str) {
        String str2;
        Float fValueOf = Float.valueOf(0.0f);
        try {
            return Float.valueOf(Float.parseFloat(str));
        } catch (NumberFormatException unused) {
            str2 = "convertStringToData NumberFormatException";
            lw.c(f17255a, str2);
            return fValueOf;
        } catch (Exception unused2) {
            str2 = "convertStringToData Exception";
            lw.c(f17255a, str2);
            return fValueOf;
        }
    }
}
