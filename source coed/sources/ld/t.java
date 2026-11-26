package ld;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.Serializable;
import java.net.DatagramPacket;
import java.net.MulticastSocket;
import java.util.Arrays;
import java.util.concurrent.FutureTask;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes3.dex */
public final class t extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27726a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27727b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Serializable f27728c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t(int i10, Serializable serializable, Object obj) {
        super(0);
        this.f27726a = i10;
        this.f27727b = obj;
        this.f27728c = serializable;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f27726a) {
            case 0:
                return "illegal notify argument: " + ((String) this.f27727b) + ' ' + ((String) this.f27728c);
            default:
                pd.q qVar = (pd.q) this.f27727b;
                kd.q qVar2 = (kd.q) ((pd.l) this.f27728c).invoke();
                qd.e eVar = qVar.f30974d;
                ReentrantLock reentrantLock = eVar.f31643b;
                reentrantLock.lock();
                try {
                    FutureTask<?> futureTask = eVar.f31642a;
                    boolean z10 = false;
                    if (futureTask != null && !futureTask.isDone()) {
                        if (!eVar.f31645d) {
                            try {
                                eVar.f31644c.awaitNanos(qd.e.f31641f);
                                break;
                            } catch (InterruptedException unused) {
                            }
                        }
                        z10 = eVar.f31645d;
                    }
                    if (z10) {
                        MulticastSocket multicastSocket = qVar.f30972b;
                        if (multicastSocket != null) {
                            new pd.p(qVar, qVar2);
                            try {
                                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                                qVar2.f(byteArrayOutputStream);
                                byte[] byteArray = byteArrayOutputStream.toByteArray();
                                multicastSocket.send(new DatagramPacket(byteArray, byteArray.length, qVar.f30976f.f30936b));
                            } catch (IOException unused2) {
                                androidx.lifecycle.s.x();
                            }
                        }
                        break;
                    } else {
                        Arrays.copyOf(new Object[0], 0);
                    }
                    return cc.r.f5602a;
                } finally {
                    reentrantLock.unlock();
                }
        }
    }
}
