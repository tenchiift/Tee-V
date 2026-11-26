package lh;

import ag.g0;
import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.Iterator;
import kg.f3;
import kg.j2;
import kg.y1;
import sh.w4;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final uc.f f27903a = new uc.f(0, 188, 1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final y1 f27904b = new y1(28);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f27905c = !studio.scillarium.ottnavigator.a.f33453f;

    public static final class a extends sh.d {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public RecyclerView f27906e;

        /* JADX INFO: renamed from: lh.b0$a$a, reason: collision with other inner class name */
        public static final class C0273a extends RecyclerView.d0 {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final TextView f27907b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final ImageView f27908c;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C0273a(View view) {
                super(view);
                String[] strArr = xa.k.f36809a;
                ah.a.f(115564685033472L, strArr);
                View viewFindViewById = view.findViewById(R.id.wallpaper_title);
                ah.a.f(115586159869952L, strArr);
                this.f27907b = (TextView) viewFindViewById;
                View viewFindViewById2 = view.findViewById(R.id.app_wallpaper);
                ah.a.f(115663469281280L, strArr);
                this.f27908c = (ImageView) viewFindViewById2;
            }
        }

        public static final class b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ mh.p f27909a;

            public b(mh.p pVar) {
                this.f27909a = pVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    this.f27909a.f(Integer.valueOf(f3.C.d()), null);
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        public static final class c implements mh.b<C0273a, Integer> {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ Activity f27910a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ a f27911b;

            public c(Activity activity, a aVar) {
                this.f27910a = activity;
                this.f27911b = aVar;
            }

            @Override // mh.b
            public final void a(RecyclerView.d0 d0Var, Object obj) {
                C0273a c0273a = (C0273a) d0Var;
                final int iIntValue = ((Number) obj).intValue();
                ah.a.f(116067196207104L, xa.k.f36809a);
                Uri uriC = b0.c(iIntValue);
                c0273a.f27907b.setText(b0.a(iIntValue));
                ImageView imageView = c0273a.f27908c;
                m3.j.c(imageView).a();
                y2.d dVarA = y2.a.a(imageView.getContext());
                h3.g.a aVar = new h3.g.a(imageView.getContext());
                aVar.f23766c = uriC;
                aVar.d(imageView);
                aVar.b(true);
                aVar.c(300, 200);
                aVar.f23774l = Boolean.TRUE;
                aVar.f23783v = 1;
                aVar.f23784w = 1;
                aVar.f23777o = Integer.valueOf(android.R.color.darker_gray);
                aVar.f23778p = Integer.valueOf(android.R.drawable.ic_menu_report_image);
                dVarA.a(aVar.a());
                View view = c0273a.itemView;
                final Activity activity = this.f27910a;
                final a aVar2 = this.f27911b;
                view.setOnClickListener(new View.OnClickListener() { // from class: lh.c0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view2) {
                        studio.scillarium.ottnavigator.c cVarP;
                        f3.C.e(Integer.valueOf(iIntValue));
                        f3.D.e(null);
                        Activity activity2 = activity;
                        MainActivity mainActivity = activity2 instanceof MainActivity ? (MainActivity) activity2 : null;
                        if (mainActivity != null && (cVarP = mainActivity.p()) != null) {
                            studio.scillarium.ottnavigator.c.V(cVarP);
                        }
                        aVar2.d();
                    }
                });
            }

            @Override // mh.b
            public final int b() {
                return R.layout.cell_wallpaper;
            }

            @Override // mh.b
            public final RecyclerView.d0 c(View view) {
                ah.a.f(116045721370624L, xa.k.f36809a);
                return new C0273a(view);
            }

            @Override // mh.b
            public final void d(RecyclerView.d0 d0Var) {
                ah.a.f(116097260978176L, xa.k.f36809a);
                m3.j.c(((C0273a) d0Var).f27908c).a();
            }
        }

        @Override // sh.d
        public final int h() {
            return R.layout.wallpaper_select;
        }

        @Override // sh.d
        public final void m(Activity activity) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(113911122624512L, strArr);
            super.m(activity);
            w4 w4Var = this.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            View viewFindViewById = w4Var.findViewById(R.id.wallpaper_select_list);
            ah.a.f(113949777330176L, strArr);
            RecyclerView recyclerView = (RecyclerView) viewFindViewById;
            this.f27906e = recyclerView;
            mh.p pVar = new mh.p(recyclerView, new c(activity, this), null, null, null, null, new j2(23), 0, 0, 1788);
            RecyclerView recyclerView2 = this.f27906e;
            if (recyclerView2 == null) {
                ah.a.f(114048561577984L, strArr);
                recyclerView2 = null;
            }
            pVar.j(2, !recyclerView2.isInTouchMode());
            uc.f fVar = b0.f27903a;
            ArrayList arrayList = new ArrayList();
            Iterator it = b0.f27903a.iterator();
            while (((uc.e) it).f34761c) {
                arrayList.add(Integer.valueOf(((uc.e) it).nextInt()));
            }
            pVar.i(arrayList);
            cc.n nVar = g0.f588c;
            Integer num = 50;
            long jLongValue = num.longValue();
            b bVar = new b(pVar);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(bVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(bVar, jLongValue);
            }
            w4 w4Var2 = this.f32751b;
            (w4Var2 != null ? w4Var2 : null).show();
        }
    }

    public static String a(int i10) {
        String[] strArr = xa.k.f36809a;
        if (i10 == -99) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
            ah.a.f(112360639430656L, strArr);
            return string;
        }
        if (i10 != -1) {
            return String.valueOf(i10 + 1);
        }
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
        ah.a.f(112429358907392L, strArr);
        return string2;
    }

    public static Uri b() {
        return (Uri) f27904b.invoke(Integer.valueOf(uc.j.t(sc.d.f32657a, f27903a)));
    }

    public static Uri c(int i10) {
        if (!f27905c) {
            return null;
        }
        uc.f fVar = f27903a;
        if (i10 == -99) {
            i10 = uc.j.t(sc.d.f32657a, fVar);
        }
        int i11 = fVar.f34756a;
        if (i10 > fVar.f34757b || i11 > i10) {
            return null;
        }
        return (Uri) f27904b.invoke(Integer.valueOf(i10));
    }
}
