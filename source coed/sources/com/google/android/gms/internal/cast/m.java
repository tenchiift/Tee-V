package com.google.android.gms.internal.cast;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class m implements l7.a, f4.c, OnCompleteListener, o7.o, u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f11075a;

    public /* synthetic */ m(Object obj) {
        this.f11075a = obj;
    }

    @Override // o7.o
    public void a(long j) {
        ((o7.n) this.f11075a).f29714z.setResult(null);
    }

    @Override // f4.c
    public int b(long j, long j10) {
        return b5.r.c(((i4.a) this.f11075a).f24211f, j, true);
    }

    @Override // f4.c
    public boolean c() {
        return true;
    }

    @Override // f4.c
    public int d() {
        return 0;
    }

    @Override // o7.o
    public void e(Object obj, long j, int i10) {
        if (i10 != 0) {
            ((o7.n) this.f11075a).f29714z.setException(new IOException("storing session is timeout"));
        }
    }

    @Override // l7.a
    public void f(Bitmap bitmap) {
        n nVar = (n) this.f11075a;
        if (bitmap != null) {
            View view = nVar.f11085e;
            if (view != null) {
                view.setVisibility(4);
            }
            nVar.f11082b.setVisibility(0);
            nVar.f11082b.setImageBitmap(bitmap);
        }
    }

    @Override // f4.c
    public long g(int i10, long j) {
        return ((i4.a) this.f11075a).f24210e[i10];
    }

    @Override // bc.a
    public Object get() {
        Context context = (Context) ((bc.a) this.f11075a).get();
        List<y3.l.a> list = y3.l.f37073c;
        return new y3.l(context, 4, "com.google.android.datatransport.events");
    }

    @Override // f4.c
    public g4.g h(int i10) {
        i4.a aVar = (i4.a) this.f11075a;
        return new g4.g(null, aVar.f24209d[i10], aVar.f24208c[i10]);
    }

    @Override // f4.c
    public int l(long j) {
        return ((i4.a) this.f11075a).f24207b - 1;
    }

    @Override // f4.c
    public long m(int i10) {
        return ((i4.a) this.f11075a).f24211f[i10];
    }

    @Override // com.google.android.gms.tasks.OnCompleteListener
    public void onComplete(Task task) {
        j7.c.l(((j7.d0) this.f11075a).f25592a, "launchApplication", task);
    }
}
