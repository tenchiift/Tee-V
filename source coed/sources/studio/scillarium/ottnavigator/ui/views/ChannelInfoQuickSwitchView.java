package studio.scillarium.ottnavigator.ui.views;

import ag.g0;
import ah.e2;
import ah.i0;
import ah.p0;
import ah.v1;
import android.content.Context;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import cc.j;
import cc.n;
import cc.o;
import ch.f;
import dc.e0;
import dc.s;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import kg.g3;
import kotlin.jvm.internal.l;
import ng.e;
import nh.u;
import og.b0;
import og.i;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class ChannelInfoQuickSwitchView extends FrameLayout {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ int f33673f = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public u f33674a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f33675b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public b f33676c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f33677d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f33678e;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ViewGroup f33679a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f33680b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33681c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33682d;

        public a(ViewGroup viewGroup) {
            this.f33679a = viewGroup;
            ChannelIconView channelIconView = (ChannelIconView) viewGroup.findViewById(R.id.channel_icon);
            this.f33680b = channelIconView;
            this.f33681c = (TextView) viewGroup.findViewById(R.id.channel_name);
            this.f33682d = (TextView) viewGroup.findViewById(R.id.current_show);
            channelIconView.setBackground(null);
        }
    }

    public final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f33683a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f33684b = true;

        public b(e eVar) {
            this.f33683a = eVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            String str;
            if (this.f33684b) {
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView = ChannelInfoQuickSwitchView.this;
                u uVar = channelInfoQuickSwitchView.f33674a;
                if (uVar == null) {
                    uVar = null;
                }
                String str2 = uVar.f29190b.f29043a;
                e eVar = this.f33683a;
                if (!l.a(str2, eVar.f29043a)) {
                    b0.a(ah.a.f(207872122159104L, k.f36809a), new Object[0]);
                    u uVar2 = channelInfoQuickSwitchView.f33674a;
                    if (uVar2 == null) {
                        uVar2 = null;
                    }
                    PlayerActivity playerActivity = uVar2.f29189a;
                    ng.c cVarB = channelInfoQuickSwitchView.b();
                    if (cVarB == null) {
                        cVarB = eVar.f29048f;
                    }
                    if (cVarB != null) {
                        str = cVarB.f29019c;
                    } else {
                        ng.c cVar = eVar.f29048f;
                        str = cVar != null ? cVar.f29019c : null;
                    }
                    PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                }
                channelInfoQuickSwitchView.f33676c = null;
                channelInfoQuickSwitchView.f33675b = -1;
                u uVar3 = channelInfoQuickSwitchView.f33674a;
                if (uVar3 == null) {
                    uVar3 = null;
                }
                ChannelInfoQuickSwitchView channelInfoQuickSwitchView2 = uVar3.f29189a.u;
                (channelInfoQuickSwitchView2 != null ? channelInfoQuickSwitchView2 : null).a(true);
            }
        }
    }

    public final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ImageView f33686a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f33687b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final View f33688c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33689d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f33690e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final a f33691f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final a f33692g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final a f33693h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final a f33694i;

        public c(ChannelInfoQuickSwitchView channelInfoQuickSwitchView) {
            this.f33686a = (ImageView) channelInfoQuickSwitchView.findViewById(R.id.poster);
            this.f33687b = (ChannelIconView) channelInfoQuickSwitchView.findViewById(R.id.channel_info_icon);
            this.f33688c = channelInfoQuickSwitchView.findViewById(R.id.selected_channel);
            this.f33689d = (TextView) channelInfoQuickSwitchView.findViewById(R.id.channel_info_name);
            this.f33690e = (TextView) channelInfoQuickSwitchView.findViewById(R.id.channel_info_current_show);
            this.f33691f = new a((ViewGroup) channelInfoQuickSwitchView.findViewById(R.id.prev_p2));
            this.f33692g = new a((ViewGroup) channelInfoQuickSwitchView.findViewById(R.id.prev_p1));
            this.f33693h = new a((ViewGroup) channelInfoQuickSwitchView.findViewById(R.id.next_p1));
            this.f33694i = new a((ViewGroup) channelInfoQuickSwitchView.findViewById(R.id.next_p2));
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33695a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ChannelInfoQuickSwitchView f33696b;

        public d(WeakReference weakReference, ChannelInfoQuickSwitchView channelInfoQuickSwitchView) {
            this.f33695a = weakReference;
            this.f33696b = channelInfoQuickSwitchView;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                View view = (View) this.f33695a.get();
                if (view != null && view.isAttachedToWindow()) {
                    this.f33696b.setVisibility(8);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public ChannelInfoQuickSwitchView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f33675b = -1;
        this.f33677d = new n(new f(this, 11));
        View.inflate(context, R.layout.channel_info_quickswitch, this);
        if (g3.f26665d4.l(true)) {
            findViewById(R.id.channel_info_qs__bg).setBackgroundColor(0);
        }
    }

    public final void a(boolean z10) {
        if (d()) {
            b bVar = this.f33676c;
            if (bVar != null) {
                bVar.f33684b = false;
            }
            if (bVar != null) {
                u uVar = this.f33674a;
                if (uVar == null) {
                    uVar = null;
                }
                ((lh.e) uVar.f29189a.f33403q.getValue()).removeCallbacks(bVar);
            }
            this.f33676c = null;
        }
        if (z10) {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            d dVar = new d(new WeakReference(this), this);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(dVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
            }
        }
    }

    public final ng.c b() {
        boolean zL;
        ng.c cVarG;
        Boolean bool = p0.f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = g3.f26666e0.l(true);
            p0.f956a = Boolean.valueOf(zL);
        }
        if (zL || g3.L1.l(true)) {
            return (ng.c) ng.b.f29013b.getValue();
        }
        u uVar = this.f33674a;
        if (uVar == null) {
            uVar = null;
        }
        Bread bread = uVar.f29193e;
        if (bread != null && (cVarG = bread.G()) != null) {
            if (cVarG.f29017a == i.Recent) {
                cVarG = null;
            }
            if (cVarG != null) {
                return cVarG;
            }
        }
        u uVar2 = this.f33674a;
        e eVar = (uVar2 != null ? uVar2 : null).f29190b;
        e2.f761a.getClass();
        e2.f769i.getClass();
        return (!v1.h(eVar) || ((int) g3.P0.t(true)) < 0) ? eVar.f29048f : (ng.c) ng.b.f29012a.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final o<e, Integer, List<e>> c(boolean z10) {
        int iIndexOf;
        ng.c cVarB = b();
        j jVar = null;
        if (cVarB != null) {
            e2.f761a.getClass();
            int size = 0;
            List listL = i0.l(e2.f765e, cVarB, false, 62);
            List list = listL;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                e2.f761a.getClass();
                if (!e2.f765e.f828f.a((e) obj)) {
                    arrayList.add(obj);
                }
            }
            if (arrayList.size() >= 2) {
                int i10 = this.f33675b;
                Integer numValueOf = Integer.valueOf(i10);
                if (i10 == -1) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    iIndexOf = numValueOf.intValue();
                } else {
                    u uVar = this.f33674a;
                    if (uVar == null) {
                        uVar = null;
                    }
                    iIndexOf = arrayList.indexOf(uVar.f29190b);
                }
                if (iIndexOf == -1 || (iIndexOf >= 0 && iIndexOf < arrayList.size())) {
                    if (z10) {
                        if (iIndexOf == -1) {
                            u uVar2 = this.f33674a;
                            if (uVar2 == null) {
                                uVar2 = null;
                            }
                            int iIndexOf2 = listL.indexOf(uVar2.f29190b);
                            if (iIndexOf2 != -1) {
                                ArrayList arrayListL0 = s.l0(s.s0(list, iIndexOf2), s.W(list, iIndexOf2 + 1));
                                int size2 = arrayListL0.size();
                                int i11 = 0;
                                while (i11 < size2) {
                                    Object obj2 = arrayListL0.get(i11);
                                    i11++;
                                    e eVar = (e) obj2;
                                    Integer numValueOf2 = Integer.valueOf(arrayList.indexOf(eVar));
                                    j jVar2 = new j(eVar, numValueOf2);
                                    if (numValueOf2.intValue() != -1) {
                                        jVar = jVar2;
                                        break;
                                    }
                                }
                                if (jVar != null) {
                                    size = ((Number) jVar.f5589b).intValue();
                                }
                            }
                        } else {
                            int i12 = iIndexOf + 1;
                            if (i12 < arrayList.size()) {
                                size = i12;
                            }
                        }
                    } else if (iIndexOf == -1) {
                        u uVar3 = this.f33674a;
                        if (uVar3 == null) {
                            uVar3 = null;
                        }
                        int iIndexOf3 = listL.indexOf(uVar3.f29190b);
                        if (iIndexOf3 != -1) {
                            Iterator it = new e0(s.l0(s.s0(list, iIndexOf3), s.W(list, iIndexOf3 + 1))).iterator();
                            while (true) {
                                ListIterator<T> listIterator = ((e0.a) it).f21727a;
                                if (!listIterator.hasPrevious()) {
                                    break;
                                }
                                e eVar2 = (e) listIterator.previous();
                                Integer numValueOf3 = Integer.valueOf(arrayList.indexOf(eVar2));
                                j jVar3 = new j(eVar2, numValueOf3);
                                if (numValueOf3.intValue() != -1) {
                                    jVar = jVar3;
                                    break;
                                }
                            }
                            if (jVar != null) {
                                size = ((Number) jVar.f5589b).intValue();
                            }
                        }
                    } else {
                        size = iIndexOf - 1;
                        if (size < 0) {
                            size = arrayList.size() - 1;
                        }
                    }
                    return new o(arrayList.get(size), Integer.valueOf(size), arrayList);
                }
            }
        }
        return null;
    }

    public final boolean d() {
        return this.f33676c != null;
    }
}
