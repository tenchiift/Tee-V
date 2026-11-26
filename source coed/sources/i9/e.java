package i9;

import android.content.Context;
import android.graphics.Typeface;
import android.text.TextPaint;

/* JADX INFO: loaded from: classes.dex */
public final class e extends k7.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Context f24501a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ TextPaint f24502b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ k7.c f24503c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ d f24504d;

    public e(d dVar, Context context, TextPaint textPaint, k7.c cVar) {
        this.f24504d = dVar;
        this.f24501a = context;
        this.f24502b = textPaint;
        this.f24503c = cVar;
    }

    @Override // k7.c
    public final void o(int i10) {
        this.f24503c.o(i10);
    }

    @Override // k7.c
    public final void p(Typeface typeface, boolean z10) {
        this.f24504d.f(this.f24501a, this.f24502b, typeface);
        this.f24503c.p(typeface, z10);
    }
}
