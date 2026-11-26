package studio.scillarium.ottnavigator.ui.views;

import a9.b;
import ag.g0;
import ah.e2;
import ah.i4;
import ah.p0;
import ah.u1;
import ah.v1;
import ah.y0;
import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import cc.n;
import com.applovin.impl.e9;
import com.google.android.material.datepicker.q;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.ramotion.fluidslider.FluidSlider;
import dc.a;
import fg.c;
import java.util.Arrays;
import java.util.Locale;
import java.util.Map;
import jg.d;
import kg.g3;
import kg.v0;
import kotlin.jvm.internal.l;
import ng.e;
import ng.h;
import nh.u;
import og.i0;
import og.j;
import oh.y3;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.CastProxy;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import uc.f;
import vh.b0;
import vh.j1;
import vh.m1;
import vh.p;

/* JADX INFO: loaded from: classes4.dex */
public final class PlayerHud extends FrameLayout {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final /* synthetic */ int f33750v = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public TextView f33751a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public TextView f33752b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ChannelIconView f33753c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public TextView f33754d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FollowingShowView f33755e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View f33756f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public FluidSlider f33757g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f33758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f33759i;
    public View j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f33760k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f33761l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TextView f33762m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TextView f33763n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TextView f33764o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CurrentShowView f33765p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CastProxy f33766q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final boolean f33767r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public PlayerActivity f33768s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public u f33769t;
    public boolean u;

    public PlayerHud(Context context, AttributeSet attributeSet) {
        boolean zL;
        super(context, attributeSet, 0);
        Boolean bool = p0.f956a;
        if (bool != null) {
            zL = bool.booleanValue();
        } else {
            zL = g3.f26666e0.l(true);
            p0.f956a = Boolean.valueOf(zL);
        }
        this.f33767r = zL || ((int) g3.f26778y0.t(true)) < 0;
        c();
    }

    public final void a() {
        removeAllViews();
        c();
        PlayerActivity playerActivity = this.f33768s;
        if (playerActivity == null) {
            playerActivity = null;
        }
        u uVar = this.f33769t;
        if (uVar == null) {
            uVar = null;
        }
        b(uVar, playerActivity);
        e();
        u uVar2 = this.f33769t;
        PlayerActivity playerActivity2 = (uVar2 != null ? uVar2 : null).f29189a;
        int i10 = PlayerActivity.O;
        playerActivity2.w(true);
    }

    public final void b(u uVar, PlayerActivity playerActivity) {
        this.f33768s = playerActivity;
        this.f33769t = uVar;
        FollowingShowView followingShowView = this.f33755e;
        if (followingShowView != null) {
            followingShowView.f33702d = uVar;
        }
        g(uVar.f29194f);
        j.b(playerActivity, this.f33766q);
        d(0L);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void c() {
        int i10;
        ViewGroup.LayoutParams layoutParams;
        View view;
        int i11 = 1;
        int iT = (int) g3.f26657c1.t(true);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        switch (iT) {
            case 1:
                i10 = R.layout.player_hud_1;
                break;
            case 2:
            default:
                i10 = R.layout.player_hud_2;
                break;
            case 3:
                i10 = R.layout.player_hud_3;
                break;
            case 4:
                i10 = R.layout.player_hud_4;
                break;
            case 5:
            case 6:
                i10 = R.layout.player_hud_5;
                break;
            case 7:
            case 8:
                i10 = R.layout.player_hud_7;
                break;
        }
        View viewInflate = layoutInflaterFrom.inflate(i10, (ViewGroup) this, false);
        this.f33751a = (TextView) viewInflate.findViewById(R.id.title);
        this.f33764o = (TextView) viewInflate.findViewById(R.id.player_hud_current_desc);
        this.f33752b = (TextView) viewInflate.findViewById(R.id.current_time);
        this.f33753c = (ChannelIconView) viewInflate.findViewById(R.id.channel_icon_view);
        this.f33754d = (TextView) viewInflate.findViewById(R.id.stream_quality_text);
        if (l.a(g3.f26770w3.y(true), "num")) {
            TextView textView = this.f33754d;
            if (textView == null) {
                textView = null;
            }
            boolean z10 = m1.f35931a;
            textView.setTextSize(0, m1.d(R.attr.font_tiny, getContext()));
        }
        this.f33765p = (CurrentShowView) viewInflate.findViewById(R.id.current_show);
        this.f33755e = (FollowingShowView) viewInflate.findViewById(R.id.following_show);
        this.f33756f = viewInflate.findViewById(R.id.spacer_for_seek);
        FluidSlider fluidSlider = (FluidSlider) viewInflate.findViewById(R.id.seek_bar);
        this.f33757g = fluidSlider;
        fluidSlider.setFocusable(false);
        FluidSlider fluidSlider2 = this.f33757g;
        if (fluidSlider2 == null) {
            fluidSlider2 = null;
        }
        fluidSlider2.setPositionListener(new a(this, 5));
        FluidSlider fluidSlider3 = this.f33757g;
        if (fluidSlider3 == null) {
            fluidSlider3 = null;
        }
        fluidSlider3.setBeginTrackingListener(new u1(this, 12));
        FluidSlider fluidSlider4 = this.f33757g;
        if (fluidSlider4 == null) {
            fluidSlider4 = null;
        }
        fluidSlider4.setEndTrackingListener(new y0(this, 11));
        View viewFindViewById = viewInflate.findViewById(R.id.video_heading_layer);
        this.f33760k = viewFindViewById;
        if ((iT == 6 || iT == 8) && viewFindViewById != null && (layoutParams = viewFindViewById.getLayoutParams()) != null) {
            ((FrameLayout.LayoutParams) layoutParams).gravity = 48;
        }
        this.f33761l = viewInflate.findViewById(R.id.video_footing_layer);
        n nVar = p.f35950a;
        int i12 = 2;
        if (p.i()) {
            for (View view2 : Arrays.asList(this.f33761l, this.f33760k)) {
                if (view2 != null) {
                    view2.setOnClickListener(new q(this, i12));
                    view2.setFocusable(false);
                    ViewGroup.LayoutParams layoutParams2 = view2.getLayoutParams();
                    ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams2 instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams2 : null;
                    if (marginLayoutParams != null) {
                        int i13 = marginLayoutParams.bottomMargin;
                        boolean z11 = m1.f35931a;
                        marginLayoutParams.bottomMargin = m1.m(4) + i13;
                        view2.setLayoutParams(marginLayoutParams);
                    }
                }
            }
        }
        this.f33762m = (TextView) viewInflate.findViewById(R.id.channel_title);
        this.f33763n = (TextView) viewInflate.findViewById(R.id.channel_number);
        View viewFindViewById2 = viewInflate.findViewById(R.id.video_switch_to_prev);
        this.f33758h = viewFindViewById2;
        if (viewFindViewById2 != null) {
            viewFindViewById2.setOnClickListener(new e9(this, i11));
        }
        View viewFindViewById3 = viewInflate.findViewById(R.id.video_switch_to_next);
        this.f33759i = viewFindViewById3;
        if (viewFindViewById3 != null) {
            viewFindViewById3.setOnClickListener(new y3(this, i11));
        }
        View viewFindViewById4 = viewInflate.findViewById(R.id.button_select_another);
        this.j = viewFindViewById4;
        int i14 = 3;
        if (viewFindViewById4 != null) {
            viewFindViewById4.setOnClickListener(new com.google.android.material.textfield.a(this, i14));
        }
        View view3 = this.j;
        if (view3 != null) {
            view3.setOnLongClickListener(new View.OnLongClickListener() { // from class: rh.h
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view4) {
                    PlayerHud playerHud = this.f32211a;
                    nh.u uVar = playerHud.f33769t;
                    if (uVar == null) {
                        uVar = null;
                    }
                    if (uVar.f29205r) {
                        boolean z12 = m1.f35931a;
                        PlayerActivity playerActivity = playerHud.f33768s;
                        if (playerActivity == null) {
                            playerActivity = null;
                        }
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        m1.B(playerActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.screen_is_locked), null);
                        return true;
                    }
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                        boolean z13 = m1.f35931a;
                        m1.C(playerHud, studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_premium), null);
                        return true;
                    }
                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings), (pc.a) null, 6);
                    for (Map.Entry entry : v0.c(null).entrySet()) {
                        String str = (String) entry.getKey();
                        sh.h.d(hVar, (String) entry.getValue(), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str, g3.f26647a1.y(true))), false, null, null, false, new i4(str, 11), 64510);
                    }
                    PlayerActivity playerActivity2 = playerHud.f33768s;
                    hVar.g(playerActivity2 != null ? playerActivity2 : null);
                    return true;
                }
            });
        }
        this.f33766q = (CastProxy) viewInflate.findViewById(R.id.home_media_route_button);
        if (g3.f26665d4.l(true)) {
            if (iT == 1) {
                g3 g3Var = g3.f26736q3;
                g3Var.getClass();
                g3.f26686i.getClass();
                cc.j jVar = (cc.j) ((Map) g3.f26726p.getValue()).get(g3Var.y(true));
                if ((jVar != null ? ((Number) jVar.f5588a).intValue() : 0) != 0) {
                    TextView textView2 = this.f33752b;
                    if (textView2 == null) {
                        textView2 = null;
                    }
                    textView2.setVisibility(8);
                } else {
                    TextView textView3 = this.f33752b;
                    if (textView3 == null) {
                        textView3 = null;
                    }
                    textView3.setBackgroundColor(0);
                }
                ChannelIconView channelIconView = this.f33753c;
                if (channelIconView != null) {
                    channelIconView.setBackgroundColor(0);
                }
                TextView textView4 = this.f33754d;
                (textView4 != null ? textView4 : null).setBackgroundColor(0);
                View view4 = this.f33760k;
                if (view4 != null) {
                    view4.setBackgroundColor(0);
                }
                View view5 = this.f33761l;
                if (view5 != null) {
                    view5.setBackgroundColor(0);
                }
            } else if (iT == 2 || iT == 3) {
                View view6 = this.f33760k;
                if (view6 != null) {
                    view6.setBackgroundColor(0);
                }
                ChannelIconView channelIconView2 = this.f33753c;
                if (channelIconView2 != null) {
                    channelIconView2.setBackgroundColor(0);
                }
                TextView textView5 = this.f33754d;
                (textView5 != null ? textView5 : null).setBackgroundColor(0);
            } else if (iT == 4 && (view = this.f33761l) != null) {
                view.setBackgroundColor(0);
            }
        }
        addView(viewInflate, new FrameLayout.LayoutParams(-1, -1, 17));
    }

    public final void d(long j) {
        String strD;
        String str;
        String strI;
        String strA;
        e2.f761a.getClass();
        if (!e2.f770k || j <= 1000) {
            TextView textView = this.f33752b;
            h hVar = null;
            if (textView == null) {
                textView = null;
            }
            n nVar = g0.f588c;
            textView.setText(j1.f(System.currentTimeMillis() + g0.f586a, j1.f35898a));
            if (getShown() && !this.f33767r) {
                u uVar = this.f33769t;
                if (uVar == null) {
                    uVar = null;
                }
                i0 i0Var = uVar.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                qg.a aVarI = i0Var.I();
                PlayerActivity playerActivity = this.f33768s;
                if (playerActivity == null) {
                    playerActivity = null;
                }
                CharSequence charSequenceA = aVarI.a(playerActivity);
                if (charSequenceA.length() == 0) {
                    TextView textView2 = this.f33754d;
                    if (textView2 == null) {
                        textView2 = null;
                    }
                    textView2.setVisibility(4);
                } else {
                    TextView textView3 = this.f33754d;
                    if (textView3 == null) {
                        textView3 = null;
                    }
                    textView3.setVisibility(0);
                    TextView textView4 = this.f33754d;
                    if (textView4 == null) {
                        textView4 = null;
                    }
                    textView4.setText(charSequenceA);
                }
            }
            u uVar2 = this.f33769t;
            h hVar2 = (uVar2 == null ? null : uVar2).f29192d;
            if (this.f33762m == null) {
                boolean z10 = m1.f35931a;
                e eVar = (uVar2 == null ? null : uVar2).f29190b;
                if (uVar2 == null) {
                    uVar2 = null;
                }
                Bread bread = uVar2.f29193e;
                strD = a9.a.d(m1.g(bread != null ? bread.G() : null, eVar), "\n");
            } else {
                strD = "";
            }
            if (d.f25667a) {
                TextView textView5 = this.f33751a;
                if (textView5 == null) {
                    textView5 = null;
                }
                if (hVar2 != null) {
                    strA = d.a();
                } else {
                    n nVar2 = b0.f35783a;
                    strA = b0.a(b0.c(uc.j.t(sc.d.f32657a, new f(2, 4, 1)), 2));
                    Locale locale = Locale.getDefault();
                    if (strA.length() > 0) {
                        char cCharAt = strA.charAt(0);
                        if (Character.isLowerCase(cCharAt)) {
                            StringBuilder sb2 = new StringBuilder();
                            char titleCase = Character.toTitleCase(cCharAt);
                            if (titleCase != Character.toUpperCase(cCharAt)) {
                                sb2.append(titleCase);
                            } else {
                                sb2.append(strA.substring(0, 1).toUpperCase(locale));
                            }
                            sb2.append(strA.substring(1));
                            strA = sb2.toString();
                        }
                    }
                }
                textView5.setText(strA);
            } else if (hVar2 != null) {
                String strD2 = a9.a.d(strD, hVar2.k());
                String str2 = hVar2.j;
                if (str2 != null) {
                    strD2 = b.c(strD2, " — ", str2);
                }
                int i10 = hVar2.f29071h;
                if (i10 > 0 && hVar2.f29072i > 0) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    str = "\n" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season) + " " + hVar2.f29071h + ", " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_series) + " " + hVar2.f29072i;
                } else if (i10 > 0) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    str = "\n" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_season) + " " + hVar2.f29071h;
                } else if (hVar2.f29072i > 0) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    str = "\n" + studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_episode_details_series) + " " + hVar2.f29072i;
                } else {
                    str = "";
                }
                String strD3 = a9.a.d(strD2, str);
                TextView textView6 = this.f33751a;
                if (textView6 == null) {
                    textView6 = null;
                }
                textView6.setText(strD3);
                TextView textView7 = this.f33764o;
                if (textView7 != null) {
                    textView7.setVisibility(0);
                }
                TextView textView8 = this.f33764o;
                if (textView8 != null) {
                    c cVar = hVar2.f29073k;
                    if (cVar == null || (strI = cVar.i()) == null) {
                        String str3 = hVar2.f29068e;
                        strI = str3 == null ? "" : str3;
                    }
                    textView8.setText(strI.replace('\n', ' '));
                }
            } else {
                TextView textView9 = this.f33751a;
                if (textView9 == null) {
                    textView9 = null;
                }
                textView9.setText(strD);
                TextView textView10 = this.f33764o;
                if (textView10 != null) {
                    textView10.setVisibility(8);
                }
            }
            TextView textView11 = this.f33752b;
            if (textView11 == null) {
                textView11 = null;
            }
            boolean zIsInTouchMode = textView11.isInTouchMode();
            View view = this.j;
            if (view != null) {
                view.setVisibility(zIsInTouchMode ? 0 : 4);
            }
            u uVar3 = this.f33769t;
            if (uVar3 == null) {
                uVar3 = null;
            }
            if (uVar3.e()) {
                View view2 = this.f33758h;
                if (view2 != null) {
                    view2.setVisibility((this.f33767r || !zIsInTouchMode) ? 8 : 0);
                }
                View view3 = this.f33759i;
                if (view3 != null) {
                    view3.setVisibility((this.f33767r || !zIsInTouchMode) ? 8 : 0);
                }
                FollowingShowView followingShowView = this.f33755e;
                if (followingShowView != null) {
                    followingShowView.setVisibility(8);
                    return;
                }
                return;
            }
            View view4 = this.f33758h;
            if (view4 != null) {
                view4.setVisibility(8);
            }
            View view5 = this.f33759i;
            if (view5 != null) {
                view5.setVisibility(8);
            }
            FollowingShowView followingShowView2 = this.f33755e;
            if (followingShowView2 != null) {
                followingShowView2.setVisibility(0);
            }
            FollowingShowView followingShowView3 = this.f33755e;
            if (followingShowView3 == null || j % ((long) 3) != 0) {
                return;
            }
            u uVar4 = followingShowView3.f33702d;
            if (uVar4 == null) {
                uVar4 = null;
            }
            h hVar3 = uVar4.f29198k;
            if (hVar3 != null && !hVar3.x()) {
                hVar = hVar3;
            }
            if (hVar == null) {
                followingShowView3.f33699a.setText("");
                followingShowView3.f33700b.setText("");
                followingShowView3.f33701c.setText("");
                return;
            }
            followingShowView3.f33699a.setText(j1.f(hVar.u(), j1.f35898a) + aw.ky + j1.f(hVar.v(), j1.f35898a));
            followingShowView3.f33700b.setText(hVar.r());
            followingShowView3.f33701c.setText(j1.g((((long) hVar.f29066c) - ((long) ((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000))))) / ((long) 60), followingShowView3.getResources()));
        }
    }

    public final void e() {
        u uVar = this.f33769t;
        int iJ = 0;
        if ((uVar == null ? null : uVar).f29191c == 1) {
            View view = this.f33756f;
            if (view != null) {
                view.setVisibility(0);
            }
            FluidSlider fluidSlider = this.f33757g;
            if (fluidSlider == null) {
                fluidSlider = null;
            }
            fluidSlider.setVisibility(0);
            FluidSlider fluidSlider2 = this.f33757g;
            if (fluidSlider2 == null) {
                fluidSlider2 = null;
            }
            u uVar2 = this.f33769t;
            if (uVar2 == null) {
                uVar2 = null;
            }
            h hVar = uVar2.f29192d;
            fluidSlider2.setEndText(j1.h(hVar != null ? hVar.p() : 0L));
            FollowingShowView followingShowView = this.f33755e;
            if (followingShowView != null) {
                followingShowView.setVisibility(8);
            }
        } else {
            if (uVar == null) {
                uVar = null;
            }
            if (uVar.h()) {
                View view2 = this.f33756f;
                if (view2 != null) {
                    view2.setVisibility(0);
                }
                FluidSlider fluidSlider3 = this.f33757g;
                if (fluidSlider3 == null) {
                    fluidSlider3 = null;
                }
                fluidSlider3.setVisibility(0);
                f();
                FollowingShowView followingShowView2 = this.f33755e;
                if (followingShowView2 != null) {
                    followingShowView2.setVisibility(0);
                }
            } else {
                View view3 = this.f33756f;
                if (view3 != null) {
                    view3.setVisibility(8);
                }
                FluidSlider fluidSlider4 = this.f33757g;
                if (fluidSlider4 == null) {
                    fluidSlider4 = null;
                }
                fluidSlider4.setVisibility(8);
                FollowingShowView followingShowView3 = this.f33755e;
                if (followingShowView3 != null) {
                    followingShowView3.setVisibility(0);
                }
            }
        }
        TextView textView = this.f33762m;
        if (textView != null) {
            u uVar3 = this.f33769t;
            if (uVar3 == null) {
                uVar3 = null;
            }
            textView.setText(uVar3.f29190b.displayName());
        }
        boolean z10 = m1.f35931a;
        if (m1.z()) {
            e2.f761a.getClass();
            v1 v1Var = e2.f769i;
            u uVar4 = this.f33769t;
            e eVar = (uVar4 == null ? null : uVar4).f29190b;
            if (uVar4 == null) {
                uVar4 = null;
            }
            Bread bread = uVar4.f29193e;
            iJ = v1.j(v1Var, eVar, bread != null ? bread.G() : null, 4);
        }
        TextView textView2 = this.f33763n;
        if (textView2 != null) {
            textView2.setText(iJ > 0 ? String.valueOf(iJ) : "");
        }
        ChannelIconView channelIconView = this.f33753c;
        if (channelIconView != null) {
            u uVar5 = this.f33769t;
            channelIconView.c((uVar5 != null ? uVar5 : null).f29190b);
        }
        d(0L);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x004b  */
    /* JADX WARN: Code duplicated, block: B:31:0x005a  */
    public final void f() {
        Long lValueOf;
        long jV;
        String strF;
        u uVar = this.f33769t;
        if (uVar == null) {
            uVar = null;
        }
        i0.b bVar = uVar.f29211y;
        if (bVar != null) {
            long j = bVar.f30023a;
            n nVar = g0.f588c;
            long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
            long j10 = jCurrentTimeMillis - j;
            FluidSlider fluidSlider = this.f33757g;
            if (fluidSlider == null) {
                fluidSlider = null;
            }
            fluidSlider.setStartText(j1.f(j10, j1.f35898a));
            u uVar2 = this.f33769t;
            h hVar = (uVar2 == null ? null : uVar2).f29192d;
            if (hVar == null) {
                if (uVar2 == null) {
                    uVar2 = null;
                }
                c cVar = uVar2.f29199l.f29133a;
                if (cVar != null) {
                    jV = cVar.f22875h;
                } else {
                    lValueOf = null;
                }
                FluidSlider fluidSlider2 = this.f33757g;
                FluidSlider fluidSlider3 = fluidSlider2 != null ? fluidSlider2 : null;
                if (lValueOf != null || (strF = j1.f(lValueOf.longValue(), j1.f35898a)) == null) {
                    strF = j1.f(jCurrentTimeMillis, j1.f35898a);
                }
                fluidSlider3.setEndText(strF);
            }
            jV = hVar.v();
            lValueOf = Long.valueOf(jV);
            FluidSlider fluidSlider4 = this.f33757g;
            if (fluidSlider4 != null) {
            }
            if (lValueOf != null) {
                strF = j1.f(jCurrentTimeMillis, j1.f35898a);
            } else {
                strF = j1.f(jCurrentTimeMillis, j1.f35898a);
            }
            fluidSlider3.setEndText(strF);
        }
    }

    public final void g(long j) {
        FluidSlider fluidSlider = this.f33757g;
        if (fluidSlider == null) {
            fluidSlider = null;
        }
        float f10 = j;
        u uVar = this.f33769t;
        if (uVar == null) {
            uVar = null;
        }
        Long lValueOf = Long.valueOf(uVar.c());
        Long l10 = lValueOf.longValue() > 0 ? lValueOf : null;
        fluidSlider.setPosition(f10 / (l10 != null ? l10.longValue() : 1L));
    }

    public final long getSeekBarMs() {
        FluidSlider fluidSlider = this.f33757g;
        if (fluidSlider == null) {
            fluidSlider = null;
        }
        float position = fluidSlider.getPosition();
        u uVar = this.f33769t;
        return (long) (position * (uVar != null ? uVar : null).c());
    }

    public final boolean getShown() {
        return getVisibility() == 0;
    }
}
