package v4;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import b5.l;
import b5.r;
import c4.a0;
import c4.c0;
import c4.e0;
import com.google.android.exoplayer.MediaFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.TreeSet;
import q4.p;
import u4.h;

/* JADX INFO: loaded from: classes.dex */
public final class e extends e0 implements Handler.Callback {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f35003h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h f35004i;
    public final Handler j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a0 f35005k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c0 f35006l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StringBuilder f35007m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final TreeSet<b> f35008n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f35009o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f35010p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f35011q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public String f35012r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f35013s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public a f35014t;

    public e(p pVar, h hVar, Looper looper) {
        super(pVar);
        this.f35004i = hVar;
        this.j = looper == null ? null : new Handler(looper, this);
        this.f35003h = new d();
        this.f35005k = new a0();
        this.f35006l = new c0(1);
        this.f35007m = new StringBuilder();
        this.f35008n = new TreeSet<>();
    }

    @Override // c4.e0, c4.h0
    public final long c() {
        return -3L;
    }

    @Override // c4.h0
    public final boolean h() {
        return this.f35009o;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message.what != 0) {
            return false;
        }
        String str = (String) message.obj;
        h hVar = this.f35004i;
        if (str == null) {
            hVar.e(Collections.EMPTY_LIST);
            return true;
        }
        hVar.e(Collections.singletonList(new u4.b(str)));
        return true;
    }

    @Override // c4.h0
    public final boolean i() {
        return true;
    }

    @Override // c4.e0
    public final void q(long j, long j10, boolean z10) throws c4.h {
        int length;
        a aVar;
        if (this.f35006l.f4753e != -1) {
            u(j);
        }
        int iP = this.f35009o ? -1 : -3;
        while (true) {
            c0 c0Var = this.f35006l;
            if (c0Var.f4753e != -1 || iP != -3) {
                break;
            }
            iP = this.f4765e.p(this.f4766f, j, this.f35005k, c0Var);
            if (iP == -3) {
                u(j);
            } else if (iP == -1) {
                this.f35009o = true;
            }
        }
        while (true) {
            TreeSet<b> treeSet = this.f35008n;
            if (treeSet.isEmpty() || treeSet.first().f34992a > j) {
                return;
            }
            b bVarPollFirst = treeSet.pollFirst();
            int length2 = bVarPollFirst.f34994c.length;
            if (length2 != 0) {
                boolean z11 = false;
                for (int i10 = 0; i10 < length2; i10++) {
                    f5.a aVar2 = bVarPollFirst.f34994c[i10];
                    int i11 = aVar2.f22699a;
                    StringBuilder sb2 = this.f35007m;
                    if (i11 == 0) {
                        a aVar3 = (a) aVar2;
                        byte b10 = aVar3.f34991c;
                        byte b11 = aVar3.f34990b;
                        boolean z12 = length2 == 1 && b11 >= 16 && b11 <= 31;
                        if (z12 && (aVar = this.f35014t) != null && aVar.f34990b == b11 && aVar.f34991c == b10) {
                            this.f35014t = null;
                        } else {
                            if (z12) {
                                this.f35014t = aVar3;
                            }
                            if ((b11 == 20 || b11 == 28) && b10 >= 32 && b10 <= 47) {
                                if (b10 == 32) {
                                    v(2);
                                } else if (b10 != 41) {
                                    switch (b10) {
                                        case 37:
                                            this.f35011q = 2;
                                            v(1);
                                            break;
                                        case 38:
                                            this.f35011q = 3;
                                            v(1);
                                            break;
                                        case 39:
                                            this.f35011q = 4;
                                            v(1);
                                            break;
                                        default:
                                            int i12 = this.f35010p;
                                            if (i12 != 0) {
                                                if (b10 == 33) {
                                                    if (sb2.length() > 0) {
                                                        sb2.setLength(sb2.length() - 1);
                                                    }
                                                    break;
                                                } else {
                                                    switch (b10) {
                                                        case 44:
                                                            this.f35012r = null;
                                                            if (i12 == 1 || i12 == 3) {
                                                                sb2.setLength(0);
                                                            }
                                                            break;
                                                        case 45:
                                                            int length3 = sb2.length();
                                                            if (length3 > 0 && sb2.charAt(length3 - 1) != '\n') {
                                                                sb2.append('\n');
                                                            }
                                                            break;
                                                        case 46:
                                                            sb2.setLength(0);
                                                            break;
                                                        case 47:
                                                            this.f35012r = t();
                                                            sb2.setLength(0);
                                                            break;
                                                    }
                                                }
                                            }
                                            break;
                                    }
                                } else {
                                    v(3);
                                }
                            } else if (b11 >= 16 && b11 <= 31 && b10 >= 64 && b10 <= 127 && (length = sb2.length()) > 0 && sb2.charAt(length - 1) != '\n') {
                                sb2.append('\n');
                            }
                        }
                        z11 = z12;
                    } else {
                        c cVar = (c) aVar2;
                        if (this.f35010p != 0) {
                            sb2.append(cVar.f34995b);
                        }
                    }
                }
                if (!z11) {
                    this.f35014t = null;
                }
                int i13 = this.f35010p;
                if (i13 == 1 || i13 == 3) {
                    this.f35012r = t();
                }
            }
            if (!bVarPollFirst.f34993b) {
                String str = this.f35012r;
                if (!r.a(this.f35013s, str)) {
                    this.f35013s = str;
                    Handler handler = this.j;
                    if (handler != null) {
                        handler.obtainMessage(0, str).sendToTarget();
                    } else {
                        h hVar = this.f35004i;
                        if (str == null) {
                            hVar.e(Collections.EMPTY_LIST);
                        } else {
                            hVar.e(Collections.singletonList(new u4.b(str)));
                        }
                    }
                }
            }
        }
    }

    @Override // c4.e0
    public final boolean r(MediaFormat mediaFormat) {
        String str = mediaFormat.f9386b;
        this.f35003h.getClass();
        return str.equals("application/eia-608");
    }

    @Override // c4.e0
    public final void s(long j) {
        this.f35009o = false;
        this.f35014t = null;
        this.f35008n.clear();
        c0 c0Var = this.f35006l;
        c0Var.f4753e = -1L;
        c0Var.a();
        this.f35011q = 4;
        v(0);
        if (r.a(this.f35013s, null)) {
            return;
        }
        this.f35013s = null;
        Handler handler = this.j;
        if (handler != null) {
            handler.obtainMessage(0, null).sendToTarget();
        } else {
            this.f35004i.e(Collections.EMPTY_LIST);
        }
    }

    public final String t() {
        StringBuilder sb2 = this.f35007m;
        int length = sb2.length();
        if (length == 0) {
            return null;
        }
        int i10 = length - 1;
        boolean z10 = sb2.charAt(i10) == '\n';
        if (length == 1 && z10) {
            return null;
        }
        if (z10) {
            length = i10;
        }
        if (this.f35010p != 1) {
            return sb2.substring(0, length);
        }
        int iLastIndexOf = length;
        for (int i11 = 0; i11 < this.f35011q && iLastIndexOf != -1; i11++) {
            iLastIndexOf = sb2.lastIndexOf("\n", iLastIndexOf - 1);
        }
        int i12 = iLastIndexOf != -1 ? iLastIndexOf + 1 : 0;
        sb2.delete(0, i12);
        return sb2.substring(0, length - i12);
    }

    public final void u(long j) {
        c0 c0Var = this.f35006l;
        if (c0Var.f4753e > j + 5000000) {
            return;
        }
        d dVar = this.f35003h;
        ArrayList<f5.a> arrayList = dVar.f35002c;
        ArrayList<f5.a> arrayList2 = dVar.f35002c;
        StringBuilder sb2 = dVar.f35001b;
        l lVar = dVar.f35000a;
        b bVar = null;
        if (c0Var.f4751c >= 10) {
            arrayList.clear();
            sb2.setLength(0);
            byte[] bArrArray = c0Var.f4750b.array();
            int length = bArrArray.length;
            lVar.f4519b = bArrArray;
            lVar.f4520c = 0;
            lVar.f4521d = 0;
            lVar.f4522e = length;
            lVar.l(67);
            int i10 = 5;
            int iF = lVar.f(5);
            lVar.l(8);
            int i11 = 0;
            while (i11 < iF) {
                lVar.l(i10);
                if (!lVar.e()) {
                    lVar.l(18);
                } else if (lVar.f(2) != 0) {
                    lVar.l(16);
                } else {
                    lVar.l(1);
                    byte bF = (byte) lVar.f(7);
                    lVar.l(1);
                    byte bF2 = (byte) lVar.f(7);
                    if (bF != 0 || bF2 != 0) {
                        if ((bF == 17 || bF == 25) && (bF2 & 112) == 48) {
                            sb2.append((char) d.f34997e[bF2 & 15]);
                        } else if ((bF == 18 || bF == 26) && (bF2 & 96) == 32) {
                            if (sb2.length() > 0) {
                                arrayList2.add(new c(sb2.toString()));
                                sb2.setLength(0);
                            }
                            arrayList2.add(new a((byte) 20, (byte) 33));
                            sb2.append((char) d.f34998f[bF2 & 31]);
                        } else if ((bF == 19 || bF == 27) && (bF2 & 96) == 32) {
                            if (sb2.length() > 0) {
                                arrayList2.add(new c(sb2.toString()));
                                sb2.setLength(0);
                            }
                            arrayList2.add(new a((byte) 20, (byte) 33));
                            sb2.append((char) d.f34999g[bF2 & 31]);
                        } else if (bF < 32) {
                            if (sb2.length() > 0) {
                                arrayList2.add(new c(sb2.toString()));
                                sb2.setLength(0);
                            }
                            arrayList2.add(new a(bF, bF2));
                        } else {
                            int[] iArr = d.f34996d;
                            sb2.append((char) iArr[(bF & 127) - 32]);
                            if (bF2 >= 32) {
                                sb2.append((char) iArr[(bF2 & 127) - 32]);
                            }
                        }
                    }
                }
                i11++;
                i10 = 5;
            }
            if (sb2.length() > 0) {
                arrayList2.add(new c(sb2.toString()));
                sb2.setLength(0);
            }
            if (!arrayList.isEmpty()) {
                f5.a[] aVarArr = new f5.a[arrayList.size()];
                arrayList.toArray(aVarArr);
                bVar = new b(c0Var.f4753e, (c0Var.f4752d & 134217728) != 0, aVarArr);
            }
        }
        c0Var.f4753e = -1L;
        c0Var.a();
        if (bVar != null) {
            this.f35008n.add(bVar);
        }
    }

    public final void v(int i10) {
        if (this.f35010p == i10) {
            return;
        }
        this.f35010p = i10;
        this.f35007m.setLength(0);
        if (i10 == 1 || i10 == 0) {
            this.f35012r = null;
        }
    }
}
