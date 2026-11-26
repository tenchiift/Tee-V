package dc;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
@ic.e(c = "kotlin.collections.SlidingWindowKt$windowedIterator$1", f = "SlidingWindow.kt", l = {34, 40, 49, 55, 58}, m = "invokeSuspend")
public final class h0 extends ic.h implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f21738a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Iterator f21739b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21740c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21741d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21742e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public /* synthetic */ Object f21743f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ int f21744g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f21745h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Iterator<Object> f21746i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(int i10, int i11, Iterator it, gc.d dVar) {
        super(2, dVar);
        this.f21744g = i10;
        this.f21745h = i11;
        this.f21746i = it;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        h0 h0Var = new h0(this.f21744g, this.f21745h, this.f21746i, dVar);
        h0Var.f21743f = obj;
        return h0Var;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h0) create((wc.j) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x008a  */
    /* JADX WARN: Code duplicated, block: B:35:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:40:0x00da  */
    /* JADX WARN: Code duplicated, block: B:42:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:44:0x0100  */
    /* JADX WARN: Code duplicated, block: B:46:0x0106  */
    /* JADX WARN: Code duplicated, block: B:48:0x010d  */
    /* JADX WARN: Code duplicated, block: B:51:0x0112  */
    /* JADX WARN: Code duplicated, block: B:52:0x0117  */
    /* JADX WARN: Code duplicated, block: B:62:0x014e  */
    /* JADX WARN: Code duplicated, block: B:64:0x0163  */
    /* JADX WARN: Code duplicated, block: B:66:0x0169  */
    /* JADX WARN: Code duplicated, block: B:70:0x0146 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:0x013e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x0129 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x0127 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x0093 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x0090 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x009c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:0x0084 A[SYNTHETIC] */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10;
        int i11;
        int i12;
        Iterator<Object> it;
        f0 f0Var;
        ArrayList arrayList;
        int i13;
        Iterator<Object> it2;
        int i14;
        Object next;
        int i15;
        Object[] objArr;
        int i16;
        f0 f0Var2;
        Object next2;
        int i17;
        Object[] array;
        wc.j jVar = (wc.j) this.f21743f;
        int i18 = this.f21742e;
        int i19 = this.f21745h;
        int i20 = this.f21744g;
        hc.a aVar = hc.a.f23978a;
        if (i18 == 0) {
            cc.l.a(obj);
            int i21 = i20 <= 1024 ? i20 : 1024;
            i10 = i19 - i20;
            Iterator<Object> it3 = this.f21746i;
            if (i10 >= 0) {
                arrayList = new ArrayList(i21);
                i13 = i21;
                it2 = it3;
                i14 = 0;
                while (it2.hasNext()) {
                    next = it2.next();
                    if (i14 > 0) {
                        i14--;
                    } else {
                        arrayList.add(next);
                        if (arrayList.size() == i20) {
                            this.f21743f = jVar;
                            this.f21738a = arrayList;
                            this.f21739b = it2;
                            this.f21740c = i13;
                            this.f21741d = i10;
                            this.f21742e = 1;
                            jVar.a(arrayList, this);
                            return aVar;
                        }
                    }
                }
                if (!arrayList.isEmpty()) {
                    this.f21743f = null;
                    this.f21738a = null;
                    this.f21739b = null;
                    this.f21740c = i13;
                    this.f21741d = i10;
                    this.f21742e = 2;
                    jVar.a(arrayList, this);
                    return aVar;
                }
            } else {
                f0 f0Var3 = new f0(0, new Object[i21]);
                i11 = i21;
                i12 = i10;
                it = it3;
                f0Var = f0Var3;
                while (true) {
                    i15 = f0Var.f21730b;
                    objArr = f0Var.f21729a;
                    if (it.hasNext()) {
                        i16 = i11;
                        f0Var2 = f0Var;
                        break;
                    }
                    next2 = it.next();
                    if (f0Var.size() != i15) {
                        throw new IllegalStateException("ring buffer is full");
                    }
                    objArr[(f0Var.size() + f0Var.f21731c) % i15] = next2;
                    f0Var.f21732d = f0Var.size() + 1;
                    if (f0Var.size() != i15) {
                        if (f0Var.size() < i20) {
                            ArrayList arrayList2 = new ArrayList(f0Var);
                            this.f21743f = jVar;
                            this.f21738a = f0Var;
                            this.f21739b = it;
                            this.f21740c = i11;
                            this.f21741d = i12;
                            this.f21742e = 3;
                            jVar.a(arrayList2, this);
                            return aVar;
                        }
                        i17 = i15 + (i15 >> 1) + 1;
                        if (i17 > i20) {
                            i17 = i20;
                        }
                        if (f0Var.f21731c == 0) {
                            array = Arrays.copyOf(objArr, i17);
                        } else {
                            array = f0Var.toArray(new Object[i17]);
                        }
                        f0Var = new f0(f0Var.size(), array);
                    }
                }
                if (f0Var2.size() > i19) {
                    ArrayList arrayList3 = new ArrayList(f0Var2);
                    this.f21743f = jVar;
                    this.f21738a = f0Var2;
                    this.f21739b = null;
                    this.f21740c = i16;
                    this.f21741d = i12;
                    this.f21742e = 4;
                    jVar.a(arrayList3, this);
                    return aVar;
                }
                if (!f0Var2.isEmpty()) {
                    this.f21743f = null;
                    this.f21738a = null;
                    this.f21739b = null;
                    this.f21740c = i16;
                    this.f21741d = i12;
                    this.f21742e = 5;
                    jVar.a(f0Var2, this);
                    return aVar;
                }
            }
        } else if (i18 != 1) {
            if (i18 != 2) {
                if (i18 == 3) {
                    i12 = this.f21741d;
                    i11 = this.f21740c;
                    it = this.f21739b;
                    f0Var = (f0) this.f21738a;
                    cc.l.a(obj);
                    f0Var.b(i19);
                    while (true) {
                        i15 = f0Var.f21730b;
                        objArr = f0Var.f21729a;
                        if (it.hasNext()) {
                            i16 = i11;
                            f0Var2 = f0Var;
                            break;
                        }
                        next2 = it.next();
                        if (f0Var.size() != i15) {
                            throw new IllegalStateException("ring buffer is full");
                        }
                        objArr[(f0Var.size() + f0Var.f21731c) % i15] = next2;
                        f0Var.f21732d = f0Var.size() + 1;
                        if (f0Var.size() != i15) {
                            if (f0Var.size() < i20) {
                                ArrayList arrayList4 = new ArrayList(f0Var);
                                this.f21743f = jVar;
                                this.f21738a = f0Var;
                                this.f21739b = it;
                                this.f21740c = i11;
                                this.f21741d = i12;
                                this.f21742e = 3;
                                jVar.a(arrayList4, this);
                                return aVar;
                            }
                            i17 = i15 + (i15 >> 1) + 1;
                            if (i17 > i20) {
                                i17 = i20;
                            }
                            if (f0Var.f21731c == 0) {
                                array = Arrays.copyOf(objArr, i17);
                            } else {
                                array = f0Var.toArray(new Object[i17]);
                            }
                            f0Var = new f0(f0Var.size(), array);
                        }
                    }
                } else if (i18 == 4) {
                    i12 = this.f21741d;
                    i16 = this.f21740c;
                    f0Var2 = (f0) this.f21738a;
                    cc.l.a(obj);
                    f0Var2.b(i19);
                } else {
                    if (i18 != 5) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                }
                if (f0Var2.size() > i19) {
                    ArrayList arrayList5 = new ArrayList(f0Var2);
                    this.f21743f = jVar;
                    this.f21738a = f0Var2;
                    this.f21739b = null;
                    this.f21740c = i16;
                    this.f21741d = i12;
                    this.f21742e = 4;
                    jVar.a(arrayList5, this);
                    return aVar;
                }
                if (!f0Var2.isEmpty()) {
                    this.f21743f = null;
                    this.f21738a = null;
                    this.f21739b = null;
                    this.f21740c = i16;
                    this.f21741d = i12;
                    this.f21742e = 5;
                    jVar.a(f0Var2, this);
                    return aVar;
                }
            }
            cc.l.a(obj);
        } else {
            i14 = this.f21741d;
            i13 = this.f21740c;
            it2 = this.f21739b;
            cc.l.a(obj);
            arrayList = new ArrayList(i20);
            i10 = i14;
            while (it2.hasNext()) {
                next = it2.next();
                if (i14 > 0) {
                    i14--;
                } else {
                    arrayList.add(next);
                    if (arrayList.size() == i20) {
                        this.f21743f = jVar;
                        this.f21738a = arrayList;
                        this.f21739b = it2;
                        this.f21740c = i13;
                        this.f21741d = i10;
                        this.f21742e = 1;
                        jVar.a(arrayList, this);
                        return aVar;
                    }
                }
            }
            if (!arrayList.isEmpty()) {
                this.f21743f = null;
                this.f21738a = null;
                this.f21739b = null;
                this.f21740c = i13;
                this.f21741d = i10;
                this.f21742e = 2;
                jVar.a(arrayList, this);
                return aVar;
            }
        }
        return cc.r.f5602a;
    }
}
