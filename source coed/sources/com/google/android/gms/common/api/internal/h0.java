package com.google.android.gms.common.api.internal;

import android.os.SystemClock;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.ConnectionTelemetryConfiguration;
import com.google.android.gms.common.internal.MethodInvocation;
import com.google.android.gms.common.internal.RootTelemetryConfiguration;
import com.google.android.gms.common.internal.zzj;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;

/* JADX INFO: loaded from: classes.dex */
public final class h0 implements OnCompleteListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f10738a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10739b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a<?> f10740c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f10741d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f10742e;

    public h0(e eVar, int i10, a aVar, long j, long j10) {
        this.f10738a = eVar;
        this.f10739b = i10;
        this.f10740c = aVar;
        this.f10741d = j;
        this.f10742e = j10;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0031 A[RETURN] */
    public static ConnectionTelemetryConfiguration a(a0<?> a0Var, t7.a<?> aVar, int i10) {
        zzj zzjVar = aVar.f34313v;
        ConnectionTelemetryConfiguration connectionTelemetryConfiguration = zzjVar == null ? null : zzjVar.f10862d;
        if (connectionTelemetryConfiguration != null && connectionTelemetryConfiguration.f10810b) {
            int[] iArr = connectionTelemetryConfiguration.f10812d;
            int i11 = 0;
            if (iArr == null) {
                int[] iArr2 = connectionTelemetryConfiguration.f10814f;
                if (iArr2 != null) {
                    int length = iArr2.length;
                    while (true) {
                        if (i11 >= length) {
                            break;
                        }
                        if (iArr2[i11] != i10) {
                            i11++;
                        }
                    }
                    if (a0Var.f10690l < connectionTelemetryConfiguration.f10813e) {
                        return connectionTelemetryConfiguration;
                    }
                } else if (a0Var.f10690l < connectionTelemetryConfiguration.f10813e) {
                    return connectionTelemetryConfiguration;
                }
            } else {
                int length2 = iArr.length;
                while (i11 < length2) {
                    if (iArr[i11] != i10) {
                        i11++;
                    } else if (a0Var.f10690l < connectionTelemetryConfiguration.f10813e) {
                        return connectionTelemetryConfiguration;
                    }
                }
            }
        }
        return null;
    }

    @Override // com.google.android.gms.tasks.OnCompleteListener
    public final void onComplete(Task<T> task) {
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        long j;
        long j10;
        int iElapsedRealtime;
        long j11 = this.f10741d;
        e eVar = this.f10738a;
        if (eVar.a()) {
            RootTelemetryConfiguration rootTelemetryConfiguration = t7.h.a().f34348a;
            if (rootTelemetryConfiguration == null || rootTelemetryConfiguration.f10838b) {
                a0 a0Var = (a0) eVar.j.get(this.f10740c);
                if (a0Var != null) {
                    Object obj = a0Var.f10681b;
                    if (obj instanceof t7.a) {
                        t7.a aVar = (t7.a) obj;
                        boolean z10 = j11 > 0;
                        int i15 = aVar.f34309q;
                        if (rootTelemetryConfiguration != null) {
                            z10 &= rootTelemetryConfiguration.f10839c;
                            int i16 = rootTelemetryConfiguration.f10840d;
                            int i17 = rootTelemetryConfiguration.f10841e;
                            i11 = rootTelemetryConfiguration.f10837a;
                            if (aVar.f34313v == null || aVar.c()) {
                                i12 = i17;
                            } else {
                                ConnectionTelemetryConfiguration connectionTelemetryConfigurationA = a(a0Var, aVar, this.f10739b);
                                if (connectionTelemetryConfigurationA == null) {
                                    return;
                                }
                                boolean z11 = connectionTelemetryConfigurationA.f10811c && j11 > 0;
                                i12 = connectionTelemetryConfigurationA.f10813e;
                                z10 = z11;
                            }
                            i10 = i16;
                        } else {
                            i10 = 5000;
                            i11 = 0;
                            i12 = 100;
                        }
                        if (task.isSuccessful()) {
                            i13 = 0;
                            i14 = 0;
                        } else {
                            if (task.isCanceled()) {
                                i13 = 100;
                            } else {
                                Exception exception = task.getException();
                                if (exception instanceof r7.b) {
                                    Status status = ((r7.b) exception).f32102a;
                                    int i18 = status.f10663b;
                                    ConnectionResult connectionResult = status.f10666e;
                                    i14 = connectionResult == null ? -1 : connectionResult.f10645b;
                                    i13 = i18;
                                } else {
                                    i13 = 101;
                                }
                            }
                            i14 = -1;
                        }
                        if (z10) {
                            long jCurrentTimeMillis = System.currentTimeMillis();
                            iElapsedRealtime = (int) (SystemClock.elapsedRealtime() - this.f10742e);
                            j = j11;
                            j10 = jCurrentTimeMillis;
                        } else {
                            j = 0;
                            j10 = 0;
                            iElapsedRealtime = -1;
                        }
                        f8.f fVar = eVar.f10724m;
                        fVar.sendMessage(fVar.obtainMessage(18, new i0(new MethodInvocation(this.f10739b, i13, i14, j, j10, null, null, i15, iElapsedRealtime), i11, i10, i12)));
                    }
                }
            }
        }
    }
}
