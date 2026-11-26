package androidx.recyclerview.widget;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w f3891d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s0.d f3888a = new s0.d(30);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<C0037a> f3889b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<C0037a> f3890c = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f3893f = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final q f3892e = new q(this);

    /* JADX INFO: renamed from: androidx.recyclerview.widget.a$a, reason: collision with other inner class name */
    public static final class C0037a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f3894a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f3895b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Object f3896c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f3897d;

        public final boolean equals(Object obj) {
            if (this != obj) {
                if (!(obj instanceof C0037a)) {
                    return false;
                }
                C0037a c0037a = (C0037a) obj;
                int i10 = this.f3894a;
                if (i10 != c0037a.f3894a) {
                    return false;
                }
                if (i10 != 8 || Math.abs(this.f3897d - this.f3895b) != 1 || this.f3897d != c0037a.f3895b || this.f3895b != c0037a.f3897d) {
                    if (this.f3897d != c0037a.f3897d || this.f3895b != c0037a.f3895b) {
                        return false;
                    }
                    Object obj2 = this.f3896c;
                    if (obj2 != null) {
                        if (!obj2.equals(c0037a.f3896c)) {
                            return false;
                        }
                    } else if (c0037a.f3896c != null) {
                        return false;
                    }
                }
            }
            return true;
        }

        public final int hashCode() {
            return (((this.f3894a * 31) + this.f3895b) * 31) + this.f3897d;
        }

        public final String toString() {
            String str;
            StringBuilder sb2 = new StringBuilder();
            sb2.append(Integer.toHexString(System.identityHashCode(this)));
            sb2.append("[");
            int i10 = this.f3894a;
            if (i10 == 1) {
                str = "add";
            } else if (i10 == 2) {
                str = "rm";
            } else if (i10 != 4) {
                str = i10 != 8 ? "??" : "mv";
            } else {
                str = "up";
            }
            sb2.append(str);
            sb2.append(",s:");
            sb2.append(this.f3895b);
            sb2.append("c:");
            sb2.append(this.f3897d);
            sb2.append(",p:");
            sb2.append(this.f3896c);
            sb2.append("]");
            return sb2.toString();
        }
    }

    public a(w wVar) {
        this.f3891d = wVar;
    }

    public final boolean a(int i10) {
        ArrayList<C0037a> arrayList = this.f3890c;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            C0037a c0037a = arrayList.get(i11);
            int i12 = c0037a.f3894a;
            if (i12 != 8) {
                if (i12 == 1) {
                    int i13 = c0037a.f3895b;
                    int i14 = c0037a.f3897d + i13;
                    while (i13 < i14) {
                        if (f(i13, i11 + 1) == i10) {
                            return true;
                        }
                        i13++;
                    }
                } else {
                    continue;
                }
            } else {
                if (f(c0037a.f3897d, i11 + 1) == i10) {
                    return true;
                }
            }
        }
        return false;
    }

    public final void b() {
        ArrayList<C0037a> arrayList = this.f3890c;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.f3891d.a(arrayList.get(i10));
        }
        k(arrayList);
        this.f3893f = 0;
    }

    public final void c() {
        b();
        ArrayList<C0037a> arrayList = this.f3889b;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            C0037a c0037a = arrayList.get(i10);
            int i11 = c0037a.f3894a;
            w wVar = this.f3891d;
            if (i11 == 1) {
                wVar.a(c0037a);
                wVar.c(c0037a.f3895b, c0037a.f3897d);
            } else if (i11 == 2) {
                wVar.a(c0037a);
                int i12 = c0037a.f3895b;
                int i13 = c0037a.f3897d;
                RecyclerView recyclerView = wVar.f4069a;
                recyclerView.U(i12, i13, true);
                recyclerView.f3728l0 = true;
                recyclerView.f3723i0.f3835c += i13;
            } else if (i11 == 4) {
                wVar.a(c0037a);
                wVar.b(c0037a.f3895b, c0037a.f3897d, c0037a.f3896c);
            } else if (i11 == 8) {
                wVar.a(c0037a);
                wVar.d(c0037a.f3895b, c0037a.f3897d);
            }
        }
        k(arrayList);
        this.f3893f = 0;
    }

    public final void d(C0037a c0037a) {
        int i10;
        s0.d dVar;
        int i11 = c0037a.f3894a;
        if (i11 == 1 || i11 == 8) {
            throw new IllegalArgumentException("should not dispatch add or move for pre layout");
        }
        int iL = l(c0037a.f3895b, i11);
        int i12 = c0037a.f3895b;
        int i13 = c0037a.f3894a;
        if (i13 == 2) {
            i10 = 0;
        } else {
            if (i13 != 4) {
                throw new IllegalArgumentException("op should be remove or update." + c0037a);
            }
            i10 = 1;
        }
        int i14 = 1;
        int i15 = 1;
        while (true) {
            int i16 = c0037a.f3897d;
            dVar = this.f3888a;
            if (i14 >= i16) {
                break;
            }
            int iL2 = l((i10 * i14) + c0037a.f3895b, c0037a.f3894a);
            int i17 = c0037a.f3894a;
            if (i17 == 2 ? iL2 != iL : !(i17 == 4 && iL2 == iL + 1)) {
                C0037a c0037aH = h(c0037a.f3896c, i17, iL, i15);
                e(c0037aH, i12);
                c0037aH.f3896c = null;
                dVar.c(c0037aH);
                if (c0037a.f3894a == 4) {
                    i12 += i15;
                }
                iL = iL2;
                i15 = 1;
            } else {
                i15++;
            }
            i14++;
        }
        Object obj = c0037a.f3896c;
        c0037a.f3896c = null;
        dVar.c(c0037a);
        if (i15 > 0) {
            C0037a c0037aH2 = h(obj, c0037a.f3894a, iL, i15);
            e(c0037aH2, i12);
            c0037aH2.f3896c = null;
            dVar.c(c0037aH2);
        }
    }

    public final void e(C0037a c0037a, int i10) {
        w wVar = this.f3891d;
        wVar.a(c0037a);
        int i11 = c0037a.f3894a;
        if (i11 != 2) {
            if (i11 != 4) {
                throw new IllegalArgumentException("only remove and update ops can be dispatched in first pass");
            }
            wVar.b(i10, c0037a.f3897d, c0037a.f3896c);
        } else {
            int i12 = c0037a.f3897d;
            RecyclerView recyclerView = wVar.f4069a;
            recyclerView.U(i10, i12, true);
            recyclerView.f3728l0 = true;
            recyclerView.f3723i0.f3835c += i12;
        }
    }

    public final int f(int i10, int i11) {
        ArrayList<C0037a> arrayList = this.f3890c;
        int size = arrayList.size();
        while (i11 < size) {
            C0037a c0037a = arrayList.get(i11);
            int i12 = c0037a.f3894a;
            if (i12 == 8) {
                int i13 = c0037a.f3895b;
                if (i13 == i10) {
                    i10 = c0037a.f3897d;
                } else {
                    if (i13 < i10) {
                        i10--;
                    }
                    if (c0037a.f3897d <= i10) {
                        i10++;
                    }
                }
            } else {
                int i14 = c0037a.f3895b;
                if (i14 > i10) {
                    continue;
                } else if (i12 == 2) {
                    int i15 = c0037a.f3897d;
                    if (i10 < i14 + i15) {
                        return -1;
                    }
                    i10 -= i15;
                } else if (i12 == 1) {
                    i10 += c0037a.f3897d;
                }
            }
            i11++;
        }
        return i10;
    }

    public final boolean g() {
        return this.f3889b.size() > 0;
    }

    public final C0037a h(Object obj, int i10, int i11, int i12) {
        C0037a c0037a = (C0037a) this.f3888a.a();
        if (c0037a != null) {
            c0037a.f3894a = i10;
            c0037a.f3895b = i11;
            c0037a.f3897d = i12;
            c0037a.f3896c = obj;
            return c0037a;
        }
        C0037a c0037a2 = new C0037a();
        c0037a2.f3894a = i10;
        c0037a2.f3895b = i11;
        c0037a2.f3897d = i12;
        c0037a2.f3896c = obj;
        return c0037a2;
    }

    public final void i(C0037a c0037a) {
        this.f3890c.add(c0037a);
        int i10 = c0037a.f3894a;
        w wVar = this.f3891d;
        if (i10 == 1) {
            wVar.c(c0037a.f3895b, c0037a.f3897d);
            return;
        }
        if (i10 == 2) {
            int i11 = c0037a.f3895b;
            int i12 = c0037a.f3897d;
            RecyclerView recyclerView = wVar.f4069a;
            recyclerView.U(i11, i12, false);
            recyclerView.f3728l0 = true;
            return;
        }
        if (i10 == 4) {
            wVar.b(c0037a.f3895b, c0037a.f3897d, c0037a.f3896c);
        } else if (i10 == 8) {
            wVar.d(c0037a.f3895b, c0037a.f3897d);
        } else {
            throw new IllegalArgumentException("Unknown update op type for " + c0037a);
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x017b  */
    /* JADX WARN: Code duplicated, block: B:105:0x0189  */
    /* JADX WARN: Code duplicated, block: B:106:0x018d  */
    /* JADX WARN: Code duplicated, block: B:199:0x009f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:200:0x0121 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:203:0x0114 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:204:0x0192 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:213:0x0007 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:217:0x0007 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:29:0x006b  */
    /* JADX WARN: Code duplicated, block: B:30:0x0070  */
    /* JADX WARN: Code duplicated, block: B:32:0x0075  */
    /* JADX WARN: Code duplicated, block: B:36:0x008c  */
    /* JADX WARN: Code duplicated, block: B:37:0x0090  */
    /* JADX WARN: Code duplicated, block: B:39:0x009a  */
    /* JADX WARN: Code duplicated, block: B:77:0x0123  */
    /* JADX WARN: Code duplicated, block: B:78:0x0125  */
    /* JADX WARN: Code duplicated, block: B:80:0x012b  */
    /* JADX WARN: Code duplicated, block: B:83:0x0136  */
    /* JADX WARN: Code duplicated, block: B:86:0x0141  */
    /* JADX WARN: Code duplicated, block: B:89:0x014c  */
    /* JADX WARN: Code duplicated, block: B:90:0x0152  */
    /* JADX WARN: Code duplicated, block: B:91:0x0154  */
    /* JADX WARN: Code duplicated, block: B:93:0x015a  */
    /* JADX WARN: Code duplicated, block: B:96:0x0165  */
    /* JADX WARN: Code duplicated, block: B:99:0x0170  */
    public final void j() {
        ArrayList<C0037a> arrayList;
        int i10;
        int i11;
        int i12;
        boolean z10;
        byte b10;
        C0037a c0037aH;
        int i13;
        int i14;
        int i15;
        C0037a c0037aH2;
        boolean z11;
        boolean z12;
        Object obj;
        C0037a c0037a;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        q qVar = this.f3892e;
        qVar.getClass();
        while (true) {
            arrayList = this.f3889b;
            int size = arrayList.size() - 1;
            boolean z13 = false;
            while (true) {
                i10 = 8;
                if (size < 0) {
                    size = -1;
                    break;
                }
                if (arrayList.get(size).f3894a != 8) {
                    z13 = true;
                } else if (z13) {
                    break;
                }
                size--;
            }
            i11 = 2;
            i12 = 4;
            if (size == -1) {
                break;
            }
            int i24 = size + 1;
            a aVar = qVar.f4061a;
            s0.d dVar = aVar.f3888a;
            C0037a c0037a2 = arrayList.get(size);
            C0037a c0037a3 = arrayList.get(i24);
            int i25 = c0037a3.f3894a;
            if (i25 == 1) {
                int i26 = c0037a2.f3897d;
                int i27 = c0037a3.f3895b;
                int i28 = i26 < i27 ? -1 : 0;
                int i29 = c0037a2.f3895b;
                if (i29 < i27) {
                    i28++;
                }
                if (i27 <= i29) {
                    c0037a2.f3895b = i29 + c0037a3.f3897d;
                }
                int i30 = c0037a3.f3895b;
                if (i30 <= i26) {
                    c0037a2.f3897d = i26 + c0037a3.f3897d;
                }
                c0037a3.f3895b = i30 + i28;
                arrayList.set(size, c0037a3);
                arrayList.set(i24, c0037a2);
            } else if (i25 == 2) {
                int i31 = c0037a2.f3895b;
                int i32 = c0037a2.f3897d;
                if (i31 < i32) {
                    z11 = c0037a3.f3895b == i31 && c0037a3.f3897d == i32 - i31;
                    z12 = false;
                } else {
                    z11 = c0037a3.f3895b == i32 + 1 && c0037a3.f3897d == i31 - i32;
                    z12 = true;
                }
                int i33 = c0037a3.f3895b;
                if (i32 < i33) {
                    c0037a3.f3895b = i33 - 1;
                } else {
                    int i34 = c0037a3.f3897d;
                    if (i32 < i33 + i34) {
                        c0037a3.f3897d = i34 - 1;
                        c0037a2.f3894a = 2;
                        c0037a2.f3897d = 1;
                        if (c0037a3.f3897d == 0) {
                            arrayList.remove(i24);
                            c0037a3.f3896c = null;
                            dVar.c(c0037a3);
                        }
                    }
                }
                int i35 = c0037a2.f3895b;
                int i36 = c0037a3.f3895b;
                if (i35 <= i36) {
                    c0037a3.f3895b = i36 + 1;
                } else {
                    int i37 = i36 + c0037a3.f3897d;
                    if (i35 < i37) {
                        obj = null;
                        C0037a c0037aH3 = aVar.h(null, 2, i35 + 1, i37 - i35);
                        c0037a3.f3897d = c0037a2.f3895b - c0037a3.f3895b;
                        c0037a = c0037aH3;
                    }
                    if (z11) {
                        arrayList.set(size, c0037a3);
                        arrayList.remove(i24);
                        c0037a2.f3896c = obj;
                        dVar.c(c0037a2);
                    } else {
                        if (z12) {
                            if (c0037a != null) {
                                i22 = c0037a2.f3895b;
                                if (i22 > c0037a.f3895b) {
                                    c0037a2.f3895b = i22 - c0037a.f3897d;
                                }
                                i23 = c0037a2.f3897d;
                                if (i23 > c0037a.f3895b) {
                                    c0037a2.f3897d = i23 - c0037a.f3897d;
                                }
                            }
                            i20 = c0037a2.f3895b;
                            if (i20 > c0037a3.f3895b) {
                                c0037a2.f3895b = i20 - c0037a3.f3897d;
                            }
                            i21 = c0037a2.f3897d;
                            if (i21 > c0037a3.f3895b) {
                                c0037a2.f3897d = i21 - c0037a3.f3897d;
                            }
                        } else {
                            if (c0037a != null) {
                                i18 = c0037a2.f3895b;
                                if (i18 >= c0037a.f3895b) {
                                    c0037a2.f3895b = i18 - c0037a.f3897d;
                                }
                                i19 = c0037a2.f3897d;
                                if (i19 >= c0037a.f3895b) {
                                    c0037a2.f3897d = i19 - c0037a.f3897d;
                                }
                            }
                            i16 = c0037a2.f3895b;
                            if (i16 >= c0037a3.f3895b) {
                                c0037a2.f3895b = i16 - c0037a3.f3897d;
                            }
                            i17 = c0037a2.f3897d;
                            if (i17 >= c0037a3.f3895b) {
                                c0037a2.f3897d = i17 - c0037a3.f3897d;
                            }
                        }
                        arrayList.set(size, c0037a3);
                        if (c0037a2.f3895b != c0037a2.f3897d) {
                            arrayList.set(i24, c0037a2);
                        } else {
                            arrayList.remove(i24);
                        }
                        if (c0037a != null) {
                            arrayList.add(size, c0037a);
                        }
                    }
                }
                obj = null;
                c0037a = null;
                if (z11) {
                    arrayList.set(size, c0037a3);
                    arrayList.remove(i24);
                    c0037a2.f3896c = obj;
                    dVar.c(c0037a2);
                } else {
                    if (z12) {
                        if (c0037a != null) {
                            i22 = c0037a2.f3895b;
                            if (i22 > c0037a.f3895b) {
                                c0037a2.f3895b = i22 - c0037a.f3897d;
                            }
                            i23 = c0037a2.f3897d;
                            if (i23 > c0037a.f3895b) {
                                c0037a2.f3897d = i23 - c0037a.f3897d;
                            }
                        }
                        i20 = c0037a2.f3895b;
                        if (i20 > c0037a3.f3895b) {
                            c0037a2.f3895b = i20 - c0037a3.f3897d;
                        }
                        i21 = c0037a2.f3897d;
                        if (i21 > c0037a3.f3895b) {
                            c0037a2.f3897d = i21 - c0037a3.f3897d;
                        }
                    } else {
                        if (c0037a != null) {
                            i18 = c0037a2.f3895b;
                            if (i18 >= c0037a.f3895b) {
                                c0037a2.f3895b = i18 - c0037a.f3897d;
                            }
                            i19 = c0037a2.f3897d;
                            if (i19 >= c0037a.f3895b) {
                                c0037a2.f3897d = i19 - c0037a.f3897d;
                            }
                        }
                        i16 = c0037a2.f3895b;
                        if (i16 >= c0037a3.f3895b) {
                            c0037a2.f3895b = i16 - c0037a3.f3897d;
                        }
                        i17 = c0037a2.f3897d;
                        if (i17 >= c0037a3.f3895b) {
                            c0037a2.f3897d = i17 - c0037a3.f3897d;
                        }
                    }
                    arrayList.set(size, c0037a3);
                    if (c0037a2.f3895b != c0037a2.f3897d) {
                        arrayList.set(i24, c0037a2);
                    } else {
                        arrayList.remove(i24);
                    }
                    if (c0037a != null) {
                        arrayList.add(size, c0037a);
                    }
                }
            } else if (i25 == 4) {
                int i38 = c0037a2.f3897d;
                int i39 = c0037a3.f3895b;
                if (i38 < i39) {
                    c0037a3.f3895b = i39 - 1;
                } else {
                    int i40 = c0037a3.f3897d;
                    if (i38 < i39 + i40) {
                        c0037a3.f3897d = i40 - 1;
                        c0037aH = aVar.h(c0037a3.f3896c, 4, c0037a2.f3895b, 1);
                    }
                    i13 = c0037a2.f3895b;
                    i14 = c0037a3.f3895b;
                    if (i13 <= i14) {
                        c0037a3.f3895b = i14 + 1;
                    } else {
                        i15 = i14 + c0037a3.f3897d;
                        if (i13 < i15) {
                            int i41 = i15 - i13;
                            c0037aH2 = aVar.h(c0037a3.f3896c, 4, i13 + 1, i41);
                            c0037a3.f3897d -= i41;
                        }
                        arrayList.set(i24, c0037a2);
                        if (c0037a3.f3897d > 0) {
                            arrayList.set(size, c0037a3);
                        } else {
                            arrayList.remove(size);
                            c0037a3.f3896c = null;
                            dVar.c(c0037a3);
                        }
                        if (c0037aH != null) {
                            arrayList.add(size, c0037aH);
                        }
                        if (c0037aH2 != null) {
                            arrayList.add(size, c0037aH2);
                        }
                    }
                    c0037aH2 = null;
                    arrayList.set(i24, c0037a2);
                    if (c0037a3.f3897d > 0) {
                        arrayList.set(size, c0037a3);
                    } else {
                        arrayList.remove(size);
                        c0037a3.f3896c = null;
                        dVar.c(c0037a3);
                    }
                    if (c0037aH != null) {
                        arrayList.add(size, c0037aH);
                    }
                    if (c0037aH2 != null) {
                        arrayList.add(size, c0037aH2);
                    }
                }
                c0037aH = null;
                i13 = c0037a2.f3895b;
                i14 = c0037a3.f3895b;
                if (i13 <= i14) {
                    c0037a3.f3895b = i14 + 1;
                } else {
                    i15 = i14 + c0037a3.f3897d;
                    if (i13 < i15) {
                        int i42 = i15 - i13;
                        c0037aH2 = aVar.h(c0037a3.f3896c, 4, i13 + 1, i42);
                        c0037a3.f3897d -= i42;
                    }
                    arrayList.set(i24, c0037a2);
                    if (c0037a3.f3897d > 0) {
                        arrayList.set(size, c0037a3);
                    } else {
                        arrayList.remove(size);
                        c0037a3.f3896c = null;
                        dVar.c(c0037a3);
                    }
                    if (c0037aH != null) {
                        arrayList.add(size, c0037aH);
                    }
                    if (c0037aH2 != null) {
                        arrayList.add(size, c0037aH2);
                    }
                }
                c0037aH2 = null;
                arrayList.set(i24, c0037a2);
                if (c0037a3.f3897d > 0) {
                    arrayList.set(size, c0037a3);
                } else {
                    arrayList.remove(size);
                    c0037a3.f3896c = null;
                    dVar.c(c0037a3);
                }
                if (c0037aH != null) {
                    arrayList.add(size, c0037aH);
                }
                if (c0037aH2 != null) {
                    arrayList.add(size, c0037aH2);
                }
            }
        }
        int size2 = arrayList.size();
        int i43 = 0;
        while (i43 < size2) {
            C0037a c0037aH4 = arrayList.get(i43);
            int i44 = c0037aH4.f3894a;
            if (i44 != 1) {
                s0.d dVar2 = this.f3888a;
                w wVar = this.f3891d;
                if (i44 == i11) {
                    int i45 = c0037aH4.f3895b;
                    int i46 = c0037aH4.f3897d + i45;
                    int i47 = i45;
                    int i48 = 0;
                    byte b11 = -1;
                    while (i47 < i46) {
                        RecyclerView recyclerView = wVar.f4069a;
                        RecyclerView.d0 d0VarJ = recyclerView.J(i47, true);
                        if (d0VarJ == null) {
                            d0VarJ = null;
                        } else {
                            if (recyclerView.f3716f.f3923c.contains(d0VarJ.itemView)) {
                                boolean z14 = RecyclerView.E0;
                                d0VarJ = null;
                            }
                        }
                        if (d0VarJ != null || a(i47)) {
                            if (b11 == 0) {
                                d(h(null, 2, i45, i48));
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            b10 = 1;
                        } else {
                            if (b11 == 1) {
                                i(h(null, 2, i45, i48));
                                z10 = true;
                            } else {
                                z10 = false;
                            }
                            b10 = 0;
                        }
                        if (z10) {
                            i47 -= i48;
                            i46 -= i48;
                            i48 = 1;
                        } else {
                            i48++;
                        }
                        i47++;
                        b11 = b10;
                    }
                    if (i48 != c0037aH4.f3897d) {
                        c0037aH4.f3896c = null;
                        dVar2.c(c0037aH4);
                        c0037aH4 = h(null, 2, i45, i48);
                    }
                    if (b11 == 0) {
                        d(c0037aH4);
                    } else {
                        i(c0037aH4);
                    }
                } else if (i44 == i12) {
                    int i49 = c0037aH4.f3895b;
                    int i50 = c0037aH4.f3897d + i49;
                    int i51 = i49;
                    byte b12 = -1;
                    int i52 = 0;
                    while (i49 < i50) {
                        RecyclerView recyclerView2 = wVar.f4069a;
                        RecyclerView.d0 d0VarJ2 = recyclerView2.J(i49, true);
                        if (d0VarJ2 == null) {
                            d0VarJ2 = null;
                        } else {
                            if (recyclerView2.f3716f.f3923c.contains(d0VarJ2.itemView)) {
                                boolean z15 = RecyclerView.E0;
                                d0VarJ2 = null;
                            }
                        }
                        if (d0VarJ2 != null || a(i49)) {
                            if (b12 == 0) {
                                d(h(c0037aH4.f3896c, 4, i51, i52));
                                i51 = i49;
                                i52 = 0;
                            }
                            b12 = 1;
                        } else {
                            if (b12 == 1) {
                                i(h(c0037aH4.f3896c, 4, i51, i52));
                                i51 = i49;
                                i52 = 0;
                            }
                            b12 = 0;
                        }
                        i52++;
                        i49++;
                    }
                    if (i52 != c0037aH4.f3897d) {
                        Object obj2 = c0037aH4.f3896c;
                        c0037aH4.f3896c = null;
                        dVar2.c(c0037aH4);
                        c0037aH4 = h(obj2, 4, i51, i52);
                    }
                    if (b12 == 0) {
                        d(c0037aH4);
                    } else {
                        i(c0037aH4);
                    }
                } else if (i44 == i10) {
                    i(c0037aH4);
                }
            } else {
                i(c0037aH4);
            }
            i43++;
            i11 = 2;
            i10 = 8;
            i12 = 4;
        }
        arrayList.clear();
    }

    public final void k(ArrayList arrayList) {
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            C0037a c0037a = (C0037a) arrayList.get(i10);
            c0037a.f3896c = null;
            this.f3888a.c(c0037a);
        }
        arrayList.clear();
    }

    public final int l(int i10, int i11) {
        int i12;
        int i13;
        ArrayList<C0037a> arrayList = this.f3890c;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            C0037a c0037a = arrayList.get(size);
            int i14 = c0037a.f3894a;
            if (i14 == 8) {
                int i15 = c0037a.f3895b;
                int i16 = c0037a.f3897d;
                if (i15 < i16) {
                    i13 = i15;
                    i12 = i16;
                } else {
                    i12 = i15;
                    i13 = i16;
                }
                if (i10 < i13 || i10 > i12) {
                    if (i10 < i15) {
                        if (i11 == 1) {
                            c0037a.f3895b = i15 + 1;
                            c0037a.f3897d = i16 + 1;
                        } else if (i11 == 2) {
                            c0037a.f3895b = i15 - 1;
                            c0037a.f3897d = i16 - 1;
                        }
                    }
                } else if (i13 == i15) {
                    if (i11 == 1) {
                        c0037a.f3897d = i16 + 1;
                    } else if (i11 == 2) {
                        c0037a.f3897d = i16 - 1;
                    }
                    i10++;
                } else {
                    if (i11 == 1) {
                        c0037a.f3895b = i15 + 1;
                    } else if (i11 == 2) {
                        c0037a.f3895b = i15 - 1;
                    }
                    i10--;
                }
            } else {
                int i17 = c0037a.f3895b;
                if (i17 <= i10) {
                    if (i14 == 1) {
                        i10 -= c0037a.f3897d;
                    } else if (i14 == 2) {
                        i10 += c0037a.f3897d;
                    }
                } else if (i11 == 1) {
                    c0037a.f3895b = i17 + 1;
                } else if (i11 == 2) {
                    c0037a.f3895b = i17 - 1;
                }
            }
        }
        for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
            C0037a c0037a2 = arrayList.get(size2);
            int i18 = c0037a2.f3894a;
            s0.d dVar = this.f3888a;
            if (i18 == 8) {
                int i19 = c0037a2.f3897d;
                if (i19 == c0037a2.f3895b || i19 < 0) {
                    arrayList.remove(size2);
                    c0037a2.f3896c = null;
                    dVar.c(c0037a2);
                }
            } else if (c0037a2.f3897d <= 0) {
                arrayList.remove(size2);
                c0037a2.f3896c = null;
                dVar.c(c0037a2);
            }
        }
        return i10;
    }
}
