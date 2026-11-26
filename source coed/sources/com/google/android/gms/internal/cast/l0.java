package com.google.android.gms.internal.cast;

import com.google.android.gms.cast.framework.media.CastMediaOptions;
import java.io.Serializable;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class l0 implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CastMediaOptions f11059a;

    public l0(CastMediaOptions castMediaOptions) {
        this.f11059a = castMediaOptions;
    }

    public final boolean equals(@CheckForNull Object obj) {
        if (obj instanceof l0) {
            return this.f11059a.equals(((l0) obj).f11059a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f11059a.hashCode() + 1502476572;
    }

    public final String toString() {
        String string = this.f11059a.toString();
        return androidx.appcompat.app.q.c(new StringBuilder(string.length() + 13), "Optional.of(", string, ")");
    }
}
