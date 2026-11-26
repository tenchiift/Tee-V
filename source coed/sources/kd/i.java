package kd;

import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public final class i extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ IOException f26459a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(IOException iOException) {
        super(0);
        this.f26459a = iOException;
    }

    @Override // pc.a
    public final Object invoke() {
        return "retry:\n" + this.f26459a.getMessage();
    }
}
