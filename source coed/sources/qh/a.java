package qh;

import ag.g0;
import ag.h0;
import ah.c1;
import ah.c5;
import ah.f0;
import ah.i4;
import ah.l4;
import ah.p1;
import ah.r2;
import ah.u3;
import ah.z4;
import android.app.Activity;
import android.content.SharedPreferences;
import cc.r;
import com.google.android.gms.common.api.internal.n;
import dh.i;
import fh.m;
import gh.j;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import kg.f3;
import kg.g3;
import kg.v0;
import mg.s;
import og.a0;
import og.v;
import oh.h3;
import sh.o;
import studio.scillarium.ottnavigator.R;
import vh.f1;
import vh.m1;
import vh.p;
import vh.z;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f31822a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3 f31823b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final s f31824c;

    /* JADX INFO: renamed from: qh.a$a, reason: collision with other inner class name */
    public static final class C0321a implements pc.a<r> {
        public C0321a() {
        }

        @Override // pc.a
        public final Object invoke() {
            a.this.a(null);
            return r.f5602a;
        }
    }

    public static final class b implements pc.a<r> {
        public b() {
        }

        @Override // pc.a
        public final Object invoke() {
            a.this.a(null);
            return r.f5602a;
        }
    }

    public static final class c implements pc.a<r> {
        public c() {
        }

        @Override // pc.a
        public final Object invoke() {
            a.this.f31823b.r();
            return r.f5602a;
        }
    }

    public static final class d<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String strB = ((v) t10).b();
            int length = strB.length();
            String[] strArr = k.f36809a;
            if (length != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(133320079835136L, strArr);
                strB = strB.toLowerCase(locale);
                ah.a.f(133388799311872L, strArr);
            }
            String strB2 = ((v) t11).b();
            if (strB2.length() != 0) {
                Locale locale2 = Locale.getDefault();
                ah.a.f(133461813755904L, strArr);
                strB2 = strB2.toLowerCase(locale2);
                ah.a.f(133530533232640L, strArr);
            }
            return n.b(strB, strB2);
        }
    }

    public static final class e implements Runnable {
        public e() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            a aVar = a.this;
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_error_require_live_but_no_playlist_text);
                ah.a.f(133607842643968L, k.f36809a);
                new o(null, string, aVar.new C0321a()).m(aVar.f31822a);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class f implements Runnable {
        public f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            a aVar = a.this;
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_error_require_live_but_no_playlist_text);
                ah.a.f(133255655325696L, k.f36809a);
                new o(null, string, aVar.new b()).m(aVar.f31822a);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ a0.a f31830a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ v f31831b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ a f31832c;

        public g(a0.a aVar, v vVar, a aVar2) {
            this.f31830a = aVar;
            this.f31831b = vVar;
            this.f31832c = aVar2;
        }

        @Override // java.lang.Runnable
        public final void run() {
            a aVar = this.f31832c;
            try {
                new sh.a(this.f31830a, this.f31831b, aVar.new c(), 2).m(aVar.f31822a);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class h implements Runnable {
        public h() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                new mg.h(a.this.f31822a, null, null, 28).e();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public a(Activity activity, h3 h3Var, s sVar) {
        String[] strArr = k.f36809a;
        ah.a.f(131679402328064L, strArr);
        ah.a.f(131696582197248L, strArr);
        ah.a.f(131726646968320L, strArr);
        this.f31822a = activity;
        this.f31823b = h3Var;
        this.f31824c = sVar;
    }

    public final void a(String str) {
        int i10;
        String[] strArr = k.f36809a;
        if (studio.scillarium.ottnavigator.a.f33453f) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_add_provider);
        ah.a.f(131778186575872L, strArr);
        pc.a aVar = null;
        sh.h hVar = new sh.h(string, aVar, 6);
        if (str != null) {
            sh.h.h(hVar, str, null, 2);
        }
        int i11 = 12;
        cc.n nVar = new cc.n(new fh.e(i11));
        cc.n nVar2 = new cc.n(new j(i11));
        boolean z10 = kg.a.f26494a;
        cc.n nVar3 = new cc.n(new bg.c(i11));
        Object obj = vh.g.f35870a;
        Iterable iterable = (Iterable) vh.g.f35870a;
        ArrayList arrayList = new ArrayList();
        for (Object obj2 : iterable) {
            if (!((Set) nVar3.getValue()).contains(((vh.g.a) obj2).f35871a)) {
                arrayList.add(obj2);
            }
        }
        int size = arrayList.size();
        boolean z11 = false;
        int i12 = 0;
        while (i12 < size) {
            vh.g.a aVar2 = (vh.g.a) arrayList.get(i12);
            sh.h.d(hVar, aVar2.f35871a, null, null, false, true, null, 353, null, null, null, null, false, null, null, false, new l4(5, this, aVar2), 65454);
            i12++;
            arrayList = arrayList;
            nVar = nVar;
            nVar2 = nVar2;
            aVar = aVar;
        }
        pc.a aVar3 = aVar;
        cc.n nVar4 = nVar;
        cc.n nVar5 = nVar2;
        List list = (List) nVar4.getValue();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj3 : list) {
            pc.a<Boolean> aVar4 = ((v) obj3).f30101k;
            if (aVar4 != null && ((Boolean) aVar4.invoke()).booleanValue()) {
                arrayList2.add(obj3);
            }
        }
        int size2 = arrayList2.size();
        int i13 = 0;
        while (i13 < size2) {
            int i14 = i13 + 1;
            v vVar = (v) arrayList2.get(i13);
            ArrayList arrayList3 = arrayList2;
            String strB = vVar.b();
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_generic_list_desc);
            ah.a.f(131846906052608L, strArr);
            sh.h.d(hVar, strB, string2, null, false, false, null, 325, null, null, null, null, false, null, null, false, new ag.a(6, this, vVar), 65468);
            i13 = i14;
            arrayList2 = arrayList3;
        }
        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_playlist);
        ah.a.f(131915625529344L, strArr);
        sh.h.d(hVar, string3, ah.a.f(131980050038784L, strArr), null, false, false, null, 531, null, null, null, null, false, new ag.d(this, nVar4), null, false, new dh.g(this, 10), 61372);
        cc.n nVar6 = p.f35950a;
        int i15 = 11;
        if (p.k()) {
            cc.n nVar7 = g0.f588c;
            if (h0.s(4) + ((long) (Integer.valueOf(f3.f26604c.d()).doubleValue() * 1000)) >= System.currentTimeMillis() + g0.f586a && !((Boolean) nVar5.getValue()).booleanValue()) {
                z11 = true;
            }
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.via_qr_code);
            ah.a.f(132160438665216L, strArr);
            i10 = 11;
            sh.h.d(hVar, string4, null, null, false, !z11, null, 1074, null, null, null, null, false, null, null, false, new dh.h(this, i15), 65454);
        } else {
            i10 = 11;
        }
        boolean z12 = kg.a.f26494a;
        if (((Boolean) nVar5.getValue()).booleanValue() && !((Boolean) nVar5.getValue()).booleanValue()) {
            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.activate_by_id_number);
            ah.a.f(132229158141952L, strArr);
            sh.h.d(hVar, string5, null, null, false, false, null, 927, null, null, null, null, false, null, null, false, new i(this, 8), 65470);
        }
        String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_generic_middleware);
        ah.a.f(132297877618688L, strArr);
        hVar.i(string6);
        sh.h.d(hVar, (CharSequence) f1.f35850e.getValue(), null, null, false, false, new gg.a(92), null, null, null, null, null, false, null, null, false, new p1(this, i10), 65502);
        int i16 = 14;
        sh.h.d(hVar, (CharSequence) f1.f35852g.getValue(), null, null, false, false, null, 2231, null, null, null, null, false, null, null, false, new r2(this, 14), 65470);
        sh.h.d(hVar, (CharSequence) f1.f35865v.getValue(), null, null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new c1(this, 12), 65502);
        String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
        ah.a.f(132366597095424L, strArr);
        hVar.i(string7);
        if (m.f23010a == null && !studio.scillarium.ottnavigator.a.f33454g) {
            String strE = z.f36032b;
            if (strE == null) {
                SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
                String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
                if (language == null) {
                    language = Locale.getDefault().getLanguage();
                }
                strE = h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
                if (strE == null) {
                    strE = language;
                }
                z.f36032b = strE;
            }
            List list2 = (List) nVar4.getValue();
            ArrayList arrayList4 = new ArrayList();
            for (Object obj4 : list2) {
                v vVar2 = (v) obj4;
                if (!vVar2.f30103m && (vVar2.f30095d & 2) != 2) {
                    String[] strArr2 = vVar2.f30105o;
                    if (strArr2.length == 0 || dc.k.y(strArr2, strE) >= 0) {
                        arrayList4.add(obj4);
                    }
                }
            }
            Object obj5 = !arrayList4.isEmpty() ? arrayList4 : aVar3;
            if (obj5 != null) {
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_generic_list_desc);
                ah.a.f(132435316572160L, strArr);
                sh.h.d(hVar, string8, null, null, false, false, null, 846, null, null, null, null, false, null, null, false, new z4(4, this, obj5), 65470);
            }
        }
        if (v0.a.f26938a && !studio.scillarium.ottnavigator.a.f33454g && !((Boolean) nVar5.getValue()).booleanValue()) {
            studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
            String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_load);
            ah.a.f(132504036048896L, strArr);
            sh.h.d(hVar, string9, null, null, false, false, null, 215, null, null, null, null, false, null, null, false, new i4(this, 10), 65470);
        }
        if (kg.a.f26494a) {
            studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
            String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_playlist_file);
            ah.a.f(132572755525632L, strArr);
            sh.h.d(hVar, string10, null, null, false, false, null, 993, null, null, null, null, false, null, null, false, new f0(this, i16), 65470);
        }
        sh.h.d(hVar, ah.a.f(132637180035072L, strArr), null, null, false, false, null, 1162, null, null, null, null, false, null, null, false, new u3(this, 10), 65470);
        boolean z13 = m1.f35931a;
        if (m1.n()) {
            studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
            String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_btn_help);
            ah.a.f(132693014609920L, strArr);
            sh.h.d(hVar, string11, null, null, false, false, null, 1572, null, null, null, null, false, null, null, false, new c5(this, 10), 65470);
        }
        hVar.g(this.f31822a);
    }
}
