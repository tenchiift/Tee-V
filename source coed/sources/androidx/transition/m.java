package androidx.transition;

import android.animation.TimeInterpolator;
import android.util.AndroidRuntimeException;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class m extends g {
    public int F;
    public ArrayList<g> D = new ArrayList<>();
    public boolean E = true;
    public boolean G = false;
    public int H = 0;

    public class a extends k {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ g f4156a;

        public a(g gVar) {
            this.f4156a = gVar;
        }

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void f(g gVar) {
            this.f4156a.B();
            gVar.z(this);
        }
    }

    public class b extends k {
        public b() {
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // androidx.transition.k, androidx.transition.g.f
        public final void g(g gVar) {
            m mVar = m.this;
            mVar.D.remove(gVar);
            if (mVar.t()) {
                return;
            }
            mVar.w(mVar, g.InterfaceC0040g.U8, false);
            mVar.f4131s = true;
            mVar.w(mVar, g.InterfaceC0040g.T8, false);
        }
    }

    public static class c extends k {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public m f4158a;

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void e(g gVar) {
            m mVar = this.f4158a;
            if (mVar.G) {
                return;
            }
            mVar.J();
            mVar.G = true;
        }

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void f(g gVar) {
            m mVar = this.f4158a;
            int i10 = mVar.F - 1;
            mVar.F = i10;
            if (i10 == 0) {
                mVar.G = false;
                mVar.m();
            }
            gVar.z(this);
        }
    }

    @Override // androidx.transition.g
    public final void A(View view) {
        super.A(view);
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).A(view);
        }
    }

    @Override // androidx.transition.g
    public final void B() {
        if (this.D.isEmpty()) {
            J();
            m();
            return;
        }
        c cVar = new c();
        cVar.f4158a = this;
        ArrayList<g> arrayList = this.D;
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            g gVar = arrayList.get(i11);
            i11++;
            gVar.a(cVar);
        }
        this.F = this.D.size();
        if (this.E) {
            ArrayList<g> arrayList2 = this.D;
            int size2 = arrayList2.size();
            while (i10 < size2) {
                g gVar2 = arrayList2.get(i10);
                i10++;
                gVar2.B();
            }
            return;
        }
        for (int i12 = 1; i12 < this.D.size(); i12++) {
            this.D.get(i12 - 1).a(new a(this.D.get(i12)));
        }
        g gVar3 = this.D.get(0);
        if (gVar3 != null) {
            gVar3.B();
        }
    }

    /* JADX WARN: Code duplicated, block: B:55:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:63:0x00da  */
    /* JADX WARN: Code duplicated, block: B:74:? A[RETURN, SYNTHETIC] */
    @Override // androidx.transition.g
    public final void C(long j, long j10) {
        long j11;
        long j12 = this.f4135x;
        long j13 = 0;
        if (this.j != null) {
            if (j < 0 && j10 < 0) {
                return;
            }
            if (j > j12 && j10 > j12) {
                return;
            }
        }
        boolean z10 = j < j10;
        if ((j >= 0 && j10 < 0) || (j <= j12 && j10 > j12)) {
            this.f4131s = false;
            w(this, g.InterfaceC0040g.S8, z10);
        }
        if (!this.E) {
            int size = 1;
            while (true) {
                if (size >= this.D.size()) {
                    size = this.D.size();
                    break;
                } else if (this.D.get(size).f4136y > j10) {
                    break;
                } else {
                    size++;
                }
            }
            int i10 = size - 1;
            if (j >= j10) {
                while (true) {
                    if (i10 < this.D.size()) {
                        g gVar = this.D.get(i10);
                        long j14 = gVar.f4136y;
                        j11 = j13;
                        long j15 = j - j14;
                        if (j15 < j11) {
                            break;
                        }
                        gVar.C(j15, j10 - j14);
                        i10++;
                        j13 = j11;
                    }
                }
            } else {
                j11 = 0;
                while (i10 >= 0) {
                    g gVar2 = this.D.get(i10);
                    long j16 = gVar2.f4136y;
                    long j17 = j - j16;
                    gVar2.C(j17, j10 - j16);
                    if (j17 >= 0) {
                        break;
                    } else {
                        i10--;
                    }
                }
            }
            if (this.j != null) {
                if ((j > j12 || j10 > j12) && (j >= 0 || j10 < j11)) {
                    return;
                }
                if (j > j12) {
                    this.f4131s = true;
                }
                w(this, g.InterfaceC0040g.T8, z10);
            }
        }
        for (int i11 = 0; i11 < this.D.size(); i11++) {
            this.D.get(i11).C(j, j10);
        }
        j11 = j13;
        if (this.j != null) {
            if (j > j12) {
                return;
            } else {
                return;
            }
            if (j > j12) {
                this.f4131s = true;
            }
            w(this, g.InterfaceC0040g.T8, z10);
        }
    }

    @Override // androidx.transition.g
    public final void D(long j) {
        ArrayList<g> arrayList;
        this.f4116c = j;
        if (j < 0 || (arrayList = this.D) == null) {
            return;
        }
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).D(j);
        }
    }

    @Override // androidx.transition.g
    public final void E(g.c cVar) {
        this.H |= 8;
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).E(cVar);
        }
    }

    @Override // androidx.transition.g
    public final void F(TimeInterpolator timeInterpolator) {
        this.H |= 1;
        ArrayList<g> arrayList = this.D;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                this.D.get(i10).F(timeInterpolator);
            }
        }
        this.f4117d = timeInterpolator;
    }

    @Override // androidx.transition.g
    public final void G(k7.c cVar) {
        super.G(cVar);
        this.H |= 4;
        if (this.D != null) {
            for (int i10 = 0; i10 < this.D.size(); i10++) {
                this.D.get(i10).G(cVar);
            }
        }
    }

    @Override // androidx.transition.g
    public final void H() {
        this.H |= 2;
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).H();
        }
    }

    @Override // androidx.transition.g
    public final void I(long j) {
        this.f4115b = j;
    }

    @Override // androidx.transition.g
    public final String K(String str) {
        String strK = super.K(str);
        for (int i10 = 0; i10 < this.D.size(); i10++) {
            StringBuilder sbF = androidx.appcompat.app.t.f(strK, "\n");
            sbF.append(this.D.get(i10).K(str + "  "));
            strK = sbF.toString();
        }
        return strK;
    }

    public final void L(g gVar) {
        this.D.add(gVar);
        gVar.j = this;
        long j = this.f4116c;
        if (j >= 0) {
            gVar.D(j);
        }
        if ((this.H & 1) != 0) {
            gVar.F(this.f4117d);
        }
        if ((this.H & 2) != 0) {
            gVar.H();
        }
        if ((this.H & 4) != 0) {
            gVar.G(this.f4134w);
        }
        if ((this.H & 8) != 0) {
            gVar.E(null);
        }
    }

    public final void M(int i10) {
        if (i10 == 0) {
            this.E = true;
        } else {
            if (i10 != 1) {
                throw new AndroidRuntimeException(androidx.appcompat.view.menu.r.f(i10, "Invalid parameter for TransitionSet ordering: "));
            }
            this.E = false;
        }
    }

    @Override // androidx.transition.g
    public final void b(View view) {
        for (int i10 = 0; i10 < this.D.size(); i10++) {
            this.D.get(i10).b(view);
        }
        this.f4119f.add(view);
    }

    @Override // androidx.transition.g
    public final void cancel() {
        super.cancel();
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).cancel();
        }
    }

    @Override // androidx.transition.g
    public final void d(o oVar) {
        View view = oVar.f4161b;
        if (v(view)) {
            ArrayList<g> arrayList = this.D;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                g gVar = arrayList.get(i10);
                i10++;
                g gVar2 = gVar;
                if (gVar2.v(view)) {
                    gVar2.d(oVar);
                    oVar.f4162c.add(gVar2);
                }
            }
        }
    }

    @Override // androidx.transition.g
    public final void f(o oVar) {
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).f(oVar);
        }
    }

    @Override // androidx.transition.g
    public final void g(o oVar) {
        View view = oVar.f4161b;
        if (v(view)) {
            ArrayList<g> arrayList = this.D;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                g gVar = arrayList.get(i10);
                i10++;
                g gVar2 = gVar;
                if (gVar2.v(view)) {
                    gVar2.g(oVar);
                    oVar.f4162c.add(gVar2);
                }
            }
        }
    }

    @Override // androidx.transition.g
    /* JADX INFO: renamed from: j */
    public final g clone() {
        m mVar = (m) super.clone();
        mVar.D = new ArrayList<>();
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            g gVarClone = this.D.get(i10).clone();
            mVar.D.add(gVarClone);
            gVarClone.j = mVar;
        }
        return mVar;
    }

    @Override // androidx.transition.g
    public final void l(ViewGroup viewGroup, p pVar, p pVar2, ArrayList<o> arrayList, ArrayList<o> arrayList2) {
        long j = this.f4115b;
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            g gVar = this.D.get(i10);
            if (j > 0 && (this.E || i10 == 0)) {
                long j10 = gVar.f4115b;
                if (j10 > 0) {
                    gVar.I(j10 + j);
                } else {
                    gVar.I(j);
                }
            }
            gVar.l(viewGroup, pVar, pVar2, arrayList, arrayList2);
        }
    }

    @Override // androidx.transition.g
    public final g n(View view) {
        throw null;
    }

    @Override // androidx.transition.g
    public final boolean t() {
        for (int i10 = 0; i10 < this.D.size(); i10++) {
            if (this.D.get(i10).t()) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.transition.g
    public final void x(View view) {
        super.x(view);
        int size = this.D.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.D.get(i10).x(view);
        }
    }

    @Override // androidx.transition.g
    public final void y() {
        this.f4135x = 0L;
        b bVar = new b();
        for (int i10 = 0; i10 < this.D.size(); i10++) {
            g gVar = this.D.get(i10);
            gVar.a(bVar);
            gVar.y();
            long j = gVar.f4135x;
            if (this.E) {
                this.f4135x = Math.max(this.f4135x, j);
            } else {
                long j10 = this.f4135x;
                gVar.f4136y = j10;
                this.f4135x = j10 + j;
            }
        }
    }

    @Override // androidx.transition.g
    public final g z(g.f fVar) {
        super.z(fVar);
        return this;
    }
}
