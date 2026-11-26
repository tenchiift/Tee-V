package fh;

import ah.p0;
import android.content.Context;
import java.util.ArrayList;
import kg.g3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final cc.n f22905d = new cc.n(new bg.b(1));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final cc.n f22906a = new cc.n(new ag.d0(2));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final cc.n f22907b = new cc.n(new cg.y(2));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public b f22908c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f22909a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f22910b;

        public a(boolean z10, boolean z11) {
            this.f22909a = z10;
            this.f22910b = z11;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final pc.l<a, String> f22911a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.l<a, Boolean> f22912b;

        public /* synthetic */ b(pc.l lVar) {
            this(lVar, new d(0));
        }

        /* JADX WARN: Multi-variable type inference failed */
        public b(pc.l<? super a, String> lVar, pc.l<? super a, Boolean> lVar2) {
            this.f22911a = lVar;
            this.f22912b = lVar2;
        }
    }

    public final String a(Context context, boolean z10, boolean z11) {
        boolean zL;
        if (((Boolean) this.f22906a.getValue()).booleanValue()) {
            return "";
        }
        Boolean bool = p0.f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = g3.f26666e0.l(true);
            p0.f956a = Boolean.valueOf(zL);
        }
        if (zL || ((Boolean) this.f22907b.getValue()).booleanValue()) {
            return "";
        }
        sc.d.f32657a.getClass();
        if (sc.d.f32658b.p() > 0.05d) {
            return "";
        }
        a aVar = new a(z10, z11);
        Iterable iterable = (Iterable) f22905d.getValue();
        ArrayList arrayList = new ArrayList();
        for (Object obj : iterable) {
            b bVar = (b) obj;
            if (!kotlin.jvm.internal.l.a(bVar, this.f22908c) && ((Boolean) bVar.f22912b.invoke(aVar)).booleanValue()) {
                arrayList.add(obj);
            }
        }
        if (arrayList.isEmpty()) {
            return "";
        }
        b bVar2 = (b) dc.s.n0(arrayList, sc.d.f32657a);
        this.f22908c = bVar2;
        return context.getString(R.string.hint_title) + ":\n" + bVar2.f22911a.invoke(aVar);
    }
}
