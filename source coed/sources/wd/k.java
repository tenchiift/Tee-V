package wd;

import cc.r;
import java.io.IOException;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.m;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class k extends m implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ vd.g f36327a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0<Integer> f36328b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a0<Integer> f36329c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ a0<Integer> f36330d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(vd.g gVar, a0<Integer> a0Var, a0<Integer> a0Var2, a0<Integer> a0Var3) {
        super(2);
        this.f36327a = gVar;
        this.f36328b = a0Var;
        this.f36329c = a0Var2;
        this.f36330d = a0Var3;
    }

    /* JADX WARN: Type inference failed for: r12v10, types: [T, java.lang.Integer] */
    /* JADX WARN: Type inference failed for: r12v6, types: [T, java.lang.Integer] */
    /* JADX WARN: Type inference failed for: r12v8, types: [T, java.lang.Integer] */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int iIntValue = ((Number) obj).intValue();
        long jLongValue = ((Number) obj2).longValue();
        if (iIntValue == 21589) {
            if (jLongValue < 1) {
                throw new IOException("bad zip: extended timestamp extra too short");
            }
            vd.g gVar = this.f36327a;
            byte b10 = gVar.readByte();
            boolean z10 = (b10 & 1) == 1;
            boolean z11 = (b10 & 2) == 2;
            boolean z12 = (b10 & 4) == 4;
            long j = z10 ? 5L : 1L;
            if (z11) {
                j += 4;
            }
            if (z12) {
                j += 4;
            }
            if (jLongValue < j) {
                throw new IOException("bad zip: extended timestamp extra too short");
            }
            if (z10) {
                this.f36328b.f27018a = Integer.valueOf(gVar.readIntLe());
            }
            if (z11) {
                this.f36329c.f27018a = Integer.valueOf(gVar.readIntLe());
            }
            if (z12) {
                this.f36330d.f27018a = Integer.valueOf(gVar.readIntLe());
            }
        }
        return r.f5602a;
    }
}
