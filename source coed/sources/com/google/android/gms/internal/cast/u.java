package com.google.android.gms.internal.cast;

import android.widget.ImageView;
import com.google.android.gms.cast.MediaStatus;

/* JADX INFO: loaded from: classes.dex */
public final class u extends m7.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f11193b;

    public u(ImageView imageView) {
        this.f11193b = imageView;
        imageView.setEnabled(false);
    }

    @Override // m7.a
    public final void b() {
        f();
    }

    @Override // m7.a
    public final void c() {
        this.f11193b.setEnabled(false);
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        f();
    }

    @Override // m7.a
    public final void e() {
        this.f11193b.setEnabled(false);
        this.f28250a = null;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003c  */
    /* JADX WARN: Code duplicated, block: B:18:0x0042  */
    public final void f() {
        k7.d dVar = this.f28250a;
        ImageView imageView = this.f11193b;
        if (dVar != null && dVar.j()) {
            MediaStatus mediaStatusG = dVar.g();
            t7.g.f(mediaStatusG);
            if (!mediaStatusG.h(64L) && mediaStatusG.f10477p == 0) {
                Integer num = mediaStatusG.f10483w.get(mediaStatusG.f10465c);
                if (num != null && num.intValue() < mediaStatusG.f10478q.size() - 1) {
                    if (!dVar.p()) {
                        imageView.setVisibility(0);
                        imageView.setEnabled(true);
                        return;
                    }
                }
            } else if (!dVar.p()) {
                imageView.setVisibility(0);
                imageView.setEnabled(true);
                return;
            }
        }
        imageView.setVisibility(0);
        imageView.setEnabled(false);
    }
}
