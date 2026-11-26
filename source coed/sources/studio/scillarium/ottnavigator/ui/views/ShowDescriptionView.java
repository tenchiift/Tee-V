package studio.scillarium.ottnavigator.ui.views;

import ag.e0;
import ag.g0;
import ag.h0;
import ah.e2;
import ah.f0;
import ah.i0;
import ah.q2;
import ah.t2;
import ah.v0;
import ah.x1;
import ah.z;
import android.content.Context;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.method.ScrollingMovementMethod;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.VideoView;
import androidx.appcompat.widget.y;
import cc.n;
import cc.o;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import dc.k;
import dc.s;
import h3.g;
import java.lang.ref.WeakReference;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import jh.j;
import kg.g3;
import kotlin.jvm.internal.l;
import lh.b0;
import og.a0;
import og.d0;
import og.m;
import org.iq80.snappy.SnappyFramed;
import rh.u;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import tg.f;
import tg.h;
import vh.j1;
import vh.m1;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public class ShowDescriptionView extends RelativeLayout {
    public static final /* synthetic */ int U = 0;
    public TextView A;
    public final View B;
    public final View C;
    public final View D;
    public boolean E;
    public boolean F;
    public boolean G;
    public Boolean H;
    public boolean I;
    public boolean J;
    public boolean K;
    public boolean L;
    public WeakReference<Object> M;
    public WeakReference<fg.c> N;
    public boolean O;
    public boolean P;
    public boolean Q;
    public final n R;
    public final n S;
    public final n T;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final n f33807a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f33808b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f33809c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f33810d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f33811e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public h f33812f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Semaphore f33813g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AtomicInteger f33814h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f33815i;
    public final TextView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final TextView f33816k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final View f33817l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final View f33818m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final TextView f33819n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TextView f33820o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final TextView f33821p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final TextView f33822q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final TextView f33823r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final TextView f33824s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final TextView f33825t;
    public final TextView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final TextView f33826v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final ImageView f33827w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final ListView f33828x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ListView f33829y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public View f33830z;

    public final class a extends ArrayAdapter<o<? extends String, ? extends String, ? extends String>> {
        public a() {
            throw null;
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public final View getView(int i10, View view, ViewGroup viewGroup) {
            b bVar;
            if (view == null) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.show_desc_next_show, viewGroup, false);
                bVar = new b(view);
                view.setTag(R.id.tag_holder, bVar);
            } else {
                bVar = (b) view.getTag(R.id.tag_holder);
            }
            o<? extends String, ? extends String, ? extends String> item = getItem(i10);
            if (item == null) {
                return view;
            }
            bVar.f33831a.setText((CharSequence) item.f5598a);
            bVar.f33832b.setText((CharSequence) item.f5599b);
            bVar.f33833c.setText((CharSequence) item.f5600c);
            return view;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final TextView f33831a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f33832b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33833c;

        public b(View view) {
            this.f33831a = (TextView) view.findViewById(R.id.item_time);
            this.f33832b = (TextView) view.findViewById(R.id.item_title);
            this.f33833c = (TextView) view.findViewById(R.id.item_shift);
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33834a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Integer f33835b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ ShowDescriptionView f33836c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f33837d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ ng.e f33838e;

        public c(WeakReference weakReference, Integer num, ShowDescriptionView showDescriptionView, String str, ng.e eVar, fg.c cVar) {
            this.f33834a = weakReference;
            this.f33835b = num;
            this.f33836c = showDescriptionView;
            this.f33837d = str;
            this.f33838e = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            h bVar;
            try {
                View view = (View) this.f33834a.get();
                if (view != null && view.isAttachedToWindow()) {
                    Integer num = this.f33835b;
                    ShowDescriptionView showDescriptionView = this.f33836c;
                    if (num != null) {
                        if (num.intValue() != showDescriptionView.f33814h.get()) {
                            return;
                        }
                    }
                    if (showDescriptionView.f33812f == null) {
                        View videoPreview = showDescriptionView.getVideoPreview();
                        int codecForPreview = showDescriptionView.getCodecForPreview();
                        boolean z10 = true;
                        if (codecForPreview == 1) {
                            bVar = new tg.b(showDescriptionView.getContext(), g3.f26775x3.l(true));
                        } else if (codecForPreview != 3) {
                            bVar = (codecForPreview == 5 || codecForPreview != 6) ? new tg.e(showDescriptionView.getContext()) : new tg.a(showDescriptionView.getContext());
                        } else {
                            bVar = new f(showDescriptionView.getContext());
                        }
                        bVar.f34462b = showDescriptionView.new d();
                        if (videoPreview instanceof VideoView) {
                            bVar.f34464d = (VideoView) videoPreview;
                        } else if (videoPreview instanceof SurfaceView) {
                            bVar.f34463c = (SurfaceView) videoPreview;
                        }
                        bVar.a();
                        if (!showDescriptionView.I && g3.f26775x3.l(true)) {
                            z10 = false;
                        }
                        bVar.f34465e = z10;
                        showDescriptionView.f33812f = bVar;
                    }
                    TextView textView = showDescriptionView.A;
                    if (textView != null) {
                        textView.setText("");
                    }
                    View videoPreview2 = showDescriptionView.getVideoPreview();
                    if (videoPreview2 != null) {
                        videoPreview2.setAlpha(0.0f);
                    }
                    h hVar = showDescriptionView.f33812f;
                    if (hVar != null) {
                        hVar.j();
                    }
                    h hVar2 = showDescriptionView.f33812f;
                    if (hVar2 != null) {
                        hVar2.i(this.f33837d, this.f33838e);
                    }
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class d implements pc.a<r> {
        public d() {
        }

        @Override // pc.a
        public final Object invoke() {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            u uVar = new u(ShowDescriptionView.this);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(uVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(uVar, jLongValue);
            }
            return r.f5602a;
        }
    }

    public static final class e implements Runnable {
        public e() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ShowDescriptionView showDescriptionView = ShowDescriptionView.this;
            try {
                h hVar = showDescriptionView.f33812f;
                if (hVar != null) {
                    hVar.j();
                }
                TextView textView = showDescriptionView.A;
                if (textView != null) {
                    textView.setText("");
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public ShowDescriptionView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ShowDescriptionView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, 0);
        int i11 = 13;
        this.f33807a = new n(new e0(i11));
        this.f33808b = true;
        this.f33809c = isInEditMode() ? 2 : (int) g3.J1.t(true);
        this.f33810d = isInEditMode() ? 2 : (int) g3.K1.t(true);
        this.f33813g = new Semaphore(1);
        this.f33814h = new AtomicInteger(0);
        this.E = true;
        this.G = true;
        this.K = true;
        this.L = true;
        this.R = new n(new z(i11));
        this.S = new n(new q2(12));
        this.T = new n(new x1(10));
        View.inflate(context, g(), this);
        View viewFindViewById = findViewById(R.id.desc_view_holder);
        this.f33815i = viewFindViewById;
        this.j = (TextView) findViewById(R.id.channel);
        this.f33817l = findViewById(R.id.current_show_desc_block);
        this.f33818m = findViewById(R.id.block_with_year);
        this.f33816k = (TextView) findViewById(R.id.show_name);
        this.f33819n = (TextView) findViewById(R.id.show_episode_name);
        this.f33820o = (TextView) findViewById(R.id.year);
        this.f33821p = (TextView) findViewById(R.id.min_age);
        this.f33822q = (TextView) findViewById(R.id.duration);
        this.f33823r = (TextView) findViewById(R.id.rating);
        this.f33824s = (TextView) findViewById(R.id.categories);
        this.f33825t = (TextView) findViewById(R.id.actors);
        this.u = (TextView) findViewById(R.id.director);
        TextView textView = (TextView) findViewById(R.id.description);
        this.f33826v = textView;
        this.f33827w = (ImageView) findViewById(R.id.poster);
        this.f33828x = (ListView) findViewById(R.id.prev_shows_block);
        this.f33829y = (ListView) findViewById(R.id.next_shows_block);
        this.B = findViewById(R.id.block_with_categories);
        this.C = findViewById(R.id.block_with_cast);
        this.D = findViewById(R.id.block_with_producer);
        if (isInEditMode()) {
            return;
        }
        viewFindViewById.setBackgroundColor(((((int) (((double) ((int) g3.f26756u0.t(true))) / 10.0d)) * SnappyFramed.STREAM_IDENTIFIER_FLAG) / 10) << 24);
        n nVar = p.f35950a;
        if ((p.i() || textView.isInTouchMode()) && this.G) {
            textView.setMovementMethod(new ScrollingMovementMethod());
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0040  */
    /* JADX WARN: Code duplicated, block: B:71:0x0132  */
    public static final void a(final ShowDescriptionView showDescriptionView, String str, final fg.c cVar, final ng.h hVar, List list, List list2, final ng.e eVar, j jVar, String str2, final int i10, boolean z10) {
        Integer numValueOf;
        int i11;
        String str3;
        String strK;
        ListView listView;
        ListView listView2;
        TextView textView;
        TextView textView2;
        TextView textView3;
        String strD;
        String strD2;
        int i12;
        String strL;
        String str4;
        List<String> list3 = dc.u.f21755a;
        View view = showDescriptionView.f33817l;
        if (view != null) {
            if (str != null || str2.length() > 0 || hVar != null || cVar != null || jVar != null) {
                view.setVisibility(0);
            }
            r rVar = r.f5602a;
        }
        int i13 = 8;
        if (showDescriptionView.f33827w != null) {
            if (cVar == null) {
                strL = null;
            } else if (jg.d.f25667a) {
                Uri uriB = b0.b();
                if (uriB != null) {
                    strL = uriB.toString();
                } else {
                    strL = null;
                }
            } else {
                strL = cVar.f22882p;
            }
            if (strL == null && jVar != null && (str4 = jVar.f25967c.f22882p) != null) {
                strL = str4;
            }
            if (strL == null && cVar != null && eVar != null) {
                long j = cVar.f22875h;
                n nVar = g0.f588c;
                if (j < System.currentTimeMillis() + g0.f586a) {
                    long j10 = cVar.f22874g;
                    long jMin = Math.min(((cVar.f22875h - j10) / ((long) 5)) + j10, System.currentTimeMillis() + g0.f586a);
                    m mVarA = a0.a(eVar);
                    strL = mVarA != null ? mVarA.l(jMin, eVar) : null;
                }
            }
            if (!showDescriptionView.F && (showDescriptionView.J || !showDescriptionView.E)) {
                r rVar2 = r.f5602a;
            } else if (strL == null || g3.f26767w0.l(true)) {
                showDescriptionView.f33827w.setVisibility(showDescriptionView.F ? 4 : 8);
                r rVar3 = r.f5602a;
            } else {
                showDescriptionView.f33827w.setVisibility(0);
                ImageView imageView = showDescriptionView.f33827w;
                y2.d dVarA = y2.a.a(imageView.getContext());
                g.a aVar = new g.a(imageView.getContext());
                aVar.f23766c = strL;
                aVar.d(imageView);
                aVar.b(true);
                aVar.f23769f = m3.b.a(k.C(new k3.b[]{new lh.c()}));
                dVarA.a(aVar.a());
            }
        }
        if (str != null && ((Boolean) showDescriptionView.S.getValue()).booleanValue()) {
            TextView textView4 = showDescriptionView.j;
            if (textView4 != null) {
                textView4.setVisibility(0);
                r rVar4 = r.f5602a;
            }
            TextView textView5 = showDescriptionView.j;
            if (textView5 != null) {
                textView5.setText(str);
                r rVar5 = r.f5602a;
            }
        }
        Integer numValueOf2 = (!((Boolean) showDescriptionView.S.getValue()).booleanValue() || cVar == null || (i12 = cVar.f22873f) <= 0) ? null : Integer.valueOf(i12);
        if (!((Boolean) showDescriptionView.S.getValue()).booleanValue()) {
            numValueOf = null;
        } else if (cVar != null && (i11 = cVar.f22881o) > 0) {
            numValueOf = Integer.valueOf(i11);
        } else if (jVar == null || !l.a(jVar.f25978o, Boolean.TRUE)) {
            numValueOf = null;
        } else {
            numValueOf = 18;
        }
        if (numValueOf2 != null || numValueOf != null) {
            if (numValueOf == null || showDescriptionView.f33821p != null) {
                if (numValueOf2 != null) {
                    showDescriptionView.f33820o.setText(String.valueOf(numValueOf2));
                    showDescriptionView.f33820o.setVisibility(0);
                }
                if (numValueOf != null) {
                    TextView textView6 = showDescriptionView.f33821p;
                    if (textView6 != null) {
                        textView6.setText(numValueOf + "+");
                        r rVar6 = r.f5602a;
                    }
                    TextView textView7 = showDescriptionView.f33821p;
                    if (textView7 != null) {
                        textView7.setVisibility(0);
                        r rVar7 = r.f5602a;
                    }
                }
            } else {
                ArrayList arrayListV = k.v(new String[]{numValueOf2 != null ? String.valueOf(numValueOf2) : null, numValueOf + "+"});
                TextView textView8 = showDescriptionView.f33820o;
                boolean z11 = m1.f35931a;
                textView8.setText(m1.r(arrayListV, null, m1.c(R.attr.fg_normal, showDescriptionView.getContext()), m1.c(R.attr.bg_light, showDescriptionView.getContext()), Double.valueOf(0.4d), null, 146));
                showDescriptionView.f33820o.setVisibility(0);
            }
        }
        String strA = "";
        if (cVar != null && cVar.f22875h > 0 && ((Boolean) showDescriptionView.S.getValue()).booleanValue() && showDescriptionView.f33822q != null) {
            Resources resources = showDescriptionView.getResources();
            int i14 = ((int) (cVar.f22875h / 1000)) - ((int) (cVar.f22874g / 1000));
            String[] strArr = j1.f35910n;
            boolean z12 = i14 < 0;
            if (z12) {
                i14 = -i14;
            }
            int i15 = i14 / 60;
            int i16 = i15 / 60;
            int i17 = i15 % 60;
            if (i16 == 0 && i17 == 0) {
                strD2 = null;
            } else {
                if (i16 > 0) {
                    String strF = androidx.appcompat.view.menu.r.f(i16, "");
                    String str5 = strArr[1];
                    if (str5 == null) {
                        str5 = resources.getString(R.string.hours).charAt(0) + "";
                        strArr[1] = str5;
                    }
                    strD = a9.b.c(strF, str5, " ");
                } else {
                    strD = "";
                }
                if (i17 < 10 && i16 > 0) {
                    strD = a9.a.d(strD, "0");
                }
                String str6 = strD + i17;
                String str7 = strArr[2];
                if (str7 == null) {
                    str7 = resources.getString(R.string.minutes).charAt(0) + "";
                    strArr[2] = str7;
                }
                strD2 = a9.a.d(str6, str7);
                if (z12) {
                    strD2 = y.e(aw.ky, strD2);
                }
            }
            if (strD2 != null) {
                showDescriptionView.f33822q.setText(strD2);
                showDescriptionView.f33822q.setVisibility(0);
            }
        }
        if (cVar != null && cVar.f22883q > 1.0d && ((Boolean) showDescriptionView.S.getValue()).booleanValue()) {
            TextView textView9 = showDescriptionView.f33823r;
            if (textView9 != null) {
                DecimalFormat decimalFormat = new DecimalFormat("#.#");
                decimalFormat.setDecimalSeparatorAlwaysShown(true);
                decimalFormat.setMinimumFractionDigits(1);
                textView9.setText(decimalFormat.format(cVar.f22883q));
                r rVar8 = r.f5602a;
            }
            TextView textView10 = showDescriptionView.f33823r;
            if (textView10 != null) {
                textView10.setVisibility(0);
                r rVar9 = r.f5602a;
            }
        }
        if (cVar != null && ((Boolean) showDescriptionView.S.getValue()).booleanValue()) {
            List<String> listG = cVar.g();
            if (listG == null) {
                listG = list3;
            }
            List<String> list4 = listG;
            List<String> listH = cVar.h();
            if (listH != null) {
                list3 = listH;
            }
            ArrayList arrayListL0 = s.l0(list3, list4);
            if (arrayListL0.isEmpty()) {
                arrayListL0 = null;
            }
            if (arrayListL0 != null) {
                ArrayList arrayList = new ArrayList();
                int size = arrayListL0.size();
                int i18 = 0;
                while (i18 < size) {
                    Object obj = arrayListL0.get(i18);
                    i18++;
                    if (!((Set) og.k.f30049d.getValue()).contains((String) obj)) {
                        arrayList.add(obj);
                    }
                }
                ArrayList arrayList2 = !arrayList.isEmpty() ? arrayList : null;
                if (arrayList2 != null) {
                    showDescriptionView.f33824s.setVisibility(0);
                    showDescriptionView.f33824s.setText(s.h0(arrayList2, " · ", null, null, null, 62));
                    r rVar10 = r.f5602a;
                }
            }
            List<String> listF = cVar.f();
            if (listF != null) {
                if (listF.isEmpty()) {
                    listF = null;
                }
                if (listF != null) {
                    showDescriptionView.f33825t.setVisibility(0);
                    showDescriptionView.f33825t.setText(s.h0(listF, ". ", null, null, null, 62));
                    r rVar11 = r.f5602a;
                }
            }
            List<String> listJ = cVar.j();
            if (listJ != null) {
                if (listJ.isEmpty()) {
                    listJ = null;
                }
                if (listJ != null) {
                    showDescriptionView.u.setVisibility(0);
                    showDescriptionView.u.setText(s.h0(listJ, ". ", null, null, null, 62));
                    r rVar12 = r.f5602a;
                }
            }
        }
        if (jg.d.f25667a) {
            TextView textView11 = showDescriptionView.f33816k;
            if (textView11 != null) {
                textView11.setVisibility(0);
                r rVar13 = r.f5602a;
            }
            TextView textView12 = showDescriptionView.f33816k;
            if (textView12 != null) {
                if (cVar != null) {
                    String[] strArr2 = xa.k.f36809a;
                    ah.a.f(20542828576768L, strArr2);
                    strA = ah.a.f(20560008445952L, strArr2);
                } else if (hVar != null) {
                    strA = jg.d.a();
                }
                textView12.setText(strA);
                r rVar14 = r.f5602a;
            }
        } else if (showDescriptionView.f33816k != null && ((Boolean) showDescriptionView.S.getValue()).booleanValue()) {
            if (hVar == null || (strK = hVar.k()) == null) {
                str3 = cVar != null ? cVar.f22868a : null;
            } else {
                str3 = strK;
            }
            if (str3 != null) {
                showDescriptionView.f33816k.setVisibility(0);
                showDescriptionView.f33816k.setText(str3);
            } else {
                showDescriptionView.f33816k.setVisibility(8);
            }
        }
        if (showDescriptionView.f33819n != null) {
            if (!((Boolean) showDescriptionView.S.getValue()).booleanValue() || cVar == null || cVar.n()) {
                showDescriptionView.f33819n.setVisibility(8);
            } else {
                showDescriptionView.f33819n.setVisibility(0);
                showDescriptionView.f33819n.setText(cVar.c());
            }
        }
        if (!xc.n.J(str2)) {
            showDescriptionView.f33826v.setVisibility(0);
            showDescriptionView.f33826v.setText(str2);
            showDescriptionView.f33826v.scrollTo(0, 0);
        }
        View view2 = showDescriptionView.f33818m;
        if (view2 != null) {
            if (showDescriptionView.f33820o.getVisibility() == 0 || (((textView = showDescriptionView.f33821p) != null && textView.getVisibility() == 0) || (((textView2 = showDescriptionView.f33823r) != null && textView2.getVisibility() == 0) || ((textView3 = showDescriptionView.f33822q) != null && textView3.getVisibility() == 0)))) {
                i13 = 0;
            }
            view2.setVisibility(i13);
            r rVar15 = r.f5602a;
        }
        View view3 = showDescriptionView.B;
        if (view3 != null) {
            view3.setVisibility(showDescriptionView.f33824s.getVisibility());
            r rVar16 = r.f5602a;
        }
        View view4 = showDescriptionView.C;
        if (view4 != null) {
            view4.setVisibility(showDescriptionView.f33825t.getVisibility());
            r rVar17 = r.f5602a;
        }
        View view5 = showDescriptionView.D;
        if (view5 != null) {
            view5.setVisibility(showDescriptionView.u.getVisibility());
            r rVar18 = r.f5602a;
        }
        List list5 = list;
        if (list5 != null && !list5.isEmpty() && (listView2 = showDescriptionView.f33828x) != null) {
            listView2.setVisibility(0);
            a aVar2 = (a) showDescriptionView.f33828x.getAdapter();
            if (aVar2 == null) {
                aVar2 = new a(showDescriptionView.getContext(), 0);
                showDescriptionView.f33828x.setAdapter((ListAdapter) aVar2);
            }
            aVar2.clear();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                fg.c cVar2 = (fg.c) it.next();
                aVar2.add(new o(j1.f(cVar2.f22874g, j1.f35898a), cVar2.e(), j1.d(cVar2.f22874g, showDescriptionView.getResources())));
            }
        }
        List list6 = list2;
        if (list6 != null && !list6.isEmpty() && (listView = showDescriptionView.f33829y) != null) {
            listView.setVisibility(0);
            a aVar3 = (a) showDescriptionView.f33829y.getAdapter();
            if (aVar3 == null) {
                aVar3 = new a(showDescriptionView.getContext(), 0);
                showDescriptionView.f33829y.setAdapter((ListAdapter) aVar3);
            }
            aVar3.clear();
            Iterator it2 = list2.iterator();
            while (it2.hasNext()) {
                fg.c cVar3 = (fg.c) it2.next();
                aVar3.add(new o(j1.f(cVar3.f22874g, j1.f35898a), cVar3.e(), j1.d(cVar3.f22874g, showDescriptionView.getResources())));
            }
        }
        if (z10 || ((Boolean) showDescriptionView.T.getValue()).booleanValue()) {
            return;
        }
        if (showDescriptionView.K && l.a(showDescriptionView.H, Boolean.TRUE) && eVar != null) {
            e2.f(e2.f761a, new pc.a() { // from class: rh.r
                @Override // pc.a
                public final Object invoke() {
                    int i19 = ShowDescriptionView.U;
                    Integer numValueOf3 = Integer.valueOf(i10);
                    ShowDescriptionView showDescriptionView2 = this.f32241a;
                    if (!showDescriptionView2.j(eVar, cVar, hVar, numValueOf3)) {
                        showDescriptionView2.e();
                    }
                    return cc.r.f5602a;
                }
            });
        } else {
            showDescriptionView.e();
        }
    }

    /* JADX WARN: Code duplicated, block: B:28:0x003c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x003e A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x003f  */
    public static void b(final ShowDescriptionView showDescriptionView, final Object obj, pc.a aVar, int i10) {
        int iIncrementAndGet;
        Boolean bool;
        final boolean z10 = (i10 & 2) == 0;
        final boolean z11 = (i10 & 4) == 0;
        final pc.a aVar2 = (i10 & 8) != 0 ? null : aVar;
        AtomicInteger atomicInteger = showDescriptionView.f33814h;
        if (obj == null) {
            return;
        }
        n nVar = g0.f588c;
        if (z11) {
            iIncrementAndGet = atomicInteger.incrementAndGet();
        } else if (z10) {
            WeakReference<Object> weakReference = showDescriptionView.M;
            if (l.a(weakReference != null ? weakReference.get() : null, obj)) {
                iIncrementAndGet = atomicInteger.get();
            } else if (z10) {
                return;
            } else {
                iIncrementAndGet = atomicInteger.incrementAndGet();
            }
        } else if (z10) {
            return;
        } else {
            iIncrementAndGet = atomicInteger.incrementAndGet();
        }
        final int i11 = iIncrementAndGet;
        if (!z10) {
            if (showDescriptionView.K && showDescriptionView.H == null) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    bool = ((!showDescriptionView.I || g3.f26781y3.l(true)) && !showDescriptionView.J && g3.f26743r4.l(true)) ? Boolean.TRUE : Boolean.FALSE;
                } else {
                    bool = Boolean.FALSE;
                }
                showDescriptionView.H = bool;
            }
            showDescriptionView.f();
        }
        n nVar2 = g0.f588c;
        Integer num = 50;
        g0.c(num.longValue(), new pc.a() { // from class: rh.o
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r0v10, types: [T, ng.h] */
            /* JADX WARN: Type inference failed for: r0v20, types: [T, java.util.List] */
            /* JADX WARN: Type inference failed for: r0v49, types: [T, ng.e] */
            /* JADX WARN: Type inference failed for: r0v58, types: [T, fg.c] */
            /* JADX WARN: Type inference failed for: r0v63, types: [T, fg.c] */
            /* JADX WARN: Type inference failed for: r1v12, types: [T, fg.c] */
            /* JADX WARN: Type inference failed for: r1v16, types: [T, java.lang.String] */
            /* JADX WARN: Type inference failed for: r2v1, types: [T, java.lang.Object] */
            @Override // pc.a
            public final Object invoke() {
                Object obj2;
                Object obj3;
                pc.a aVar3;
                int i12;
                pc.a aVar4;
                long jT;
                long j;
                T t10;
                String strDisplayName;
                ShowDescriptionView showDescriptionView2 = showDescriptionView;
                int i13 = showDescriptionView2.f33814h.get();
                int i14 = i11;
                if (i14 != i13) {
                    return cc.r.f5602a;
                }
                WeakReference<Object> weakReference2 = showDescriptionView2.M;
                if (weakReference2 != null) {
                    obj2 = weakReference2.get();
                    obj3 = null;
                } else {
                    obj2 = null;
                    obj3 = null;
                }
                ?? r10 = obj;
                boolean zA = kotlin.jvm.internal.l.a(obj2, r10);
                boolean z12 = z10;
                if (zA && !z12 && !z11) {
                    return cc.r.f5602a;
                }
                showDescriptionView2.M = new WeakReference<>(r10);
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                a0Var.f27018a = r10 instanceof fg.c ? (fg.c) r10 : obj3;
                kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                kotlin.jvm.internal.a0 a0Var3 = new kotlin.jvm.internal.a0();
                kotlin.jvm.internal.a0 a0Var4 = new kotlin.jvm.internal.a0();
                kotlin.jvm.internal.a0 a0Var5 = new kotlin.jvm.internal.a0();
                kotlin.jvm.internal.a0 a0Var6 = new kotlin.jvm.internal.a0();
                kotlin.jvm.internal.a0 a0Var7 = new kotlin.jvm.internal.a0();
                boolean z13 = r10 instanceof ng.i;
                pc.a aVar5 = aVar2;
                if (z13) {
                    HashSet hashSet = ((ng.i) r10).f29075k;
                    Object objD0 = hashSet != null ? dc.s.d0(hashSet) : null;
                    a0Var4.f27018a = objD0 instanceof ng.h ? (ng.h) objD0 : 0;
                    aVar4 = aVar5;
                    i12 = -1;
                } else {
                    if (r10 instanceof ng.e) {
                        a0Var3.f27018a = r10;
                        a0Var2.f27018a = ((ng.e) r10).displayName();
                        if (((ng.e) a0Var3.f27018a).f29052k) {
                            cc.n nVar3 = g0.f588c;
                            aVar3 = aVar5;
                            jT = (long) (3600000 * ((double) ((int) g3.f26660c4.t(true))));
                        } else {
                            aVar3 = aVar5;
                            jT = 0;
                        }
                        e2.f761a.getClass();
                        ?? U2 = i0.u(e2.f765e, (ng.e) a0Var3.f27018a, false, jT, 2);
                        a0Var4.f27018a = U2;
                        if (jT != 0 || U2.x()) {
                            i12 = -1;
                        } else {
                            if (showDescriptionView2.f33828x != null) {
                                v0 v0Var = e2.f766f;
                                ng.e eVar = (ng.e) a0Var3.f27018a;
                                j = 1;
                                int i15 = showDescriptionView2.f33809c;
                                if (i15 == -1) {
                                    i15 = eVar.f29052k ? showDescriptionView2.f33810d : 0;
                                }
                                i12 = -1;
                                a0Var5.f27018a = v0Var.h(eVar, i15, ((ng.h) a0Var4.f27018a).u() + 1);
                            } else {
                                j = 1;
                                i12 = -1;
                            }
                            if (showDescriptionView2.f33829y != null) {
                                v0 v0Var2 = e2.f766f;
                                ng.e eVar2 = (ng.e) a0Var3.f27018a;
                                int i16 = showDescriptionView2.f33810d;
                                long jV = ((ng.h) a0Var4.f27018a).v() - j;
                                v0Var2.getClass();
                                a0Var6.f27018a = (eVar2 == null || i16 < 1) ? dc.u.f21755a : v0.j(v0Var2, eVar2, jV, (h0.s(3) * ((long) i16)) + jV, i16, false, 16);
                            }
                        }
                    } else {
                        aVar3 = aVar5;
                        i12 = -1;
                        if (r10 instanceof ng.h) {
                            a0Var4.f27018a = r10;
                        } else if (r10 instanceof jh.j) {
                            a0Var7.f27018a = r10;
                            jh.j jVar = (jh.j) r10;
                            a0Var.f27018a = jVar.f25967c;
                            aVar4 = aVar3;
                            p pVar = new p(aVar4, i14, showDescriptionView2);
                            og.m mVarB = a0.b(jVar);
                            if (mVarB != null) {
                                mVarB.B(jVar, pVar);
                            }
                            cc.n nVar4 = d0.f29914a;
                            d0.c((fg.c) a0Var.f27018a, pVar);
                        }
                    }
                    aVar4 = aVar3;
                }
                if (a0Var4.f27018a != 0) {
                    e2.f761a.getClass();
                    ?? H = i0.h(e2.f765e, ((ng.h) a0Var4.f27018a).f29064a);
                    a0Var3.f27018a = H;
                    if (H == 0 || (strDisplayName = H.displayName()) == null) {
                        t10 = strDisplayName;
                        t10 = (String) a0Var2.f27018a;
                    }
                    t10 = strDisplayName;
                    a0Var2.f27018a = t10;
                    if (!((ng.h) a0Var4.f27018a).x()) {
                        ?? r11 = ((ng.h) a0Var4.f27018a).f29073k;
                        if (r11 != 0) {
                            a0Var.f27018a = r11;
                        }
                        if (a0Var.f27018a == 0) {
                            v0 v0Var3 = e2.f766f;
                            ng.e eVar3 = (ng.e) a0Var3.f27018a;
                            long jU = ((ng.h) a0Var4.f27018a).u();
                            v0Var3.getClass();
                            ?? F = v0.f(jU, eVar3);
                            a0Var.f27018a = F;
                            ((ng.h) a0Var4.f27018a).f29073k = F;
                        }
                        fg.c cVar = (fg.c) a0Var.f27018a;
                        if (cVar != null) {
                            d0.c(cVar, new q(i14, 0, aVar4, showDescriptionView2));
                        }
                    }
                }
                if (z12) {
                    WeakReference<fg.c> weakReference3 = showDescriptionView2.N;
                    if (kotlin.jvm.internal.l.a(weakReference3 != null ? weakReference3.get() : null, a0Var.f27018a)) {
                        return cc.r.f5602a;
                    }
                }
                showDescriptionView2.N = new WeakReference<>(a0Var.f27018a);
                if (i14 != showDescriptionView2.f33814h.get()) {
                    return cc.r.f5602a;
                }
                cc.n nVar5 = g0.f588c;
                long jLongValue = Integer.valueOf(i12).longValue();
                t tVar = new t(r10, i14, showDescriptionView2, a0Var7, a0Var, a0Var4, a0Var2, a0Var5, a0Var6, a0Var3, z12);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(tVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(tVar, jLongValue);
                }
                return cc.r.f5602a;
            }
        });
    }

    public static void h(ShowDescriptionView showDescriptionView, boolean z10, int i10) {
        if ((i10 & 1) != 0) {
            z10 = false;
        }
        boolean z11 = (i10 & 2) == 0;
        showDescriptionView.I = z10;
        showDescriptionView.J = z11;
    }

    public static void i(ShowDescriptionView showDescriptionView, ng.e eVar) {
        showDescriptionView.getClass();
        g0.d(new t2(5, showDescriptionView, eVar));
    }

    public final void c(boolean z10) {
        String strE;
        TextView textView = this.f33826v;
        Semaphore semaphore = this.f33813g;
        if (semaphore.tryAcquire()) {
            try {
                this.M = null;
                d();
                if (!z10 && this.f33808b && (strE = h0.E(((fh.c) this.f33807a.getValue()).a(getContext(), isInTouchMode(), this.I))) != null) {
                    View view = this.f33817l;
                    if (view != null) {
                        view.setVisibility(0);
                    }
                    textView.setVisibility(0);
                    textView.setText(strE);
                    textView.scrollTo(0, 0);
                }
                if (z10 || !((Boolean) this.T.getValue()).booleanValue()) {
                    e();
                }
            } finally {
                semaphore.release();
            }
        }
    }

    public final void d() {
        ImageView imageView = this.f33827w;
        if (imageView != null) {
            imageView.setVisibility(this.F ? 4 : 8);
        }
        TextView textView = this.j;
        if (textView != null) {
            textView.setVisibility(8);
        }
        View view = this.f33817l;
        if (view != null) {
            view.setVisibility(8);
        }
        View view2 = this.f33818m;
        if (view2 != null) {
            view2.setVisibility(8);
        }
        this.f33820o.setVisibility(8);
        TextView textView2 = this.f33821p;
        if (textView2 != null) {
            textView2.setVisibility(8);
        }
        TextView textView3 = this.f33822q;
        if (textView3 != null) {
            textView3.setVisibility(8);
        }
        TextView textView4 = this.f33823r;
        if (textView4 != null) {
            textView4.setVisibility(8);
        }
        this.f33824s.setVisibility(8);
        this.f33825t.setVisibility(8);
        this.u.setVisibility(8);
        TextView textView5 = this.f33816k;
        if (textView5 != null) {
            textView5.setVisibility(8);
        }
        TextView textView6 = this.f33819n;
        if (textView6 != null) {
            textView6.setVisibility(8);
        }
        TextView textView7 = this.f33826v;
        textView7.setVisibility(8);
        textView7.setText("");
        ListView listView = this.f33828x;
        if (listView != null) {
            listView.setVisibility(8);
        }
        ListView listView2 = this.f33829y;
        if (listView2 != null) {
            listView2.setVisibility(8);
        }
        View view3 = this.B;
        if (view3 != null) {
            view3.setVisibility(8);
        }
        View view4 = this.C;
        if (view4 != null) {
            view4.setVisibility(8);
        }
        View view5 = this.D;
        if (view5 != null) {
            view5.setVisibility(8);
        }
    }

    public final void e() {
        View view;
        k();
        if (this.K && l.a(this.H, Boolean.TRUE) && (view = this.f33830z) != null) {
            view.setAlpha(0.0f);
        }
    }

    public void f() {
        ViewGroup viewGroup;
        ImageView imageView;
        ViewGroup.LayoutParams layoutParams;
        SurfaceView surfaceView;
        n nVar = new n(new f0(this, 16));
        if (this.K && l.a(this.H, Boolean.TRUE) && !this.Q) {
            this.Q = true;
            ViewGroup viewGroup2 = (ViewGroup) findViewById(R.id.media_holder);
            int codecForPreview = getCodecForPreview();
            if (codecForPreview == 1 || codecForPreview == 3 || codecForPreview == 6) {
                surfaceView = new SurfaceView(getContext());
            } else {
                surfaceView = new SafeVideoView(getContext(), null, 6);
                surfaceView.setClickable(false);
                surfaceView.setFocusable(false);
                surfaceView.setEnabled(false);
            }
            surfaceView.setZOrderMediaOverlay(true);
            surfaceView.setAlpha(0.0f);
            this.f33830z = surfaceView;
            viewGroup2.addView(surfaceView, new FrameLayout.LayoutParams(-1, ((Number) nVar.getValue()).intValue(), 17));
        }
        if (!this.P) {
            if (this.E && (imageView = this.f33827w) != null && (layoutParams = imageView.getLayoutParams()) != null) {
                layoutParams.height = ((Number) nVar.getValue()).intValue();
            }
            this.P = true;
        }
        if (this.f33830z == null || this.A != null || !l.a(g3.f26770w3.y(true), "num") || (viewGroup = (ViewGroup) findViewById(R.id.media_holder)) == null) {
            return;
        }
        TextView textView = new TextView(getContext());
        textView.setTextScaleX(0.8f);
        textView.setAlpha(0.8f);
        boolean z10 = m1.f35931a;
        textView.setTextSize(0, m1.d(R.attr.font_very_tiny, getContext()));
        textView.setShadowLayer(m1.m(1), 0.0f, 0.0f, -16777216);
        this.A = textView;
        viewGroup.addView(textView, new FrameLayout.LayoutParams(-2, -2, 8388693));
    }

    public int g() {
        return R.layout.show_desc_view_v;
    }

    public final int getCodecForPreview() {
        int iP = g3.f26749s4.p();
        if (iP == 1) {
            return 1;
        }
        int i10 = 3;
        if (iP != 3) {
            i10 = 5;
            if (iP != 5) {
                i10 = 6;
                if (iP != 6) {
                    return 1;
                }
            }
        }
        return i10;
    }

    public final boolean getDescriptionManualScrollAllowed() {
        return this.G;
    }

    public final View getHolder() {
        return this.f33815i;
    }

    public final int getMaxNextShows() {
        return this.f33810d;
    }

    public final int getMaxPrevShows() {
        return this.f33809c;
    }

    public final boolean getMediaSizeInitialized() {
        return this.P;
    }

    public final boolean getMediaVideoSizeInitialized() {
        return this.Q;
    }

    public final ImageView getPoster() {
        return this.f33827w;
    }

    public final boolean getPosterAllowed() {
        return this.E;
    }

    public final boolean getPosterAllowedAlways() {
        return this.F;
    }

    public final Boolean getShowVideoPreview() {
        return this.H;
    }

    public final boolean getShowVodPath() {
        return this.f33811e;
    }

    public final boolean getValidateNumOfConnectionsForPreview() {
        return this.L;
    }

    public final View getVideoPreview() {
        return this.f33830z;
    }

    public final boolean getVideoPreviewAllowed() {
        return this.K;
    }

    public final boolean getWithHints() {
        return this.f33808b;
    }

    public final boolean get_largePreview() {
        return this.O;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001d  */
    /* JADX WARN: Code duplicated, block: B:13:0x0024  */
    /* JADX WARN: Code duplicated, block: B:16:0x0029  */
    /* JADX WARN: Code duplicated, block: B:20:0x003b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:21:0x003d  */
    /* JADX WARN: Code duplicated, block: B:23:0x004c  */
    /* JADX WARN: Code duplicated, block: B:25:0x0057 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x0059  */
    /* JADX WARN: Code duplicated, block: B:50:0x00aa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:51:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:56:0x00db  */
    /* JADX WARN: Code duplicated, block: B:58:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:9:0x001b  */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x00b6, code lost:
    
        if (r15.intValue() != r11.f33814h.get()) goto L53;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final boolean j(ng.e r12, fg.c r13, ng.h r14, java.lang.Integer r15) {
        /*
            Method dump skipped, instruction units count: 243
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: studio.scillarium.ottnavigator.ui.views.ShowDescriptionView.j(ng.e, fg.c, ng.h, java.lang.Integer):boolean");
    }

    public final void k() {
        if (this.f33830z == null) {
            return;
        }
        this.f33814h.incrementAndGet();
        n nVar = g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        e eVar = new e();
        if (l.a(Looper.getMainLooper(), Looper.myLooper())) {
            eVar.run();
        } else if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(eVar);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(eVar, jLongValue);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        k();
        h hVar = this.f33812f;
        if (hVar != null) {
            hVar.b();
        }
        this.f33812f = null;
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        if (i10 != 0) {
            k();
        }
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z10) {
        super.onWindowFocusChanged(z10);
        if (z10) {
            return;
        }
        k();
    }

    public final void setDescriptionManualScrollAllowed(boolean z10) {
        this.G = z10;
    }

    public void setLargePreview(boolean z10) {
        this.O = z10;
    }

    public final void setMaxNextShows(int i10) {
        this.f33810d = i10;
    }

    public final void setMaxPrevShows(int i10) {
        this.f33809c = i10;
    }

    public final void setMediaSizeInitialized(boolean z10) {
        this.P = z10;
    }

    public final void setMediaVideoSizeInitialized(boolean z10) {
        this.Q = z10;
    }

    public final void setPosterAllowed(boolean z10) {
        this.E = z10;
    }

    public final void setPosterAllowedAlways(boolean z10) {
        this.F = z10;
    }

    public final void setShowVideoPreview(Boolean bool) {
        this.H = bool;
    }

    public final void setShowVodPath(boolean z10) {
        this.f33811e = z10;
    }

    public final void setValidateNumOfConnectionsForPreview(boolean z10) {
        this.L = z10;
    }

    public final void setVideoPreview(View view) {
        this.f33830z = view;
    }

    public final void setVideoPreviewAllowed(boolean z10) {
        this.K = z10;
    }

    public final void setWithHints(boolean z10) {
        this.f33808b = z10;
    }

    public final void set_largePreview(boolean z10) {
        this.O = z10;
    }
}
