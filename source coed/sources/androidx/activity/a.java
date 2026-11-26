package androidx.activity;

import cc.r;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes.dex */
public final class a extends m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ComponentActivity f1250a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(ComponentActivity componentActivity) {
        super(0);
        this.f1250a = componentActivity;
    }

    @Override // pc.a
    public final Object invoke() {
        this.f1250a.reportFullyDrawn();
        return r.f5602a;
    }
}
