package com.google.android.gms.common.api.internal;

import android.os.DeadObjectException;
import android.os.RemoteException;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;

/* JADX INFO: loaded from: classes.dex */
public abstract class s0 extends g0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TaskCompletionSource<T> f10786b;

    public s0(int i10, TaskCompletionSource<T> taskCompletionSource) {
        super(i10);
        this.f10786b = taskCompletionSource;
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final void a(Status status) {
        this.f10786b.trySetException(new r7.b(status));
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final void b(Exception exc) {
        this.f10786b.trySetException(exc);
    }

    @Override // com.google.android.gms.common.api.internal.x0
    public final void c(a0<?> a0Var) throws DeadObjectException {
        try {
            h(a0Var);
        } catch (DeadObjectException e10) {
            a(x0.e(e10));
            throw e10;
        } catch (RemoteException e11) {
            a(x0.e(e11));
        } catch (RuntimeException e12) {
            this.f10786b.trySetException(e12);
        }
    }

    public abstract void h(a0<?> a0Var) throws RemoteException;
}
