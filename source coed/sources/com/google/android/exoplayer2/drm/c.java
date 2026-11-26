package com.google.android.exoplayer2.drm;

import java.io.IOException;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public interface c {

    public static class a extends IOException {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9527a;

        public a(Exception exc, int i10) {
            super(exc);
            this.f9527a = i10;
        }
    }

    void a(d.a aVar);

    void b(d.a aVar);

    UUID c();

    boolean d();

    h5.i e();

    a getError();

    int getState();
}
