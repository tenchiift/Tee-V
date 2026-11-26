package y2;

import android.graphics.Bitmap;
import h3.n;

/* JADX INFO: loaded from: classes.dex */
public final class i extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public f f37035a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public n f37036b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public h3.g f37037c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c f37038d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Bitmap f37039e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public /* synthetic */ Object f37040f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ f f37041g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f37042h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(f fVar, ic.c cVar) {
        super(cVar);
        this.f37041g = fVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f37040f = obj;
        this.f37042h |= Integer.MIN_VALUE;
        return f.e(this.f37041g, null, 0, this);
    }
}
