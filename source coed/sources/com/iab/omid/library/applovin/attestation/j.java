package com.iab.omid.library.applovin.attestation;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;

/* JADX INFO: loaded from: classes3.dex */
public class j implements k {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static volatile j f20941d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private volatile Boolean f20942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private volatile Boolean f20943b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f20944c;

    private j(Context context) {
        this.f20944c = context;
        c();
    }

    public static j a(Context context) {
        if (f20941d == null) {
            synchronized (j.class) {
                try {
                    if (f20941d == null) {
                        f20941d = new j(context);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return f20941d;
    }

    @Override // com.iab.omid.library.applovin.attestation.k
    public boolean a() {
        return c();
    }

    public boolean b() {
        boolean zHasSystemFeature;
        if (this.f20943b != null) {
            return this.f20943b.booleanValue();
        }
        synchronized (this) {
            try {
                if (this.f20943b == null) {
                    if (c()) {
                        try {
                            PackageManager packageManager = this.f20944c.getPackageManager();
                            if (packageManager == null) {
                                com.iab.omid.library.applovin.utils.d.b("PackageManager is null when checking attestation capability");
                                this.f20943b = Boolean.FALSE;
                            } else {
                                zHasSystemFeature = packageManager.hasSystemFeature("com.amazon.privacypass");
                                this.f20943b = Boolean.valueOf(zHasSystemFeature);
                            }
                        } catch (SecurityException e10) {
                            com.iab.omid.library.applovin.utils.d.a("Security exception when checking attestation capability", e10);
                            this.f20943b = Boolean.FALSE;
                            return false;
                        } catch (Exception e11) {
                            com.iab.omid.library.applovin.utils.d.a("Unexpected error when checking attestation capability", e11);
                            this.f20943b = Boolean.FALSE;
                            return false;
                        }
                    } else {
                        this.f20943b = Boolean.FALSE;
                    }
                    return false;
                }
                zHasSystemFeature = this.f20943b.booleanValue();
                return zHasSystemFeature;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public boolean c() {
        boolean zBooleanValue;
        int i10;
        if (this.f20942a != null) {
            return this.f20942a.booleanValue();
        }
        synchronized (this) {
            try {
                if (this.f20942a != null) {
                    zBooleanValue = this.f20942a.booleanValue();
                } else {
                    zBooleanValue = this.f20944c != null && Build.MANUFACTURER.equalsIgnoreCase("Amazon") && Build.MODEL.toLowerCase().startsWith("aft") && (i10 = Build.VERSION.SDK_INT) >= 25 && i10 <= 30;
                    this.f20942a = Boolean.valueOf(zBooleanValue);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return zBooleanValue;
    }
}
