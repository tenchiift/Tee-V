package com.google.android.exoplayer2.trackselection;

import android.os.SystemClock;
import c7.w;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    public static w.a a(b bVar) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        int length = bVar.length();
        int i10 = 0;
        for (int i11 = 0; i11 < length; i11++) {
            if (bVar.d(i11, jElapsedRealtime)) {
                i10++;
            }
        }
        return new w.a(1, 0, length, i10);
    }
}
