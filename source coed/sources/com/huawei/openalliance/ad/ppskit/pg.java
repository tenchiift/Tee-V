package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class pg extends pc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17256a = "IntegerDataConverter";

    @Override // com.huawei.openalliance.ad.ppskit.pc
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Integer a(String str) {
        String str2;
        try {
            return Integer.valueOf(Integer.parseInt(str));
        } catch (NumberFormatException unused) {
            str2 = "convertStringToData NumberFormatException";
            lw.c(f17256a, str2);
            return 0;
        } catch (Exception unused2) {
            str2 = "convertStringToData Exception";
            lw.c(f17256a, str2);
            return 0;
        }
    }
}
