package j$.util;

import j$.util.stream.m5;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f0 implements DoubleConsumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24938a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Consumer f24939b;

    public /* synthetic */ f0(Consumer consumer, int i10) {
        this.f24938a = i10;
        this.f24939b = consumer;
    }

    @Override // java.util.function.DoubleConsumer
    public final void accept(double d10) {
        switch (this.f24938a) {
            case 0:
                this.f24939b.accept(Double.valueOf(d10));
                break;
            default:
                ((m5) this.f24939b).accept(d10);
                break;
        }
    }

    public final /* synthetic */ DoubleConsumer andThen(DoubleConsumer doubleConsumer) {
        switch (this.f24938a) {
            case 0:
                break;
        }
        return j$.com.android.tools.r8.a.d(this, doubleConsumer);
    }
}
