package com.google.android.exoplayer2.trackselection;

import b7.f;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import i6.m;
import i6.n;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface b extends f {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final TrackGroup f10092a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int[] f10093b;

        public a(TrackGroup trackGroup, int[] iArr, int i10) {
            this.f10092a = trackGroup;
            this.f10093b = iArr;
        }
    }

    int a();

    boolean c(int i10, long j);

    boolean d(int i10, long j);

    void disable();

    void f(float f10);

    Object g();

    void j(long j, long j10, List list, n[] nVarArr);

    void k();

    int l(long j, List<? extends m> list);

    int n();

    Format o();

    int p();
}
