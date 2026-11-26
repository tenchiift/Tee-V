package a1;

import java.io.File;
import java.io.FileOutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r f194a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public File f195b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public FileOutputStream f196c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public FileOutputStream f197d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f198e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ r<Object> f199f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f200g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(r rVar, ic.c cVar) {
        super(cVar);
        this.f199f = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f198e = obj;
        this.f200g |= Integer.MIN_VALUE;
        return this.f199f.j(null, this);
    }
}
