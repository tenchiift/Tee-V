package ld;

/* JADX INFO: loaded from: classes3.dex */
public final class y extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f27780a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(String str) {
        super(0);
        this.f27780a = str;
    }

    @Override // pc.a
    public final Object invoke() {
        return androidx.appcompat.widget.x.e(new StringBuilder("Invalid description. relatedStateVariable name has unnecessary blanks ["), this.f27780a, ']');
    }
}
