package com.google.android.gms.internal.cast;

import java.util.concurrent.Executor;
import javax.annotation.CheckForNull;

/* JADX INFO: loaded from: classes.dex */
public final class a5 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a5 f10898d = new a5();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @CheckForNull
    public final Runnable f10899a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @CheckForNull
    public final Executor f10900b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @CheckForNull
    public a5 f10901c;

    public a5() {
        this.f10899a = null;
        this.f10900b = null;
    }

    public a5(Runnable runnable, Executor executor) {
        this.f10899a = runnable;
        this.f10900b = executor;
    }
}
