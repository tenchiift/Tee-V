package pd;

import androidx.lifecycle.s;
import java.net.NetworkInterface;

/* JADX INFO: loaded from: classes3.dex */
public final class n extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ qd.d f30965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ld.h f30966b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(qd.d dVar, ld.h hVar) {
        super(1);
        this.f30965a = dVar;
        this.f30966b = hVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        NetworkInterface networkInterface = (NetworkInterface) obj;
        qd.d dVar = this.f30965a;
        a aVar = a.IP_V4;
        ld.h hVar = this.f30966b;
        try {
            j jVar = new j(dVar, aVar, networkInterface);
            jVar.f30957b = hVar;
            return jVar;
        } catch (IllegalArgumentException unused) {
            s.h();
            return null;
        }
    }
}
