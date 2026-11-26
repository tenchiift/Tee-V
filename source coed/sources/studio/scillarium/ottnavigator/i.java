package studio.scillarium.ottnavigator;

import ah.r1;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import cc.r;
import jg.v1;
import kg.g3;
import mh.p;
import sh.q1;

/* JADX INFO: loaded from: classes4.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final VodPlayActivity f33615a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final studio.scillarium.ottnavigator.f f33616b;

    public final class a extends d {
    }

    public final class b extends d {
    }

    public final class c extends d {
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final pc.a<String> f33617a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.a<Integer> f33618b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final pc.a<Boolean> f33619c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final pc.a<Boolean> f33620d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final pc.a<r> f33621e;

        public d() {
            throw null;
        }

        public d(pc.a aVar, pc.a aVar2, pc.a aVar3, pc.a aVar4, pc.a aVar5, int i10) {
            aVar3 = (i10 & 8) != 0 ? new r1(5) : aVar3;
            aVar4 = (i10 & 16) != 0 ? new fh.e(3) : aVar4;
            this.f33617a = aVar;
            this.f33618b = aVar2;
            this.f33619c = aVar3;
            this.f33620d = aVar4;
            this.f33621e = aVar5;
        }
    }

    public final class e extends d {
    }

    public final class f extends d {
    }

    public static final class g implements mh.b<q1.b, d> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f33622a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public p<d> f33623b;

        public g(VodPlayActivity vodPlayActivity, RecyclerView recyclerView) {
            this.f33622a = recyclerView;
        }

        @Override // mh.b
        public final void a(RecyclerView.d0 d0Var, Object obj) {
            q1.b bVar = (q1.b) d0Var;
            d dVar = (d) obj;
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                dVar.getClass();
            }
            TextView textView = bVar.f33170c;
            textView.setPaintFlags(textView.getPaintFlags() & (-17));
            bVar.f33169b.a(((Number) dVar.f33618b.invoke()).intValue());
            bVar.f33170c.setText((CharSequence) dVar.f33617a.invoke());
            bVar.itemView.setOnClickListener(new v1(0, dVar, this));
        }

        @Override // mh.b
        public final int b() {
            return R.layout.player_menu_item_row;
        }

        @Override // mh.b
        public final RecyclerView.d0 c(View view) {
            if (g3.f26665d4.l(true)) {
                view.findViewById(R.id.menu_item_holder).setBackgroundResource(R.drawable.item_bg_selector_glass);
            }
            return new q1.b(view);
        }

        @Override // mh.b
        public final /* bridge */ /* synthetic */ void d(RecyclerView.d0 d0Var) {
        }
    }

    public final class h extends d {
    }

    /* JADX INFO: renamed from: studio.scillarium.ottnavigator.i$i, reason: collision with other inner class name */
    public final class C0353i extends d {
    }

    public final class j extends d {
    }

    public i(VodPlayActivity vodPlayActivity, studio.scillarium.ottnavigator.f fVar) {
        this.f33615a = vodPlayActivity;
        this.f33616b = fVar;
    }
}
