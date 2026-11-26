package j$.util.stream;

import java.util.Arrays;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
public final class b3 extends k2 implements z1 {
    @Override // j$.util.stream.m5, j$.util.stream.j5, java.util.function.DoubleConsumer
    public final /* synthetic */ void accept(double d10) {
        w3.C();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(int i10) {
        w3.J();
        throw null;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ void accept(long j) {
        w3.K();
        throw null;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        int i10 = this.f25169b;
        Object[] objArr = this.f25168a;
        if (i10 >= objArr.length) {
            throw new IllegalStateException(String.format("Accept exceeded fixed size of %d", Integer.valueOf(objArr.length)));
        }
        this.f25169b = i10 + 1;
        objArr[i10] = obj;
    }

    public final /* synthetic */ Consumer andThen(Consumer consumer) {
        return j$.com.android.tools.r8.a.c(this, consumer);
    }

    @Override // j$.util.stream.z1
    public final h2 build() {
        int i10 = this.f25169b;
        Object[] objArr = this.f25168a;
        if (i10 >= objArr.length) {
            return this;
        }
        throw new IllegalStateException(String.format("Current size %d is less than fixed size %d", Integer.valueOf(this.f25169b), Integer.valueOf(objArr.length)));
    }

    @Override // j$.util.stream.m5
    public final void c(long j) {
        Object[] objArr = this.f25168a;
        if (j != objArr.length) {
            throw new IllegalStateException(String.format("Begin size %d is not equal to fixed size %d", Long.valueOf(j), Integer.valueOf(objArr.length)));
        }
        this.f25169b = 0;
    }

    @Override // j$.util.stream.m5
    public final /* synthetic */ boolean e() {
        return false;
    }

    @Override // j$.util.stream.m5
    public final void end() {
        int i10 = this.f25169b;
        Object[] objArr = this.f25168a;
        if (i10 < objArr.length) {
            throw new IllegalStateException(String.format("End size %d is less than fixed size %d", Integer.valueOf(this.f25169b), Integer.valueOf(objArr.length)));
        }
    }

    @Override // j$.util.stream.k2
    public final String toString() {
        Object[] objArr = this.f25168a;
        return String.format("FixedNodeBuilder[%d][%s]", Integer.valueOf(objArr.length - this.f25169b), Arrays.toString(objArr));
    }
}
