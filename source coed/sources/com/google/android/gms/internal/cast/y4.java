package com.google.android.gms.internal.cast;

import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class y4 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @CheckForNull
    public static final y4 f11236b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @CheckForNull
    public static final y4 f11237c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @CheckForNull
    public final Throwable f11238a;

    static {
        if (k5.f11049d) {
            f11237c = null;
            f11236b = null;
        } else {
            f11237c = new y4(null, false);
            f11236b = new y4(null, true);
        }
    }

    public y4(@CheckForNull Throwable th2, boolean z10) {
        this.f11238a = th2;
    }
}
