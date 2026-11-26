package u4;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import c4.a0;
import c4.c0;
import c4.d0;
import c4.e0;
import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class i extends e0 implements Handler.Callback {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final ArrayList f34671s;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Handler f34672h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h f34673i;
    public final a0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f[] f34674k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f34675l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f34676m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public d f34677n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public d f34678o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public g f34679p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HandlerThread f34680q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f34681r;

    static {
        ArrayList arrayList = new ArrayList();
        f34671s = arrayList;
        try {
            arrayList.add(z4.d.class.asSubclass(f.class));
        } catch (ClassNotFoundException unused) {
        }
        try {
            ArrayList arrayList2 = f34671s;
            Pattern pattern = x4.c.f36679b;
            arrayList2.add(x4.c.class.asSubclass(f.class));
        } catch (ClassNotFoundException unused2) {
        }
        try {
            ArrayList arrayList3 = f34671s;
            int i10 = z4.a.f37342c;
            arrayList3.add(z4.a.class.asSubclass(f.class));
        } catch (ClassNotFoundException unused3) {
        }
        try {
            ArrayList arrayList4 = f34671s;
            Pattern pattern2 = w4.a.f36098b;
            arrayList4.add(w4.a.class.asSubclass(f.class));
        } catch (ClassNotFoundException unused4) {
        }
        try {
            f34671s.add(y4.a.class.asSubclass(f.class));
        } catch (ClassNotFoundException unused5) {
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(d0 d0Var, h hVar, Looper looper, f... fVarArr) {
        super(d0Var);
        this.f34673i = hVar;
        this.f34672h = looper == null ? null : new Handler(looper, this);
        if (fVarArr.length == 0) {
            ArrayList arrayList = f34671s;
            int size = arrayList.size();
            fVarArr = new f[size];
            for (int i10 = 0; i10 < size; i10++) {
                try {
                    fVarArr[i10] = (f) ((Class) arrayList.get(i10)).newInstance();
                } catch (IllegalAccessException e10) {
                    throw new IllegalStateException("Unexpected error creating default parser", e10);
                } catch (InstantiationException e11) {
                    throw new IllegalStateException("Unexpected error creating default parser", e11);
                }
            }
        }
        this.f34674k = fVarArr;
        this.j = new a0();
    }

    @Override // c4.e0, c4.h0
    public final long c() {
        return -3L;
    }

    @Override // c4.h0
    public final boolean h() {
        if (this.f34676m) {
            return this.f34677n == null || t() == Long.MAX_VALUE;
        }
        return false;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message.what != 0) {
            return false;
        }
        this.f34673i.e((List) message.obj);
        return true;
    }

    @Override // c4.h0
    public final boolean i() {
        return true;
    }

    @Override // c4.e0, c4.h0
    public final void k() throws c4.h {
        this.f34677n = null;
        this.f34678o = null;
        this.f34680q.quit();
        this.f34680q = null;
        this.f34679p = null;
        List<b> list = Collections.EMPTY_LIST;
        Handler handler = this.f34672h;
        if (handler != null) {
            handler.obtainMessage(0, list).sendToTarget();
        } else {
            this.f34673i.e(list);
        }
        super.k();
    }

    @Override // c4.e0, c4.h0
    public final void l(int i10, long j, boolean z10) throws c4.h {
        f[] fVarArr;
        super.l(i10, j, z10);
        MediaFormat mediaFormatE = e(i10);
        int i11 = 0;
        while (true) {
            fVarArr = this.f34674k;
            if (i11 >= fVarArr.length) {
                i11 = -1;
                break;
            } else if (fVarArr[i11].a(mediaFormatE.f9386b)) {
                break;
            } else {
                i11++;
            }
        }
        this.f34675l = i11;
        HandlerThread handlerThread = new HandlerThread("textParser");
        this.f34680q = handlerThread;
        handlerThread.start();
        this.f34679p = new g(this.f34680q.getLooper(), fVarArr[this.f34675l]);
    }

    @Override // c4.e0
    public final void q(long j, long j10, boolean z10) throws c4.h {
        boolean z11;
        boolean z12;
        if (this.f34678o == null) {
            try {
                this.f34678o = this.f34679p.b();
            } catch (IOException e10) {
                throw new c4.h(e10);
            }
        }
        if (this.f4793a != 3) {
            return;
        }
        if (this.f34677n != null) {
            long jT = t();
            z11 = false;
            while (jT <= j) {
                this.f34681r++;
                jT = t();
                z11 = true;
            }
        } else {
            z11 = false;
        }
        d dVar = this.f34678o;
        if (dVar != null && dVar.f34659a <= j) {
            this.f34677n = dVar;
            this.f34678o = null;
            this.f34681r = dVar.a(j);
            z11 = true;
        }
        if (z11) {
            List<b> listB = this.f34677n.b(j);
            Handler handler = this.f34672h;
            if (handler != null) {
                handler.obtainMessage(0, listB).sendToTarget();
            } else {
                this.f34673i.e(listB);
            }
        }
        if (this.f34676m || this.f34678o != null) {
            return;
        }
        g gVar = this.f34679p;
        synchronized (gVar) {
            z12 = gVar.f34665d;
        }
        if (z12) {
            return;
        }
        c0 c0VarC = this.f34679p.c();
        c0VarC.a();
        int iP = this.f4765e.p(this.f4766f, j, this.j, c0VarC);
        if (iP == -4) {
            this.f34679p.f34663b.obtainMessage(0, (MediaFormat) this.j.f4745a).sendToTarget();
        } else if (iP == -3) {
            this.f34679p.d();
        } else if (iP == -1) {
            this.f34676m = true;
        }
    }

    @Override // c4.e0
    public final boolean r(MediaFormat mediaFormat) {
        int i10 = 0;
        while (true) {
            f[] fVarArr = this.f34674k;
            if (i10 >= fVarArr.length) {
                i10 = -1;
                break;
            }
            if (fVarArr[i10].a(mediaFormat.f9386b)) {
                break;
            }
            i10++;
        }
        return i10 != -1;
    }

    @Override // c4.e0
    public final void s(long j) {
        this.f34676m = false;
        this.f34677n = null;
        this.f34678o = null;
        List<b> list = Collections.EMPTY_LIST;
        Handler handler = this.f34672h;
        if (handler != null) {
            handler.obtainMessage(0, list).sendToTarget();
        } else {
            this.f34673i.e(list);
        }
        g gVar = this.f34679p;
        if (gVar != null) {
            gVar.a();
        }
    }

    public final long t() {
        int i10 = this.f34681r;
        if (i10 == -1 || i10 >= this.f34677n.f34660b.e()) {
            return Long.MAX_VALUE;
        }
        return this.f34677n.d(this.f34681r);
    }
}
