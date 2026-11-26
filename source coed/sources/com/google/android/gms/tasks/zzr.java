package com.google.android.gms.tasks;

import java.util.ArrayDeque;
import java.util.Queue;
import javax.annotation.concurrent.GuardedBy;

/* JADX INFO: loaded from: classes.dex */
final class zzr {
    private final Object zza = new Object();

    @GuardedBy("mLock")
    private Queue<zzq<TResult>> zzb;

    @GuardedBy("mLock")
    private boolean zzc;

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public final void zza(zzq<TResult> zzqVar) {
        synchronized (this.zza) {
            try {
                if (this.zzb == 0) {
                    this.zzb = new ArrayDeque();
                }
                this.zzb.add(zzqVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void zzb(Task<TResult> task) {
        zzq zzqVar;
        synchronized (this.zza) {
            if (this.zzb != null && !this.zzc) {
                this.zzc = true;
                while (true) {
                    synchronized (this.zza) {
                        try {
                            zzqVar = (zzq) this.zzb.poll();
                            if (zzqVar == null) {
                                this.zzc = false;
                                return;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                    zzqVar.zzd(task);
                }
            }
        }
    }
}
