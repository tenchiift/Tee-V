package wd;

import cc.r;
import java.io.IOException;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.m;
import pc.p;
import vd.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class i extends m implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ a0<Long> f36314a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c0 f36315b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a0<Long> f36316c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ a0<Long> f36317d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(a0 a0Var, c0 c0Var, a0 a0Var2, a0 a0Var3) {
        super(2);
        this.f36314a = a0Var;
        this.f36315b = c0Var;
        this.f36316c = a0Var2;
        this.f36317d = a0Var3;
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [T, java.lang.Long] */
    /* JADX WARN: Type inference failed for: r5v7, types: [T, java.lang.Long] */
    /* JADX WARN: Type inference failed for: r5v9, types: [T, java.lang.Long] */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int iIntValue = ((Number) obj).intValue();
        long jLongValue = ((Number) obj2).longValue();
        if (iIntValue == 1) {
            a0<Long> a0Var = this.f36314a;
            if (a0Var.f27018a != 0) {
                throw new IOException("bad zip: NTFS extra attribute tag 0x0001 repeated");
            }
            if (jLongValue != 24) {
                throw new IOException("bad zip: NTFS extra attribute tag 0x0001 size != 24");
            }
            c0 c0Var = this.f36315b;
            a0Var.f27018a = Long.valueOf(c0Var.readLongLe());
            this.f36316c.f27018a = Long.valueOf(c0Var.readLongLe());
            this.f36317d.f27018a = Long.valueOf(c0Var.readLongLe());
        }
        return r.f5602a;
    }
}
