package cd;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class a0 implements d, com.google.android.gms.common.api.internal.l, r6.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f5609a;

    public static final class a<T> implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ e f5610a;

        /* JADX INFO: renamed from: cd.a0$a$a, reason: collision with other inner class name */
        @ic.e(c = "kotlinx.coroutines.flow.FlowKt__TransformKt$filterNotNull$$inlined$unsafeTransform$1$2", f = "Transform.kt", l = {219}, m = "emit")
        public static final class C0056a extends ic.c {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public /* synthetic */ Object f5611a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public int f5612b;

            public C0056a(gc.d dVar) {
                super(dVar);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                this.f5611a = obj;
                this.f5612b |= Integer.MIN_VALUE;
                return a.this.emit(null, this);
            }
        }

        public a(e eVar) {
            this.f5610a = eVar;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        @Override // cd.e
        public final Object emit(T t10, gc.d<? super cc.r> dVar) {
            C0056a c0056a;
            if (dVar instanceof C0056a) {
                c0056a = (C0056a) dVar;
                int i10 = c0056a.f5612b;
                if ((i10 & Integer.MIN_VALUE) != 0) {
                    c0056a.f5612b = i10 - Integer.MIN_VALUE;
                } else {
                    c0056a = new C0056a(dVar);
                }
            } else {
                c0056a = new C0056a(dVar);
            }
            Object obj = c0056a.f5611a;
            int i11 = c0056a.f5612b;
            if (i11 == 0) {
                cc.l.a(obj);
                if (t10 != null) {
                    c0056a.f5612b = 1;
                    Object objEmit = this.f5610a.emit(t10, c0056a);
                    hc.a aVar = hc.a.f23978a;
                    if (objEmit == aVar) {
                        return aVar;
                    }
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
            }
            return cc.r.f5602a;
        }
    }

    public /* synthetic */ a0(Object obj) {
        this.f5609a = obj;
    }

    @Override // r6.d
    public int a(long j) {
        return -1;
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) throws RemoteException {
        i7.c0 c0Var = (i7.c0) this.f5609a;
        o7.h0 h0Var = (o7.h0) obj;
        o7.e eVar = (o7.e) h0Var.v();
        i7.b0 b0Var = c0Var.j;
        Parcel parcelU0 = eVar.U0();
        com.google.android.gms.internal.cast.c0.c(parcelU0, b0Var);
        eVar.u1(parcelU0, 18);
        o7.e eVar2 = (o7.e) h0Var.v();
        eVar2.u1(eVar2.U0(), 17);
        ((TaskCompletionSource) obj2).setResult(null);
    }

    @Override // r6.d
    public List b(long j) {
        return (List) this.f5609a;
    }

    @Override // cd.d
    public Object collect(e eVar, gc.d dVar) {
        Object objCollect = ((d) this.f5609a).collect(new a(eVar), dVar);
        return objCollect == hc.a.f23978a ? objCollect : cc.r.f5602a;
    }

    @Override // r6.d
    public long d(int i10) {
        return 0L;
    }

    @Override // r6.d
    public int e() {
        return 1;
    }
}
