package wd;

import cc.r;
import java.io.IOException;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.m;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.z;
import pc.p;
import vd.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class j extends m implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ w f36318a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ long f36319b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ z f36320c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ c0 f36321d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ z f36322e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ z f36323f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ a0<Long> f36324g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0<Long> f36325h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ a0<Long> f36326i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(w wVar, long j, z zVar, c0 c0Var, z zVar2, z zVar3, a0 a0Var, a0 a0Var2, a0 a0Var3) {
        super(2);
        this.f36318a = wVar;
        this.f36319b = j;
        this.f36320c = zVar;
        this.f36321d = c0Var;
        this.f36322e = zVar2;
        this.f36323f = zVar3;
        this.f36324g = a0Var;
        this.f36325h = a0Var2;
        this.f36326i = a0Var3;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int iIntValue = ((Number) obj).intValue();
        long jLongValue = ((Number) obj2).longValue();
        c0 c0Var = this.f36321d;
        if (iIntValue == 1) {
            w wVar = this.f36318a;
            if (wVar.f27027a) {
                throw new IOException("bad zip: zip64 extra repeated");
            }
            wVar.f27027a = true;
            if (jLongValue < this.f36319b) {
                throw new IOException("bad zip: zip64 extra too short");
            }
            z zVar = this.f36320c;
            long longLe = zVar.f27030a;
            if (longLe == 4294967295L) {
                longLe = c0Var.readLongLe();
            }
            zVar.f27030a = longLe;
            z zVar2 = this.f36322e;
            zVar2.f27030a = zVar2.f27030a == 4294967295L ? c0Var.readLongLe() : 0L;
            z zVar3 = this.f36323f;
            zVar3.f27030a = zVar3.f27030a == 4294967295L ? c0Var.readLongLe() : 0L;
        } else if (iIntValue == 10) {
            if (jLongValue < 4) {
                throw new IOException("bad zip: NTFS extra too short");
            }
            c0Var.skip(4L);
            l.d(c0Var, (int) (jLongValue - 4), new i(this.f36324g, c0Var, this.f36325h, this.f36326i));
        }
        return r.f5602a;
    }
}
