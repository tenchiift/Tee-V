package j$.util;

import j$.util.function.IntConsumer$CC;
import j$.util.stream.m5;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class j0 implements IntConsumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24974a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Consumer f24975b;

    public /* synthetic */ j0(Consumer consumer, int i10) {
        this.f24974a = i10;
        this.f24975b = consumer;
    }

    @Override // java.util.function.IntConsumer
    public final void accept(int i10) {
        switch (this.f24974a) {
            case 0:
                this.f24975b.accept(Integer.valueOf(i10));
                break;
            default:
                ((m5) this.f24975b).accept(i10);
                break;
        }
    }

    public final /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        switch (this.f24974a) {
            case 0:
                break;
        }
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }
}
