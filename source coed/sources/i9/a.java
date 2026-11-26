package i9;

import android.graphics.Typeface;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k7.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Typeface f24481a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final InterfaceC0248a f24482b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f24483c;

    /* JADX INFO: renamed from: i9.a$a, reason: collision with other inner class name */
    public interface InterfaceC0248a {
        void a(Typeface typeface);
    }

    public a(InterfaceC0248a interfaceC0248a, Typeface typeface) {
        this.f24481a = typeface;
        this.f24482b = interfaceC0248a;
    }

    @Override // k7.c
    public final void o(int i10) {
        if (this.f24483c) {
            return;
        }
        this.f24482b.a(this.f24481a);
    }

    @Override // k7.c
    public final void p(Typeface typeface, boolean z10) {
        if (this.f24483c) {
            return;
        }
        this.f24482b.a(typeface);
    }
}
