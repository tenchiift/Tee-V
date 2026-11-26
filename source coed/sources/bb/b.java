package bb;

import android.view.View;
import com.huawei.hms.framework.common.NetworkUtil;
import com.rubensousa.dpadrecyclerview.ChildAlignment;
import com.rubensousa.dpadrecyclerview.ParentAlignment;
import com.rubensousa.dpadrecyclerview.SubPositionAlignment;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import dc.l;
import java.util.List;
import java.util.NoSuchElementException;
import za.i;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f4585a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final db.b f4586b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ChildAlignment f4587c = new ChildAlignment(0, 0.0f, false, 30);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ParentAlignment f4588d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f4589e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a f4590f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f4591g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f4592h;

    public b(PivotLayoutManager pivotLayoutManager, db.b bVar) {
        this.f4585a = pivotLayoutManager;
        this.f4586b = bVar;
        ParentAlignment.b bVar2 = ParentAlignment.b.f21129d;
        ParentAlignment.b bVar3 = ParentAlignment.b.f21126a;
        this.f4588d = new ParentAlignment(bVar2, 0, 0.5f, true, false);
        c cVar = new c();
        cVar.f4593a = Integer.MIN_VALUE;
        cVar.f4594b = NetworkUtil.UNAVAILABLE;
        cVar.f4599g = NetworkUtil.UNAVAILABLE;
        cVar.f4600h = Integer.MIN_VALUE;
        this.f4589e = cVar;
        this.f4590f = new a(0);
        this.f4591g = true;
    }

    public final int a(View view, View view2) {
        int iD;
        int[] iArr;
        f(view);
        g();
        int iB = b(view);
        return (view2 == null || (iD = d(view, view2)) == 0 || (iArr = ((ab.a) view.getLayoutParams()).f486i) == null || iArr.length == 0) ? iB : (iArr[iD] - iArr[0]) + iB;
    }

    public final int b(View view) {
        int iC = c(view);
        ParentAlignment parentAlignment = this.f4588d;
        c cVar = this.f4589e;
        int iA = cVar.a(parentAlignment);
        boolean zE = cVar.e(iC, iA, parentAlignment);
        boolean zD = cVar.d(iC, iA, parentAlignment);
        if (cVar.f4595c) {
            if (zD) {
                return Math.max(cVar.f4594b, iC - (cVar.f4596d - cVar.f4598f));
            }
            if (zE) {
                return Math.min(cVar.f4593a, iC - cVar.f4597e);
            }
        } else {
            if (zE) {
                return Math.min(cVar.f4593a, iC - cVar.f4597e);
            }
            if (zD) {
                return Math.max(cVar.f4594b, iC - (cVar.f4596d - cVar.f4598f));
            }
        }
        return iC - iA;
    }

    public final int c(View view) {
        int left;
        int i10;
        f(view);
        if (this.f4591g) {
            ab.a aVar = (ab.a) view.getLayoutParams();
            left = view.getTop();
            i10 = aVar.f482e;
        } else {
            ab.a aVar2 = (ab.a) view.getLayoutParams();
            left = view.getLeft();
            i10 = aVar2.f482e;
        }
        return left + i10;
    }

    public final int d(View view, View view2) {
        if (view != null && view2 != null) {
            Object objE = this.f4586b.e(view);
            if (objE instanceof i) {
                List<SubPositionAlignment> listB = ((i) objE).b();
                if (!listB.isEmpty()) {
                    while (view2 != view && view2 != null) {
                        if (view2.getId() != -1) {
                            int i10 = 0;
                            for (Object obj : listB) {
                                int i11 = i10 + 1;
                                if (i10 < 0) {
                                    l.N();
                                    throw null;
                                }
                                SubPositionAlignment subPositionAlignment = (SubPositionAlignment) obj;
                                int id2 = view2.getId();
                                if (id2 != -1) {
                                    int i12 = subPositionAlignment.f21138g;
                                    if (i12 == -1) {
                                        i12 = subPositionAlignment.f21137f;
                                    }
                                    if (i12 == id2) {
                                        return i10;
                                    }
                                }
                                i10 = i11;
                            }
                        }
                        Object parent = view2.getParent();
                        view2 = parent instanceof View ? (View) parent : null;
                    }
                }
            }
        }
        return 0;
    }

    public final View e(int i10, View view) {
        List<SubPositionAlignment> listB;
        Object objE = this.f4586b.e(view);
        i iVar = objE instanceof i ? (i) objE : null;
        if (iVar == null || (listB = iVar.b()) == null || i10 >= listB.size()) {
            return null;
        }
        SubPositionAlignment subPositionAlignment = listB.get(i10);
        int i11 = subPositionAlignment.f21138g;
        if (i11 == -1) {
            i11 = subPositionAlignment.f21137f;
        }
        return view.findViewById(i11);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void f(View view) {
        View viewFindViewById;
        ab.a aVar = (ab.a) view.getLayoutParams();
        Object objE = this.f4586b.e(view);
        if (objE == null) {
            return;
        }
        int[] iArr = null;
        List<SubPositionAlignment> listB = objE instanceof i ? ((i) objE).b() : null;
        List<SubPositionAlignment> list = listB;
        if (list == null || list.isEmpty()) {
            aVar.f482e = this.f4590f.l(view, view, this.f4587c, this.f4591g, this.f4592h);
            return;
        }
        boolean z10 = this.f4591g;
        boolean z11 = this.f4592h;
        List<SubPositionAlignment> list2 = listB;
        a aVar2 = this.f4590f;
        aVar2.getClass();
        int[] iArr2 = aVar.f486i;
        if (!list2.isEmpty()) {
            if (iArr2 == null || iArr2.length != list2.size()) {
                iArr2 = new int[list2.size()];
            }
            int[] iArr3 = iArr2;
            int i10 = 0;
            for (Object obj : list2) {
                int i11 = i10 + 1;
                if (i10 < 0) {
                    l.N();
                    throw null;
                }
                SubPositionAlignment subPositionAlignment = (SubPositionAlignment) obj;
                int i12 = subPositionAlignment.f21137f;
                if (i12 == -1 || (viewFindViewById = view.findViewById(i12)) == null) {
                    viewFindViewById = view;
                }
                iArr3[i10] = aVar2.l(view, viewFindViewById, subPositionAlignment, z10, z11);
                i10 = i11;
            }
            iArr = iArr3;
        }
        aVar.f486i = iArr;
        if (iArr == null) {
            aVar.f482e = 0;
        } else {
            aVar.f482e = iArr[0];
        }
    }

    public final void g() {
        int iB;
        int i10;
        int i11;
        View viewV;
        View viewV2;
        int i12;
        int i13;
        int i14;
        int iC;
        Integer numValueOf;
        View viewV3;
        View viewV4;
        db.b bVar = this.f4586b;
        PivotLayoutManager pivotLayoutManager = bVar.f21663a;
        PivotLayoutManager pivotLayoutManager2 = this.f4585a;
        int iG = pivotLayoutManager2.G();
        if (iG == 0) {
            return;
        }
        int iB2 = -1;
        if (this.f4592h) {
            iB = (pivotLayoutManager.w() == 0 || (viewV2 = pivotLayoutManager.v(0)) == null) ? -1 : db.b.b(viewV2);
            if (pivotLayoutManager.w() != 0 && (viewV = pivotLayoutManager.v(pivotLayoutManager.w() - 1)) != null) {
                iB2 = db.b.b(viewV);
            }
            i10 = iG - 1;
            i11 = 0;
        } else {
            iB = (pivotLayoutManager.w() == 0 || (viewV4 = pivotLayoutManager.v(pivotLayoutManager.w() - 1)) == null) ? -1 : db.b.b(viewV4);
            i11 = iG - 1;
            if (pivotLayoutManager.w() != 0 && (viewV3 = pivotLayoutManager.v(0)) != null) {
                iB2 = db.b.b(viewV3);
            }
            i10 = 0;
        }
        c cVar = this.f4589e;
        if (iB < 0 || iB2 < 0) {
            cVar.f4600h = Integer.MIN_VALUE;
            cVar.f4593a = Integer.MIN_VALUE;
            cVar.f4599g = NetworkUtil.UNAVAILABLE;
            cVar.f4594b = NetworkUtil.UNAVAILABLE;
            return;
        }
        boolean z10 = this.f4592h;
        boolean z11 = z10 ? iB == i10 : iB == i11;
        boolean z12 = z10 ? iB2 == i11 : iB2 == i10;
        if (z11 || !c.c(cVar.f4599g) || z12 || !c.c(cVar.f4600h)) {
            Integer numValueOf2 = null;
            if (z11) {
                View viewR = pivotLayoutManager2.r(iB);
                if (viewR == null) {
                    numValueOf = null;
                } else {
                    numValueOf = !this.f4592h ? Integer.valueOf(bVar.f21665c.b(viewR)) : Integer.valueOf(bVar.f21665c.e(viewR));
                }
                int iIntValue = numValueOf != null ? numValueOf.intValue() : NetworkUtil.UNAVAILABLE;
                View viewR2 = pivotLayoutManager2.r(iB);
                if (viewR2 != null) {
                    int iC2 = c(viewR2);
                    int[] iArr = ((ab.a) viewR2.getLayoutParams()).f486i;
                    if (iArr != null && iArr.length != 0) {
                        if (iArr.length == 0) {
                            throw new NoSuchElementException("Array is empty.");
                        }
                        int i15 = iArr[iArr.length - 1];
                        if (iArr.length == 0) {
                            throw new NoSuchElementException("Array is empty.");
                        }
                        iC2 += i15 - iArr[0];
                    }
                    i12 = iIntValue;
                    i13 = iC2;
                } else {
                    i12 = iIntValue;
                    i13 = 0;
                }
            } else {
                i12 = NetworkUtil.UNAVAILABLE;
                i13 = NetworkUtil.UNAVAILABLE;
            }
            if (z12) {
                View viewR3 = pivotLayoutManager2.r(iB2);
                if (viewR3 != null) {
                    numValueOf2 = !this.f4592h ? Integer.valueOf(bVar.f21665c.e(viewR3)) : Integer.valueOf(bVar.f21665c.b(viewR3));
                }
                int iIntValue2 = numValueOf2 != null ? numValueOf2.intValue() : Integer.MIN_VALUE;
                View viewR4 = pivotLayoutManager2.r(iB2);
                if (viewR4 != null) {
                    i14 = iIntValue2;
                    iC = c(viewR4);
                } else {
                    i14 = iIntValue2;
                    iC = 0;
                }
            } else {
                i14 = Integer.MIN_VALUE;
                iC = Integer.MIN_VALUE;
            }
            if (this.f4592h) {
                c cVar2 = this.f4589e;
                ParentAlignment parentAlignment = this.f4588d;
                cVar2.f(i12, i14, i13, iC, parentAlignment, parentAlignment);
                if (bVar.f21671i) {
                    cVar.f4600h = Integer.MIN_VALUE;
                    cVar.f4593a = Integer.MIN_VALUE;
                }
                if (bVar.j) {
                    cVar.f4599g = NetworkUtil.UNAVAILABLE;
                    cVar.f4594b = NetworkUtil.UNAVAILABLE;
                    return;
                }
                return;
            }
            c cVar3 = this.f4589e;
            ParentAlignment parentAlignment2 = this.f4588d;
            cVar3.f(i14, i12, iC, i13, parentAlignment2, parentAlignment2);
            if (bVar.f21671i) {
                cVar.f4599g = NetworkUtil.UNAVAILABLE;
                cVar.f4594b = NetworkUtil.UNAVAILABLE;
            }
            if (bVar.j) {
                cVar.f4600h = Integer.MIN_VALUE;
                cVar.f4593a = Integer.MIN_VALUE;
            }
        }
    }
}
