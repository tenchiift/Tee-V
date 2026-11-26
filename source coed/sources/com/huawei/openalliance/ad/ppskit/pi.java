package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class pi extends pc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17259a = "LongDataConverter";

    @Override // com.huawei.openalliance.ad.ppskit.pc
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Long a(String str) {
        String str2;
        try {
            return Long.valueOf(Long.parseLong(str));
        } catch (NumberFormatException unused) {
            str2 = "convertStringToData NumberFormatException";
            lw.a(f17259a, str2);
            return 0L;
        } catch (Exception unused2) {
            str2 = "convertStringToData Exception";
            lw.a(f17259a, str2);
            return 0L;
        }
    }
}
