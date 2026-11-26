package a1;

import java.io.FileInputStream;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends ic.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public r f162a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public FileInputStream f163b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public /* synthetic */ Object f164c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ r<Object> f165d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f166e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(r rVar, ic.c cVar) {
        super(cVar);
        this.f165d = rVar;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        this.f164c = obj;
        this.f166e |= Integer.MIN_VALUE;
        LinkedHashSet linkedHashSet = r.j;
        return this.f165d.g(this);
    }
}
