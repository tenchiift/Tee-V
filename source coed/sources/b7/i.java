package b7;

import c5.l1;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f4561a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l1[] f4562b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final com.google.android.exoplayer2.trackselection.b[] f4563c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f4564d;

    public i(l1[] l1VarArr, com.google.android.exoplayer2.trackselection.b[] bVarArr, com.google.android.exoplayer2.trackselection.c.a aVar) {
        this.f4562b = l1VarArr;
        this.f4563c = (com.google.android.exoplayer2.trackselection.b[]) bVarArr.clone();
        this.f4564d = aVar;
        this.f4561a = l1VarArr.length;
    }

    public final boolean a(i iVar, int i10) {
        return iVar != null && j0.a(this.f4562b[i10], iVar.f4562b[i10]) && j0.a(this.f4563c[i10], iVar.f4563c[i10]);
    }

    public final boolean b(int i10) {
        return this.f4562b[i10] != null;
    }
}
