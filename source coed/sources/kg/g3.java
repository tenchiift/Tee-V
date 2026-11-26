package kg;

import ah.s3;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.SparseArray;
import com.huawei.openalliance.ad.ppskit.constant.ba;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import defpackage.nl;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReferenceArray;
import org.iq80.snappy.SnappyFramed;
import org.videolan.libvlc.MediaPlayer;
import studio.scillarium.ottnavigator.R;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'w' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes4.dex */
public final class g3 {
    public static final g3 A;
    public static final g3 A0;
    public static final g3 A1;
    public static final g3 A2;
    public static final g3 A3;
    public static final g3 A4;
    public static final g3 B;
    public static final g3 B0;
    public static final g3 B1;
    public static final g3 B2;
    public static final g3 B3;
    public static final g3 B4;
    public static final g3 C;
    public static final g3 C0;
    public static final g3 C1;
    public static final g3 C2;
    public static final g3 C3;
    public static final /* synthetic */ g3[] C4;
    public static final g3 D;
    public static final g3 D0;
    public static final g3 D1;
    public static final g3 D2;
    public static final g3 D3;
    public static final g3 E;
    public static final g3 E0;
    public static final g3 E1;
    public static final g3 E2;
    public static final g3 E3;
    public static final g3 F;
    public static final g3 F0;
    public static final g3 F1;
    public static final g3 F2;
    public static final g3 F3;
    public static final g3 G;
    public static final g3 G0;
    public static final g3 G1;
    public static final g3 G2;
    public static final g3 G3;
    public static final g3 H;
    public static final g3 H0;
    public static final g3 H1;
    public static final g3 H2;
    public static final g3 H3;
    public static final g3 I;
    public static final g3 I0;
    public static final g3 I1;
    public static final g3 I2;
    public static final g3 I3;
    public static final g3 J;
    public static final g3 J0;
    public static final g3 J1;
    public static final g3 J2;
    public static final g3 J3;
    public static final g3 K;
    public static final g3 K0;
    public static final g3 K1;
    public static final g3 K2;
    public static final g3 K3;
    public static final g3 L;
    public static final g3 L0;
    public static final g3 L1;
    public static final g3 L2;
    public static final g3 L3;
    public static final g3 M;
    public static final g3 M0;
    public static final g3 M1;
    public static final g3 M2;
    public static final g3 M3;
    public static final g3 N;
    public static final g3 N0;
    public static final g3 N1;
    public static final g3 N2;
    public static final g3 N3;
    public static final g3 O;
    public static final g3 O0;
    public static final g3 O1;
    public static final g3 O2;
    public static final g3 O3;
    public static final g3 P;
    public static final g3 P0;
    public static final g3 P1;
    public static final g3 P2;
    public static final g3 P3;
    public static final g3 Q;
    public static final g3 Q0;
    public static final g3 Q1;
    public static final g3 Q2;
    public static final g3 Q3;
    public static final g3 R;
    public static final g3 R0;
    public static final g3 R1;
    public static final g3 R2;
    public static final g3 R3;
    public static final g3 S;
    public static final g3 S0;
    public static final g3 S1;
    public static final g3 S2;
    public static final g3 S3;
    public static final g3 T;
    public static final g3 T0;
    public static final g3 T1;
    public static final g3 T2;
    public static final g3 T3;
    public static final g3 U;
    public static final g3 U0;
    public static final g3 U1;
    public static final g3 U2;
    public static final g3 U3;
    public static final g3 V;
    public static final g3 V0;
    public static final g3 V1;
    public static final g3 V2;
    public static final g3 V3;
    public static final g3 W;
    public static final g3 W0;
    public static final g3 W1;
    public static final g3 W2;
    public static final g3 W3;
    public static final g3 X;
    public static final g3 X0;
    public static final g3 X1;
    public static final g3 X2;
    public static final g3 X3;
    public static final g3 Y;
    public static final g3 Y0;
    public static final g3 Y1;
    public static final g3 Y2;
    public static final g3 Y3;
    public static final g3 Z;
    public static final g3 Z0;
    public static final g3 Z1;
    public static final g3 Z2;
    public static final g3 Z3;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public static final g3 f26646a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public static final g3 f26647a1;

    /* JADX INFO: renamed from: a2, reason: collision with root package name */
    public static final g3 f26648a2;

    /* JADX INFO: renamed from: a3, reason: collision with root package name */
    public static final g3 f26649a3;

    /* JADX INFO: renamed from: a4, reason: collision with root package name */
    public static final g3 f26650a4;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final g3 f26651b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public static final g3 f26652b1;

    /* JADX INFO: renamed from: b2, reason: collision with root package name */
    public static final g3 f26653b2;

    /* JADX INFO: renamed from: b3, reason: collision with root package name */
    public static final g3 f26654b3;

    /* JADX INFO: renamed from: b4, reason: collision with root package name */
    public static final g3 f26655b4;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final g3 f26656c0;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public static final g3 f26657c1;

    /* JADX INFO: renamed from: c2, reason: collision with root package name */
    public static final g3 f26658c2;

    /* JADX INFO: renamed from: c3, reason: collision with root package name */
    public static final g3 f26659c3;

    /* JADX INFO: renamed from: c4, reason: collision with root package name */
    public static final g3 f26660c4;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final g3 f26661d0;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public static final g3 f26662d1;

    /* JADX INFO: renamed from: d2, reason: collision with root package name */
    public static final g3 f26663d2;

    /* JADX INFO: renamed from: d3, reason: collision with root package name */
    public static final g3 f26664d3;

    /* JADX INFO: renamed from: d4, reason: collision with root package name */
    public static final g3 f26665d4;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final g3 f26666e0;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public static final g3 f26667e1;

    /* JADX INFO: renamed from: e2, reason: collision with root package name */
    public static final g3 f26668e2;

    /* JADX INFO: renamed from: e3, reason: collision with root package name */
    public static final g3 f26669e3;

    /* JADX INFO: renamed from: e4, reason: collision with root package name */
    public static final g3 f26670e4;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public static final g3 f26671f0;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public static final g3 f26672f1;

    /* JADX INFO: renamed from: f2, reason: collision with root package name */
    public static final g3 f26673f2;

    /* JADX INFO: renamed from: f3, reason: collision with root package name */
    public static final g3 f26674f3;

    /* JADX INFO: renamed from: f4, reason: collision with root package name */
    public static final g3 f26675f4;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public static final g3 f26676g0;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public static final g3 f26677g1;

    /* JADX INFO: renamed from: g2, reason: collision with root package name */
    public static final g3 f26678g2;

    /* JADX INFO: renamed from: g3, reason: collision with root package name */
    public static final g3 f26679g3;

    /* JADX INFO: renamed from: g4, reason: collision with root package name */
    public static final g3 f26680g4;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public static final g3 f26681h0;

    /* JADX INFO: renamed from: h1, reason: collision with root package name */
    public static final g3 f26682h1;

    /* JADX INFO: renamed from: h2, reason: collision with root package name */
    public static final g3 f26683h2;

    /* JADX INFO: renamed from: h3, reason: collision with root package name */
    public static final g3 f26684h3;

    /* JADX INFO: renamed from: h4, reason: collision with root package name */
    public static final g3 f26685h4;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final a f26686i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public static final g3 f26687i0;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public static final g3 f26688i1;

    /* JADX INFO: renamed from: i2, reason: collision with root package name */
    public static final g3 f26689i2;

    /* JADX INFO: renamed from: i3, reason: collision with root package name */
    public static final g3 f26690i3;

    /* JADX INFO: renamed from: i4, reason: collision with root package name */
    public static final g3 f26691i4;
    public static final cc.n j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final g3 f26692j0;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public static final g3 f26693j1;

    /* JADX INFO: renamed from: j2, reason: collision with root package name */
    public static final g3 f26694j2;

    /* JADX INFO: renamed from: j3, reason: collision with root package name */
    public static final g3 f26695j3;

    /* JADX INFO: renamed from: j4, reason: collision with root package name */
    public static final g3 f26696j4;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final AtomicReferenceArray<String> f26697k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final g3 f26698k0;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public static final g3 f26699k1;

    /* JADX INFO: renamed from: k2, reason: collision with root package name */
    public static final g3 f26700k2;

    /* JADX INFO: renamed from: k3, reason: collision with root package name */
    public static final g3 f26701k3;

    /* JADX INFO: renamed from: k4, reason: collision with root package name */
    public static final g3 f26702k4;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final cc.n f26703l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public static final g3 f26704l0;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public static final g3 f26705l1;

    /* JADX INFO: renamed from: l2, reason: collision with root package name */
    public static final g3 f26706l2;

    /* JADX INFO: renamed from: l3, reason: collision with root package name */
    public static final g3 f26707l3;

    /* JADX INFO: renamed from: l4, reason: collision with root package name */
    public static final g3 f26708l4;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final cc.n f26709m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public static final g3 f26710m0;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public static final g3 f26711m1;

    /* JADX INFO: renamed from: m2, reason: collision with root package name */
    public static final g3 f26712m2;

    /* JADX INFO: renamed from: m3, reason: collision with root package name */
    public static final g3 f26713m3;

    /* JADX INFO: renamed from: m4, reason: collision with root package name */
    public static final g3 f26714m4;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final cc.n f26715n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public static final g3 f26716n0;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public static final g3 f26717n1;

    /* JADX INFO: renamed from: n2, reason: collision with root package name */
    public static final g3 f26718n2;

    /* JADX INFO: renamed from: n3, reason: collision with root package name */
    public static final g3 f26719n3;

    /* JADX INFO: renamed from: n4, reason: collision with root package name */
    public static final g3 f26720n4;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final cc.n f26721o;
    public static final g3 o0;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public static final g3 f26722o1;

    /* JADX INFO: renamed from: o2, reason: collision with root package name */
    public static final g3 f26723o2;

    /* JADX INFO: renamed from: o3, reason: collision with root package name */
    public static final g3 f26724o3;

    /* JADX INFO: renamed from: o4, reason: collision with root package name */
    public static final g3 f26725o4;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final cc.n f26726p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public static final g3 f26727p0;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public static final g3 f26728p1;

    /* JADX INFO: renamed from: p2, reason: collision with root package name */
    public static final g3 f26729p2;

    /* JADX INFO: renamed from: p3, reason: collision with root package name */
    public static final g3 f26730p3;

    /* JADX INFO: renamed from: p4, reason: collision with root package name */
    public static final g3 f26731p4;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final cc.n f26732q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public static final g3 f26733q0;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public static final g3 f26734q1;

    /* JADX INFO: renamed from: q2, reason: collision with root package name */
    public static final g3 f26735q2;

    /* JADX INFO: renamed from: q3, reason: collision with root package name */
    public static final g3 f26736q3;

    /* JADX INFO: renamed from: q4, reason: collision with root package name */
    public static final g3 f26737q4;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final cc.n f26738r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public static final g3 f26739r0;

    /* JADX INFO: renamed from: r1, reason: collision with root package name */
    public static final g3 f26740r1;

    /* JADX INFO: renamed from: r2, reason: collision with root package name */
    public static final g3 f26741r2;

    /* JADX INFO: renamed from: r3, reason: collision with root package name */
    public static final g3 f26742r3;

    /* JADX INFO: renamed from: r4, reason: collision with root package name */
    public static final g3 f26743r4;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static d3 f26744s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public static final g3 f26745s0;

    /* JADX INFO: renamed from: s1, reason: collision with root package name */
    public static final g3 f26746s1;

    /* JADX INFO: renamed from: s2, reason: collision with root package name */
    public static final g3 f26747s2;

    /* JADX INFO: renamed from: s3, reason: collision with root package name */
    public static final g3 f26748s3;

    /* JADX INFO: renamed from: s4, reason: collision with root package name */
    public static final g3 f26749s4;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final cc.n f26750t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public static final g3 f26751t0;

    /* JADX INFO: renamed from: t1, reason: collision with root package name */
    public static final g3 f26752t1;

    /* JADX INFO: renamed from: t2, reason: collision with root package name */
    public static final g3 f26753t2;

    /* JADX INFO: renamed from: t3, reason: collision with root package name */
    public static final g3 f26754t3;

    /* JADX INFO: renamed from: t4, reason: collision with root package name */
    public static final g3 f26755t4;
    public static final cc.n u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public static final g3 f26756u0;

    /* JADX INFO: renamed from: u1, reason: collision with root package name */
    public static final g3 f26757u1;

    /* JADX INFO: renamed from: u2, reason: collision with root package name */
    public static final g3 f26758u2;

    /* JADX INFO: renamed from: u3, reason: collision with root package name */
    public static final g3 f26759u3;

    /* JADX INFO: renamed from: u4, reason: collision with root package name */
    public static final g3 f26760u4;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final cc.n f26761v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public static final g3 f26762v0;

    /* JADX INFO: renamed from: v1, reason: collision with root package name */
    public static final g3 f26763v1;

    /* JADX INFO: renamed from: v2, reason: collision with root package name */
    public static final g3 f26764v2;
    public static final g3 v3;

    /* JADX INFO: renamed from: v4, reason: collision with root package name */
    public static final g3 f26765v4;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final g3 f26766w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public static final g3 f26767w0;

    /* JADX INFO: renamed from: w1, reason: collision with root package name */
    public static final g3 f26768w1;

    /* JADX INFO: renamed from: w2, reason: collision with root package name */
    public static final g3 f26769w2;

    /* JADX INFO: renamed from: w3, reason: collision with root package name */
    public static final g3 f26770w3;

    /* JADX INFO: renamed from: w4, reason: collision with root package name */
    public static final g3 f26771w4;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final g3 f26772x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public static final g3 f26773x0;

    /* JADX INFO: renamed from: x1, reason: collision with root package name */
    public static final g3 f26774x1;
    public static final g3 x2;

    /* JADX INFO: renamed from: x3, reason: collision with root package name */
    public static final g3 f26775x3;

    /* JADX INFO: renamed from: x4, reason: collision with root package name */
    public static final g3 f26776x4;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final g3 f26777y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public static final g3 f26778y0;

    /* JADX INFO: renamed from: y1, reason: collision with root package name */
    public static final g3 f26779y1;

    /* JADX INFO: renamed from: y2, reason: collision with root package name */
    public static final g3 f26780y2;

    /* JADX INFO: renamed from: y3, reason: collision with root package name */
    public static final g3 f26781y3;

    /* JADX INFO: renamed from: y4, reason: collision with root package name */
    public static final g3 f26782y4;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final g3 f26783z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public static final g3 f26784z0;

    /* JADX INFO: renamed from: z1, reason: collision with root package name */
    public static final g3 f26785z1;

    /* JADX INFO: renamed from: z2, reason: collision with root package name */
    public static final g3 f26786z2;

    /* JADX INFO: renamed from: z3, reason: collision with root package name */
    public static final g3 f26787z3;

    /* JADX INFO: renamed from: z4, reason: collision with root package name */
    public static final g3 f26788z4;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f26789a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f26790b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Integer f26791c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Boolean f26792d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f26793e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.a<String> f26794f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f26795g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f26796h;

    public static final class a {
        public static void a(Map map, boolean z10) {
            ah.a.f(205531364982784L, xa.k.f36809a);
            cc.n nVar = new cc.n(new s3(9));
            for (Map.Entry entry : map.entrySet()) {
                g3 g3Var = (g3) entry.getKey();
                Object value = entry.getValue();
                if (value == null) {
                    if (!z10) {
                        ((SharedPreferences.Editor) nVar.getValue()).remove(g3Var.f26789a);
                    }
                    g3.f26697k.set(g3Var.ordinal(), null);
                } else if (value instanceof Boolean) {
                    if (!z10) {
                        ((SharedPreferences.Editor) nVar.getValue()).putBoolean(g3Var.f26789a, ((Boolean) value).booleanValue());
                    }
                    g3.f26697k.set(g3Var.ordinal(), String.valueOf(((Boolean) value).booleanValue()));
                } else {
                    if (!z10) {
                        ((SharedPreferences.Editor) nVar.getValue()).putString(g3Var.f26789a, value.toString());
                    }
                    g3.f26697k.set(g3Var.ordinal(), value.toString());
                }
            }
            if (z10) {
                return;
            }
            ((SharedPreferences.Editor) nVar.getValue()).apply();
        }

        public static /* synthetic */ void b(a aVar, Map map) {
            aVar.getClass();
            a(map, false);
        }

        public static void c(a aVar, g3 g3Var, Object obj) {
            aVar.getClass();
            ah.a.f(205514185113600L, xa.k.f36809a);
            a(Collections.singletonMap(g3Var, obj), false);
        }

        public static void d() {
            int length = g3.f26697k.length();
            for (int i10 = 0; i10 < length; i10++) {
                g3.f26697k.set(i10, null);
            }
        }

        public static SharedPreferences.Editor e() {
            d();
            SharedPreferences.Editor editorEdit = f().edit();
            ah.a.f(205471235440640L, xa.k.f36809a);
            return editorEdit;
        }

        public static SharedPreferences f() {
            SharedPreferences sharedPreferences = (SharedPreferences) g3.f26703l.getValue();
            ah.a.f(205398220996608L, xa.k.f36809a);
            return sharedPreferences;
        }

        public static Map g() {
            return (Map) g3.f26738r.getValue();
        }

        public static Map h() {
            return (Map) g3.f26709m.getValue();
        }

        /* JADX WARN: Code duplicated, block: B:34:0x009b  */
        public static d3 i(int i10, boolean z10) {
            ArrayList arrayList;
            List list;
            d3 d3Var;
            d3 d3Var2;
            if (z10 && (d3Var2 = g3.f26744s) != null) {
                return d3Var2;
            }
            if (i10 != -1) {
                if (i10 == 0) {
                    Iterable iterable = (Iterable) d3.f26534e.getValue();
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : iterable) {
                        if (((d3) obj).f26539c == 0) {
                            arrayList2.add(obj);
                        }
                    }
                    list = arrayList2;
                } else if (i10 != 1) {
                    list = (List) d3.f26534e.getValue();
                } else {
                    Iterable iterable2 = (Iterable) d3.f26534e.getValue();
                    arrayList = new ArrayList();
                    for (Object obj2 : iterable2) {
                        if (((d3) obj2).f26539c == 1) {
                            arrayList.add(obj2);
                        }
                    }
                }
                d3Var = (d3) dc.s.n0(list, sc.d.f32657a);
                if (z10) {
                    g3.f26744s = d3Var;
                }
                return d3Var;
            }
            Iterable iterable3 = (Iterable) d3.f26534e.getValue();
            arrayList = new ArrayList();
            for (Object obj3 : iterable3) {
                if (((d3) obj3).f26539c == -1) {
                    arrayList.add(obj3);
                }
            }
            list = arrayList;
            d3Var = (d3) dc.s.n0(list, sc.d.f32657a);
            if (z10) {
                g3.f26744s = d3Var;
            }
            return d3Var;
        }

        public static boolean j() {
            return ((int) g3.S.t(true)) >= 0 && !f3.F.a();
        }

        public static boolean k() {
            return ((int) g3.S.t(true)) >= 1;
        }

        public static int l(String str) {
            if (str == null) {
                return 3;
            }
            for (Map.Entry entry : ((Map) g3.f26709m.getValue()).entrySet()) {
                if (kotlin.jvm.internal.l.a(entry.getValue(), str)) {
                    return ((Number) entry.getKey()).intValue();
                }
            }
            return 3;
        }

        public static vh.c0.b m(String str) {
            vh.c0.b bVar = vh.c0.b.f35799a;
            ah.a.f(205557134786560L, xa.k.f36809a);
            vh.c0.b bVar2 = (vh.c0.b) ((Map) g3.f26761v.getValue()).get(ag.h0.E(str));
            return bVar2 == null ? bVar : bVar2;
        }

        public static /* synthetic */ vh.c0.b n(a aVar, String str) {
            vh.c0.b bVar = vh.c0.b.f35799a;
            aVar.getClass();
            return m(str);
        }
    }

    static {
        xa.k.a(160142150598656L);
        String strA = xa.k.a(160167920402432L);
        String strA2 = xa.k.a(160236639879168L);
        Boolean bool = Boolean.TRUE;
        f26766w = new g3(strA, 0, strA2, null, null, bool, null, 118);
        String strA3 = xa.k.a(160266704650240L);
        String strA4 = xa.k.a(160318244257792L);
        Boolean bool2 = Boolean.FALSE;
        f26772x = new g3(strA3, 1, strA4, null, null, bool2, new ah.s(9), 86);
        f26777y = new g3(xa.k.a(160361193930752L), 2, xa.k.a(160438503342080L), null, null, bool, null, 54);
        f26783z = new g3(xa.k.a(160472863080448L), 3, xa.k.a(160541582557184L), null, null, bool2, null, 54);
        A = new g3(xa.k.a(160575942295552L), 4, xa.k.a(160674726543360L), null, null, bool, null, 118);
        B = new g3(xa.k.a(160713381249024L), 5, xa.k.a(160790690660352L), null, 0, null, null, 122);
        C = new g3(xa.k.a(160837935300608L), 6, xa.k.a(160919539679232L), null, null, bool, null, 54);
        D = new g3(xa.k.a(160971079286784L), 7, xa.k.a(161065568567296L), null, null, bool, null, 118);
        E = new g3(xa.k.a(161121403142144L), 8, xa.k.a(161194417586176L), null, null, bool, null, 118);
        F = new g3(xa.k.a(161237367259136L), 9, xa.k.a(161280316932096L), null, null, bool, null, 118);
        G = new g3(xa.k.a(161318971637760L), 10, xa.k.a(161383396147200L), null, null, bool2, null, 54);
        H = new g3(xa.k.a(161443525689344L), 11, xa.k.a(161499360264192L), null, null, bool, null, 54);
        I = new g3(xa.k.a(161538014969856L), 12, xa.k.a(161598144512000L), xa.k.a(161619619348480L), null, null, null, 60);
        J = new g3(xa.k.a(161632504250368L), 13, xa.k.a(161705518694400L), xa.k.a(161726993530880L), null, null, null, 60);
        K = new g3(xa.k.a(161731288498176L), 14, xa.k.a(161782828105728L), null, null, bool2, null, 54);
        L = new g3(xa.k.a(161817187844096L), 15, xa.k.a(161907382157312L), xa.k.a(161941741895680L), null, null, null, 60);
        M = new g3(xa.k.a(161954626797568L), 16, xa.k.a(162014756339712L), null, null, bool, null, 54);
        N = new g3(xa.k.a(162070590914560L), 17, xa.k.a(162143605358592L), null, 60, null, null, 122);
        O = new g3(xa.k.a(162190849998848L), 18, xa.k.a(162259569475584L), null, null, bool2, null, 118);
        P = new g3(xa.k.a(162298224181248L), 19, xa.k.a(162349763788800L), null, null, bool2, null, 54);
        Q = new g3(xa.k.a(162375533592576L), 20, xa.k.a(162422778232832L), null, 0, null, null, 122);
        R = new g3(xa.k.a(162504382611456L), 21, xa.k.a(162564512153600L), null, -1, null, null, 122);
        S = new g3(xa.k.a(162594576924672L), 22, xa.k.a(162633231630336L), null, 0, null, null, 122);
        T = new g3(xa.k.a(162659001434112L), 23, xa.k.a(162689066205184L), null, 0, null, null, 122);
        U = new g3(xa.k.a(162719130976256L), 24, xa.k.a(162783555485696L), null, 0, null, null, 58);
        V = new g3(xa.k.a(162813620256768L), 25, xa.k.a(162843685027840L), null, 0, null, null, 122);
        W = new g3(xa.k.a(162873749798912L), 26, xa.k.a(162959649144832L), xa.k.a(162989713915904L), null, null, null, 124);
        X = new g3(xa.k.a(163011188752384L), 27, xa.k.a(163092793131008L), null, 30, null, null, 58);
        Y = new g3(xa.k.a(163131447836672L), 28, xa.k.a(163217347182592L), null, null, bool2, null, 54);
        Z = new g3(xa.k.a(163256001888256L), 29, xa.k.a(163341901234176L), xa.k.a(163380555939840L), null, null, null, 124);
        f26646a0 = new g3(xa.k.a(163402030776320L), 30, xa.k.a(163470750253056L), xa.k.a(163505109991424L), null, null, null, 124);
        f26651b0 = new g3(xa.k.a(163526584827904L), 31, xa.k.a(163603894239232L), xa.k.a(163651138879488L), null, null, null, 124);
        f26656c0 = new g3(xa.k.a(163672613715968L), 32, xa.k.a(163732743258112L), null, null, bool, null, 118);
        f26661d0 = new g3(xa.k.a(163758513061888L), 33, xa.k.a(163801462734848L), xa.k.a(163848707375104L), null, null, null, 124);
        f26666e0 = new g3(xa.k.a(163870182211584L), 34, xa.k.a(163913131884544L), null, null, bool2, null, 118);
        f26671f0 = new g3(xa.k.a(163938901688320L), 35, xa.k.a(164007621165056L), null, null, bool2, null, 54);
        f26676g0 = new g3(xa.k.a(164050570838016L), 36, xa.k.a(164084930576384L), null, null, null, null, 60);
        f26681h0 = new g3(xa.k.a(164114995347456L), 37, xa.k.a(164149355085824L), null, null, null, null, 60);
        f26687i0 = new g3(xa.k.a(164179419856896L), 38, xa.k.a(164230959464448L), null, null, null, null, 60);
        f26692j0 = new g3(xa.k.a(164269614170112L), 39, xa.k.a(164321153777664L), null, null, null, null, 60);
        f26698k0 = new g3(xa.k.a(164359808483328L), 40, xa.k.a(164385578287104L), xa.k.a(164411348090880L), null, null, null, 124);
        f26704l0 = new g3(xa.k.a(164432822927360L), 41, xa.k.a(164501542404096L), xa.k.a(164553082011648L), null, null, null, 124);
        f26710m0 = new g3(xa.k.a(164574556848128L), 42, xa.k.a(164643276324864L), null, 0, null, null, 58);
        f26716n0 = new g3(xa.k.a(164703405867008L), 43, xa.k.a(164789305212928L), null, null, Boolean.valueOf(!(Build.VERSION.SDK_INT >= 26)), null, 118);
        o0 = new g3(xa.k.a(164849434755072L), 44, xa.k.a(164931039133696L), null, null, bool2, null, 118);
        f26727p0 = new g3(xa.k.a(164986873708544L), 45, xa.k.a(165042708283392L), null, 0, null, null, 122);
        int i10 = 8;
        f26733q0 = new g3(xa.k.a(165102837825536L), 46, xa.k.a(165171557302272L), null, Integer.valueOf(Runtime.getRuntime().availableProcessors() < 8 ? 1 : 2), null, null, 58);
        f26739r0 = new g3(xa.k.a(165223096909824L), 47, xa.k.a(165270341550080L), null, null, null, null, 124);
        f26745s0 = new g3(xa.k.a(165313291223040L), 48, xa.k.a(165360535863296L), null, null, bool2, null, 54);
        f26751t0 = new g3(xa.k.a(165394895601664L), 49, xa.k.a(165442140241920L), null, null, bool2, null, 54);
        f26756u0 = new g3(xa.k.a(165476499980288L), 50, xa.k.a(165519449653248L), null, 0, null, null, 58);
        f26762v0 = new g3(xa.k.a(165553809391616L), 51, xa.k.a(165601054031872L), null, 70, null, null, 122);
        f26767w0 = new g3(xa.k.a(165644003704832L), 52, xa.k.a(165699838279680L), null, null, bool2, null, 118);
        f26773x0 = new g3(xa.k.a(165742787952640L), 53, xa.k.a(165781442658304L), null, null, bool, null, 118);
        f26778y0 = new g3(xa.k.a(165820097363968L), 54, xa.k.a(165867342004224L), null, 0, null, null, 122);
        String strA5 = xa.k.a(165888816840704L);
        String strA6 = xa.k.a(165918881611776L);
        e3 e3Var = e3.O;
        f26784z0 = new g3(strA5, 55, strA6, e3Var.getId(), null, null, null, 60);
        String strA7 = xa.k.a(165953241350144L);
        String strA8 = xa.k.a(165983306121216L);
        e3 e3Var2 = e3.N;
        A0 = new g3(strA7, 56, strA8, e3Var2.getId(), null, null, null, 60);
        B0 = new g3(xa.k.a(166017665859584L), 57, xa.k.a(166047730630656L), e3Var.getId(), null, null, null, 60);
        String strA9 = xa.k.a(166082090369024L);
        String strA10 = xa.k.a(166112155140096L);
        e3 e3Var3 = e3.C;
        C0 = new g3(strA9, 58, strA10, e3Var3.getId(), null, null, null, 60);
        String strA11 = xa.k.a(166146514878464L);
        String strA12 = xa.k.a(166176579649536L);
        e3 e3Var4 = e3.f26555d0;
        D0 = new g3(strA11, 59, strA12, e3Var4.getId(), null, null, null, 124);
        E0 = new g3(xa.k.a(166210939387904L), 60, xa.k.a(166241004158976L), e3.D.getId(), null, null, null, 60);
        F0 = new g3(xa.k.a(166275363897344L), 61, xa.k.a(166305428668416L), e3Var2.getId(), null, null, null, 60);
        String strA13 = xa.k.a(166339788406784L);
        String strA14 = xa.k.a(166369853177856L);
        e3 e3Var5 = e3.f26561h;
        G0 = new g3(strA13, 62, strA14, e3Var5.getId(), null, null, null, 60);
        H0 = new g3(xa.k.a(166404212916224L), 63, xa.k.a(166434277687296L), e3Var.getId(), null, null, null, 60);
        I0 = new g3(xa.k.a(166468637425664L), 64, xa.k.a(166533061935104L), null, null, null, null, 126);
        J0 = new g3(xa.k.a(166601781411840L), 65, xa.k.a(166657615986688L), null, 0, null, null, 122);
        K0 = new g3(xa.k.a(166691975725056L), 66, xa.k.a(166739220365312L), null, -1, null, null, 58);
        L0 = new g3(xa.k.a(166773580103680L), 67, xa.k.a(166838004613120L), null, null, bool2, null, 54);
        M0 = new g3(xa.k.a(166876659318784L), 68, xa.k.a(166936788860928L), null, 18, null, null, 58);
        N0 = new g3(xa.k.a(166984033501184L), 69, xa.k.a(167048458010624L), null, null, bool, null, 118);
        O0 = new g3(xa.k.a(167082817748992L), 70, xa.k.a(167160127160320L), null, null, bool2, null, 118);
        P0 = new g3(xa.k.a(167203076833280L), 71, xa.k.a(167241731538944L), null, 0, null, null, 122);
        Q0 = new g3(xa.k.a(167280386244608L), 72, xa.k.a(167349105721344L), xa.k.a(167374875525120L), null, null, null, 44);
        R0 = new g3(xa.k.a(167379170492416L), 73, xa.k.a(167422120165376L), xa.k.a(167469364805632L), null, null, null, 60);
        S0 = new g3(xa.k.a(167508019511296L), 74, xa.k.a(167576738988032L), null, null, bool2, null, 54);
        T0 = new g3(xa.k.a(167623983628288L), 75, xa.k.a(167671228268544L), xa.k.a(167718472908800L), null, null, null, 60);
        U0 = new g3(xa.k.a(167722767876096L), 76, xa.k.a(167782897418240L), null, null, bool2, null, 54);
        V0 = new g3(xa.k.a(167830142058496L), 77, xa.k.a(167873091731456L), xa.k.a(167920336371712L), null, null, null, 124);
        W0 = new g3(xa.k.a(167950401142784L), 78, xa.k.a(167997645783040L), null, null, bool, null, 54);
        X0 = new g3(xa.k.a(168019120619520L), 79, xa.k.a(168066365259776L), null, null, bool, new fh.e(6), 22);
        Y0 = new g3(xa.k.a(168087840096256L), 80, xa.k.a(168143674671104L), null, null, bool2, null, 54);
        Z0 = new g3(xa.k.a(168173739442176L), 81, xa.k.a(168246753886208L), null, null, bool, null, 118);
        f26647a1 = new g3(xa.k.a(168289703559168L), 82, xa.k.a(168349833101312L), e3.f26567k0.getId(), null, null, null, 124);
        f26652b1 = new g3(xa.k.a(168388487806976L), 83, xa.k.a(168440027414528L), xa.k.a(168487272054784L), null, null, new s3(i10), 92);
        f26657c1 = new g3(xa.k.a(168508746891264L), 84, xa.k.a(168543106629632L), null, 2, null, new ah.e(10), 26);
        f26662d1 = new g3(xa.k.a(168581761335296L), 85, xa.k.a(168633300942848L), null, null, bool, null, 118);
        f26667e1 = new g3(xa.k.a(168663365713920L), 86, xa.k.a(168702020419584L), null, null, null, null, 62);
        f26672f1 = new g3(xa.k.a(168740675125248L), 87, xa.k.a(168796509700096L), xa.k.a(168839459373056L), null, null, null, 60);
        f26677g1 = new g3(xa.k.a(168843754340352L), 88, xa.k.a(168899588915200L), xa.k.a(168942538588160L), null, null, null, 60);
        f26682h1 = new g3(xa.k.a(168946833555456L), 89, xa.k.a(168998373163008L), xa.k.a(169037027868672L), null, null, null, 60);
        f26688i1 = new g3(xa.k.a(169058502705152L), 90, xa.k.a(169135812116480L), null, -1, null, null, 58);
        f26693j1 = new g3(xa.k.a(169230301396992L), 91, xa.k.a(169299020873728L), null, null, bool2, null, 118);
        f26699k1 = new g3(xa.k.a(169350560481280L), 92, xa.k.a(169393510154240L), null, null, null, null, 108);
        f26705l1 = new g3(xa.k.a(169427869892608L), 93, xa.k.a(169466524598272L), null, null, bool, null, 118);
        f26711m1 = new g3(xa.k.a(169487999434752L), 94, xa.k.a(169526654140416L), xa.k.a(169561013878784L), null, null, null, 124);
        f26717n1 = new g3(xa.k.a(169565308846080L), 95, xa.k.a(169603963551744L), null, null, bool2, null, 54);
        f26722o1 = new g3(xa.k.a(169629733355520L), 96, xa.k.a(169719927668736L), null, null, bool, null, 118);
        f26728p1 = new g3(xa.k.a(169767172308992L), 97, xa.k.a(169844481720320L), null, null, bool2, null, 54);
        f26734q1 = new g3(xa.k.a(169891726360576L), 98, xa.k.a(169947560935424L), null, null, bool, null, 118);
        f26740r1 = new g3(xa.k.a(169986215641088L), 99, xa.k.a(170033460281344L), null, null, bool2, null, 54);
        f26746s1 = new g3(xa.k.a(170067820019712L), 100, xa.k.a(170123654594560L), null, null, bool2, null, 54);
        f26752t1 = new g3(xa.k.a(170158014332928L), 101, xa.k.a(170226733809664L), null, 150, null, null, 122);
        String strA15 = xa.k.a(170252503613440L);
        String strA16 = xa.k.a(170295453286400L);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        studio.scillarium.ottnavigator.b.a.a().getClass();
        f26757u1 = new g3(strA15, 102, strA16, null, null, true, null, 118);
        f26763v1 = new g3(xa.k.a(170316928122880L), 103, xa.k.a(170351287861248L), null, 0, null, null, 122);
        f26768w1 = new g3(xa.k.a(170398532501504L), 104, xa.k.a(170441482174464L), xa.k.a(170471546945536L), null, null, null, 124);
        f26774x1 = new g3(xa.k.a(170475841912832L), 105, xa.k.a(170531676487680L), xa.k.a(170574626160640L), null, null, null, 124);
        f26779y1 = new g3(xa.k.a(170578921127936L), 106, xa.k.a(170634755702784L), null, null, bool, new bg.b(i10), 86);
        f26785z1 = new g3(xa.k.a(170664820473856L), 107, xa.k.a(170742129885184L), null, null, bool2, null, 118);
        A1 = new g3(xa.k.a(170785079558144L), 108, xa.k.a(170832324198400L), null, null, bool, null, 54);
        B1 = new g3(xa.k.a(170866683936768L), 109, xa.k.a(170926813478912L), null, null, bool, null, 54);
        C1 = new g3(xa.k.a(170961173217280L), 110, xa.k.a(171004122890240L), null, null, bool, null, 54);
        D1 = new g3(xa.k.a(171038482628608L), 111, xa.k.a(171111497072640L), null, null, bool, null, 54);
        E1 = new g3(xa.k.a(171145856811008L), 112, xa.k.a(171188806483968L), null, null, bool, new bg.c(7), 22);
        F1 = new g3(xa.k.a(171223166222336L), 113, xa.k.a(171274705829888L), null, null, bool, null, 54);
        G1 = new g3(xa.k.a(171309065568256L), 114, xa.k.a(171364900143104L), null, null, bool, new dh.c(6), 22);
        H1 = new g3(xa.k.a(171399259881472L), 115, xa.k.a(171442209554432L), null, null, bool, null, 54);
        I1 = new g3(xa.k.a(171476569292800L), 116, xa.k.a(171558173671424L), null, null, bool, new gh.j(5), 86);
        J1 = new g3(xa.k.a(171605418311680L), 117, xa.k.a(171674137788416L), null, -1, null, null, 58);
        K1 = new g3(xa.k.a(171721382428672L), 118, xa.k.a(171790101905408L), null, 2, null, null, 58);
        L1 = new g3(xa.k.a(171841641512960L), 119, xa.k.a(171897476087808L), null, null, bool2, null, 118);
        M1 = new g3(xa.k.a(171927540858880L), 120, xa.k.a(171996260335616L), null, null, bool, null, 118);
        N1 = new g3(xa.k.a(172056389877760L), 121, xa.k.a(172112224452608L), xa.k.a(172146584190976L), null, null, null, 124);
        O1 = new g3(xa.k.a(172168059027456L), 122, xa.k.a(172219598635008L), null, null, null, null, 126);
        P1 = new g3(xa.k.a(172253958373376L), 123, xa.k.a(172326972817408L), null, null, null, null, 126);
        Q1 = new g3(xa.k.a(172361332555776L), 124, xa.k.a(172412872163328L), null, null, bool2, null, 118);
        R1 = new g3(xa.k.a(172434346999808L), 125, xa.k.a(172477296672768L), null, null, bool, new ag.d(10), 86);
        S1 = new g3(xa.k.a(172498771509248L), 126, xa.k.a(172593260789760L), xa.k.a(172636210462720L), null, null, null, 124);
        T1 = new g3(xa.k.a(172657685299200L), 127, xa.k.a(172743584645120L), xa.k.a(172777944383488L), null, null, null, 124);
        U1 = new g3(xa.k.a(172790829285376L), 128, xa.k.a(172881023598592L), null, 40, null, null, 122);
        V1 = new g3(xa.k.a(172919678304256L), 129, xa.k.a(173009872617472L), null, null, bool2, null, 118);
        W1 = new g3(xa.k.a(173082887061504L), 130, xa.k.a(173181671309312L), null, null, bool2, null, 118);
        X1 = new g3(xa.k.a(173254685753344L), 131, xa.k.a(173331995164672L), null, null, bool2, null, 118);
        Y1 = new g3(xa.k.a(173405009608704L), 132, xa.k.a(173456549216256L), e3Var5.getId(), null, null, null, 124);
        String strA17 = xa.k.a(173516678758400L);
        String strA18 = xa.k.a(173589693202432L);
        e3 e3Var6 = e3.P;
        Z1 = new g3(strA17, 133, strA18, e3Var6.getId(), null, null, null, 124);
        f26648a2 = new g3(xa.k.a(173649822744576L), 134, xa.k.a(173709952286720L), e3Var2.getId(), null, null, null, 124);
        f26653b2 = new g3(xa.k.a(173770081828864L), 135, xa.k.a(173821621436416L), e3Var.getId(), null, null, null, 124);
        String strA19 = xa.k.a(173881750978560L);
        String strA20 = xa.k.a(173933290586112L);
        e3 e3Var7 = e3.I;
        f26658c2 = new g3(strA19, 136, strA20, e3Var7.getId(), null, null, null, 124);
        f26663d2 = new g3(xa.k.a(173993420128256L), 137, xa.k.a(174062139604992L), e3.f26566k.getId(), null, null, null, 60);
        f26668e2 = new g3(xa.k.a(174130859081728L), 138, xa.k.a(174182398689280L), e3Var2.getId(), null, null, null, 124);
        f26673f2 = new g3(xa.k.a(174242528231424L), 139, xa.k.a(174302657773568L), e3Var5.getId(), null, null, null, 124);
        f26678g2 = new g3(xa.k.a(174375672217600L), 140, xa.k.a(174444391694336L), e3Var3.getId(), null, null, null, 60);
        String strA21 = xa.k.a(174513111171072L);
        String strA22 = xa.k.a(174564650778624L);
        e3 e3Var8 = e3.M;
        f26683h2 = new g3(strA21, 141, strA22, e3Var8.getId(), null, null, null, 124);
        f26689i2 = new g3(xa.k.a(174624780320768L), 142, xa.k.a(174693499797504L), e3Var8.getId(), null, null, null, 60);
        String strA23 = xa.k.a(174749334372352L);
        String strA24 = xa.k.a(174800873979904L);
        e3 e3Var9 = e3.H;
        f26694j2 = new g3(strA23, 143, strA24, e3Var9.getId(), null, null, null, 124);
        f26700k2 = new g3(xa.k.a(174861003522048L), 144, xa.k.a(174903953195008L), e3Var8.getId(), null, null, null, 124);
        f26706l2 = new g3(xa.k.a(174955492802560L), 145, xa.k.a(175015622344704L), e3Var4.getId(), null, null, null, 60);
        String strA25 = xa.k.a(175075751886848L);
        String strA26 = xa.k.a(175131586461696L);
        e3 e3Var10 = e3.Q;
        f26712m2 = new g3(strA25, 146, strA26, e3Var10.getId(), null, null, null, 124);
        f26718n2 = new g3(xa.k.a(175191716003840L), 147, xa.k.a(175247550578688L), e3Var10.getId(), null, null, null, 60);
        f26723o2 = new g3(xa.k.a(175307680120832L), 148, xa.k.a(175367809662976L), e3Var7.getId(), null, null, null, 60);
        f26729p2 = new g3(xa.k.a(175432234172416L), 149, xa.k.a(175492363714560L), e3Var.getId(), null, null, null, 124);
        f26735q2 = new g3(xa.k.a(175552493256704L), 150, xa.k.a(175604032864256L), e3Var2.getId(), null, null, null, 124);
        String strA27 = xa.k.a(175664162406400L);
        String strA28 = xa.k.a(175715702013952L);
        e3 e3Var11 = e3.S;
        f26741r2 = new g3(strA27, 151, strA28, e3Var11.getId(), null, null, null, 60);
        String strA29 = xa.k.a(175771536588800L);
        String strA30 = xa.k.a(175835961098240L);
        e3 e3Var12 = e3.U;
        f26747s2 = new g3(strA29, 152, strA30, e3Var12.getId(), null, null, null, 60);
        f26753t2 = new g3(xa.k.a(175904680574976L), 153, xa.k.a(175960515149824L), e3Var.getId(), null, null, null, 124);
        f26758u2 = new g3(xa.k.a(176024939659264L), 154, xa.k.a(176089364168704L), e3Var5.getId(), null, null, null, 124);
        f26764v2 = new g3(xa.k.a(176166673580032L), 155, xa.k.a(176239688024064L), e3.A.getId(), null, null, null, 60);
        f26769w2 = new g3(xa.k.a(176312702468096L), 156, xa.k.a(176372832010240L), e3.R.getId(), null, null, null, 124);
        x2 = new g3(xa.k.a(176441551486976L), 157, xa.k.a(176497386061824L), e3Var5.getId(), null, null, null, 124);
        f26780y2 = new g3(xa.k.a(176557515603968L), 158, xa.k.a(176613350178816L), e3Var5.getId(), null, null, null, 124);
        String strA31 = xa.k.a(176673479720960L);
        String strA32 = xa.k.a(176725019328512L);
        e3 e3Var13 = e3.E;
        f26786z2 = new g3(strA31, 159, strA32, e3Var13.getId(), null, null, null, 60);
        String strA33 = xa.k.a(176785148870656L);
        String strA34 = xa.k.a(176836688478208L);
        e3 e3Var14 = e3.F;
        A2 = new g3(strA33, 160, strA34, e3Var14.getId(), null, null, null, 60);
        B2 = new g3(xa.k.a(176896818020352L), 161, xa.k.a(176939767693312L), e3.f26563i.getId(), null, null, null, 124);
        C2 = new g3(xa.k.a(176991307300864L), 162, xa.k.a(177051436843008L), e3Var12.getId(), null, null, null, 60);
        D2 = new g3(xa.k.a(177111566385152L), 163, xa.k.a(177154516058112L), e3Var5.getId(), null, null, null, 124);
        E2 = new g3(xa.k.a(177206055665664L), 164, xa.k.a(177249005338624L), e3Var11.getId(), null, null, null, 124);
        F2 = new g3(xa.k.a(177300544946176L), 165, xa.k.a(177343494619136L), e3Var12.getId(), null, null, null, 124);
        G2 = new g3(xa.k.a(177395034226688L), 166, xa.k.a(177437983899648L), e3Var6.getId(), null, null, null, 124);
        H2 = new g3(xa.k.a(177489523507200L), 167, xa.k.a(177532473180160L), e3Var2.getId(), null, null, null, 124);
        I2 = new g3(xa.k.a(177584012787712L), 168, xa.k.a(177626962460672L), e3Var.getId(), null, null, null, 124);
        J2 = new g3(xa.k.a(177678502068224L), 169, xa.k.a(177721451741184L), e3.B.getId(), null, null, null, 124);
        K2 = new g3(xa.k.a(177772991348736L), 170, xa.k.a(177815941021696L), e3Var10.getId(), null, null, null, 124);
        L2 = new g3(xa.k.a(177867480629248L), 171, xa.k.a(177910430302208L), e3Var5.getId(), null, null, null, 124);
        M2 = new g3(xa.k.a(177961969909760L), 172, xa.k.a(178009214550016L), e3Var9.getId(), null, null, null, 124);
        N2 = new g3(xa.k.a(178065049124864L), 173, xa.k.a(178112293765120L), e3Var13.getId(), null, null, null, 124);
        O2 = new g3(xa.k.a(178168128339968L), 174, xa.k.a(178215372980224L), e3Var14.getId(), null, null, null, 124);
        P2 = new g3(xa.k.a(178271207555072L), 175, xa.k.a(178331337097216L), xa.k.a(178365696835584L), null, null, null, 124);
        Q2 = new g3(xa.k.a(178382876704768L), 176, xa.k.a(178464481083392L), xa.k.a(178533200560128L), null, null, null, 60);
        String strA35 = xa.k.a(178550380429312L);
        String strA36 = xa.k.a(178636279775232L);
        studio.scillarium.ottnavigator.b.a.a().getClass();
        R2 = new g3(strA35, 177, strA36, null, null, true, null, 54);
        S2 = new g3(xa.k.a(178679229448192L), 178, xa.k.a(178765128794112L), null, null, bool, null, 54);
        T2 = new g3(xa.k.a(178799488532480L), 179, xa.k.a(178863913041920L), xa.k.a(178902567747584L), null, null, null, 60);
        U2 = new g3(xa.k.a(178906862714880L), 180, xa.k.a(178971287224320L), xa.k.a(179009941929984L), null, null, null, 60);
        V2 = new g3(xa.k.a(179014236897280L), 181, xa.k.a(179082956374016L), null, null, bool, null, 118);
        W2 = new g3(xa.k.a(179121611079680L), 182, xa.k.a(179168855719936L), null, null, bool2, null, 54);
        X2 = new g3(xa.k.a(179198920491008L), 183, xa.k.a(179237575196672L), null, null, bool2, null, 118);
        Y2 = new g3(xa.k.a(179263345000448L), 184, xa.k.a(179319179575296L), null, null, bool2, null, 54);
        Z2 = new g3(xa.k.a(179357834280960L), 185, xa.k.a(179396488986624L), null, null, bool2, null, 54);
        f26649a3 = new g3(xa.k.a(179422258790400L), 186, xa.k.a(179486683299840L), null, null, bool2, null, 54);
        f26654b3 = new g3(xa.k.a(179533927940096L), 187, xa.k.a(179581172580352L), xa.k.a(179606942384128L), null, null, null, 124);
        f26659c3 = new g3(xa.k.a(179615532318720L), 188, xa.k.a(179662776958976L), null, 500, null, null, 122);
        f26664d3 = new g3(xa.k.a(179701431664640L), 189, xa.k.a(179774446108672L), null, 20, null, null, 122);
        f26669e3 = new g3(xa.k.a(179817395781632L), 190, xa.k.a(179890410225664L), null, 2000, null, null, 122);
        f26674f3 = new g3(xa.k.a(179993489440768L), 191, xa.k.a(180023554211840L), null, 1, null, null, 58);
        f26679g3 = new g3(xa.k.a(180053618982912L), 192, xa.k.a(180100863623168L), null, null, null, new ah.l(i10), 94);
        int i11 = 8;
        f26684h3 = new g3(xa.k.a(180182468001792L), 193, xa.k.a(180229712642048L), null, 100, null, new cg.y(6), 90);
        f26690i3 = new g3(xa.k.a(180264072380416L), 194, xa.k.a(180332791857152L), null, null, bool2, null, 54);
        f26695j3 = new g3(xa.k.a(180371446562816L), 195, xa.k.a(180444461006848L), null, null, bool2, null, 54);
        f26701k3 = new g3(xa.k.a(180483115712512L), 196, xa.k.a(180526065385472L), null, null, bool2, null, 54);
        f26707l3 = new g3(xa.k.a(180577604993024L), 197, xa.k.a(180620554665984L), null, null, bool, null, 118);
        f26713m3 = new g3(xa.k.a(180650619437056L), 198, xa.k.a(180706454011904L), null, 30, null, null, 58);
        f26719n3 = new g3(xa.k.a(180740813750272L), ba.f14377l, xa.k.a(180805238259712L), null, null, bool2, null, 118);
        f26724o3 = new g3(xa.k.a(180839597998080L), 200, xa.k.a(180891137605632L), null, 20, null, null, 58);
        f26730p3 = new g3(xa.k.a(180934087278592L), 201, xa.k.a(181015691657216L), null, 0, null, null, 122);
        f26736q3 = new g3(xa.k.a(181050051395584L), 202, xa.k.a(181127360806912L), xa.k.a(181166015512576L), null, null, null, 124);
        f26742r3 = new g3(xa.k.a(181178900414464L), 203, xa.k.a(181247619891200L), null, null, bool2, null, 118);
        f26748s3 = new g3(xa.k.a(181290569564160L), 204, xa.k.a(181367878975488L), null, null, bool2, null, 118);
        f26754t3 = new g3(xa.k.a(181406533681152L), 205, xa.k.a(181453778321408L), null, 7, null, null, 122);
        f26759u3 = new g3(xa.k.a(181518202830848L), 206, xa.k.a(181569742438400L), null, -1, null, null, 58);
        v3 = new g3(xa.k.a(181642756882432L), 207, xa.k.a(181685706555392L), null, null, bool, null, 118);
        f26770w3 = new g3(xa.k.a(181758720999424L), 208, xa.k.a(181836030410752L), xa.k.a(181874685116416L), null, null, null, 124);
        f26775x3 = new g3(xa.k.a(181887570018304L), 209, xa.k.a(181982059298816L), null, null, bool2, null, 54);
        f26781y3 = new g3(xa.k.a(182033598906368L), 210, xa.k.a(182158152957952L), null, null, bool2, null, 54);
        f26787z3 = new g3(xa.k.a(182205397598208L), 211, xa.k.a(182252642238464L), xa.k.a(182304181846016L), null, null, null, 124);
        A3 = new g3(xa.k.a(182325656682496L), 212, xa.k.a(182377196290048L), xa.k.a(182424440930304L), null, null, null, 124);
        B3 = new g3(xa.k.a(182445915766784L), 213, xa.k.a(182527520145408L), null, 80, null, null, 122);
        C3 = new g3(xa.k.a(182574764785664L), 214, xa.k.a(182609124524032L), null, 0, null, null, 58);
        D3 = new g3(xa.k.a(182643484262400L), 215, xa.k.a(182686433935360L), e3Var5.getId(), null, null, null, 60);
        E3 = new g3(xa.k.a(182716498706432L), 216, xa.k.a(182772333281280L), e3Var5.getId(), null, null, null, 60);
        F3 = new g3(xa.k.a(182806693019648L), 217, xa.k.a(182849642692608L), e3Var5.getId(), null, null, null, 60);
        G3 = new g3(xa.k.a(182879707463680L), 218, xa.k.a(182935542038528L), e3Var5.getId(), null, null, null, 60);
        H3 = new g3(xa.k.a(182969901776896L), 219, xa.k.a(183012851449856L), e3Var5.getId(), null, null, null, 60);
        I3 = new g3(xa.k.a(183042916220928L), 220, xa.k.a(183098750795776L), e3Var5.getId(), null, null, null, 60);
        J3 = new g3(xa.k.a(183133110534144L), 221, xa.k.a(183176060207104L), e3Var12.getId(), null, null, null, 60);
        K3 = new g3(xa.k.a(183206124978176L), 222, xa.k.a(183261959553024L), e3Var12.getId(), null, null, null, 60);
        String strA37 = xa.k.a(183296319291392L);
        String strA38 = xa.k.a(183339268964352L);
        e3 e3Var15 = e3.T;
        L3 = new g3(strA37, 223, strA38, e3Var15.getId(), null, null, null, 60);
        M3 = new g3(xa.k.a(183369333735424L), 224, xa.k.a(183425168310272L), e3Var15.getId(), null, null, null, 60);
        String strA39 = xa.k.a(183459528048640L);
        String strA40 = xa.k.a(183502477721600L);
        e3 e3Var16 = e3.G;
        N3 = new g3(strA39, 225, strA40, e3Var16.getId(), null, null, null, 60);
        O3 = new g3(xa.k.a(183532542492672L), 226, xa.k.a(183588377067520L), e3Var16.getId(), null, null, null, 60);
        P3 = new g3(xa.k.a(183622736805888L), 227, xa.k.a(183661391511552L), null, 0, null, null, 122);
        String strA41 = xa.k.a(183678571380736L);
        String strA42 = xa.k.a(183704341184512L);
        e3 e3Var17 = e3.f26569l0;
        Q3 = new g3(strA41, 228, strA42, e3Var17.getId(), null, null, null, 60);
        R3 = new g3(xa.k.a(183734405955584L), 229, xa.k.a(183760175759360L), e3Var5.getId(), null, null, null, 60);
        S3 = new g3(xa.k.a(183790240530432L), 230, xa.k.a(183816010334208L), e3Var17.getId(), null, null, null, 60);
        T3 = new g3(xa.k.a(183846075105280L), 231, xa.k.a(183871844909056L), e3Var8.getId(), null, null, null, 124);
        U3 = new g3(xa.k.a(183901909680128L), 232, xa.k.a(183927679483904L), e3Var17.getId(), null, null, null, 60);
        V3 = new g3(xa.k.a(183957744254976L), 233, xa.k.a(183983514058752L), e3Var5.getId(), null, null, null, 60);
        W3 = new g3(xa.k.a(184013578829824L), 234, xa.k.a(184039348633600L), e3Var17.getId(), null, null, null, 60);
        int i12 = 9;
        X3 = new g3(xa.k.a(184069413404672L), 235, xa.k.a(184116658044928L), null, 100, null, null, 122);
        Y3 = new g3(xa.k.a(184146722816000L), 236, xa.k.a(184193967456256L), null, 1, null, null, 122);
        Z3 = new g3(xa.k.a(184228327194624L), 237, xa.k.a(184266981900288L), null, null, bool2, new ah.r1(10), 86);
        f26650a4 = new g3(xa.k.a(184305636605952L), 238, xa.k.a(184391535951872L), null, 0, null, null, 58);
        f26655b4 = new g3(xa.k.a(184434485624832L), 239, xa.k.a(184546154774528L), null, 0, null, null, 58);
        f26660c4 = new g3(xa.k.a(184593399414784L), ct.f14579i, xa.k.a(184632054120448L), null, 0, null, null, 58);
        f26665d4 = new g3(xa.k.a(184675003793408L), 241, xa.k.a(184756608172032L), null, null, bool2, null, 118);
        f26670e4 = new g3(xa.k.a(184803852812288L), 242, xa.k.a(184838212550656L), null, null, bool, new fh.e(7), 22);
        f26675f4 = new g3(xa.k.a(184876867256320L), 243, xa.k.a(184979946471424L), null, 60, null, null, 58);
        f26680g4 = new g3(xa.k.a(185044370980864L), 244, xa.k.a(185095910588416L), xa.k.a(185156040130560L), null, null, null, 60);
        f26685h4 = new g3(xa.k.a(185173219999744L), 245, xa.k.a(185233349541888L), null, null, bool2, null, 118);
        f26691i4 = new g3(xa.k.a(185259119345664L), 246, xa.k.a(185319248887808L), null, null, bool, null, 118);
        f26696j4 = new g3(xa.k.a(185353608626176L), 247, xa.k.a(185439507972096L), null, null, bool2, null, 54);
        f26702k4 = new g3(xa.k.a(185508227448832L), 248, xa.k.a(185546882154496L), null, null, null, null, 62);
        f26708l4 = new g3(xa.k.a(185589831827456L), 249, xa.k.a(185632781500416L), null, null, null, null, 126);
        f26714m4 = new g3(xa.k.a(185645666402304L), 250, xa.k.a(185684321107968L), null, null, null, null, 126);
        f26720n4 = new g3(xa.k.a(185710090911744L), 251, xa.k.a(185765925486592L), null, null, bool2, null, 118);
        f26725o4 = new g3(xa.k.a(185808875159552L), 252, xa.k.a(185847529865216L), null, null, null, null, 126);
        f26731p4 = new g3(xa.k.a(185873299668992L), 253, xa.k.a(185924839276544L), xa.k.a(185980673851392L), null, null, null, 60);
        f26737q4 = new g3(xa.k.a(185989263785984L), 254, xa.k.a(186040803393536L), xa.k.a(186075163131904L), null, null, null, 60);
        f26743r4 = new g3(xa.k.a(186088048033792L), SnappyFramed.STREAM_IDENTIFIER_FLAG, xa.k.a(186143882608640L), null, null, bool2, null, 54);
        f26749s4 = new g3(xa.k.a(186169652412416L), 256, xa.k.a(186246961823744L), xa.k.a(186281321562112L), null, null, null, 60);
        f26755t4 = new g3(xa.k.a(186302796398592L), 257, xa.k.a(186380105809920L), null, 200, null, null, 58);
        f26760u4 = new g3(xa.k.a(186414465548288L), MediaPlayer.Event.Opening, xa.k.a(186453120253952L), null, null, null, new ah.w(10), 94);
        f26765v4 = new g3(xa.k.a(186487479992320L), MediaPlayer.Event.Buffering, xa.k.a(186539019599872L), null, 24, null, null, 58);
        f26771w4 = new g3(xa.k.a(186586264240128L), MediaPlayer.Event.Playing, xa.k.a(186633508880384L), null, null, bool2, null, 118);
        f26776x4 = new g3(xa.k.a(186663573651456L), MediaPlayer.Event.Paused, xa.k.a(186706523324416L), xa.k.a(186745178030080L), null, null, null, 124);
        f26782y4 = new g3(xa.k.a(186783832735744L), MediaPlayer.Event.Stopped, xa.k.a(186822487441408L), xa.k.a(186856847179776L), null, null, null, 124);
        f26788z4 = new g3(xa.k.a(186878322016256L), 263, xa.k.a(186929861623808L), null, null, bool, new ag.d0(10), 86);
        A4 = new g3(xa.k.a(186968516329472L), 264, xa.k.a(187020055937024L), null, null, bool, null, 118);
        B4 = new g3(xa.k.a(187054415675392L), MediaPlayer.Event.EndReached, xa.k.a(187101660315648L), xa.k.a(187140315021312L), null, null, null, 124);
        C4 = k();
        f26686i = new a();
        cc.n nVarI = cc.f.i(new ag.e0(i12));
        j = nVarI;
        f26697k = new AtomicReferenceArray<>(((g3[]) nVarI.getValue()).length);
        f26703l = cc.f.i(new ah.z(7));
        f26709m = cc.f.i(new ah.q2(10));
        f26715n = cc.f.i(new ah.x1(i11));
        f26721o = cc.f.i(new ah.r1(i12));
        f26726p = cc.f.i(new ah.w(i12));
        f26732q = cc.f.i(new ag.d0(i12));
        f26738r = cc.f.i(new ag.e0(i11));
        f26750t = cc.f.i(new ah.z(6));
        u = cc.f.i(new ah.q2(i12));
        f26761v = cc.f.i(new ah.x1(7));
    }

    public g3() {
        throw null;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g3(String str, int i10, String str2, String str3, Integer num, Boolean bool, pc.a aVar, int i11) {
        super(str, i10);
        str3 = (i11 & 2) != 0 ? null : str3;
        num = (i11 & 4) != 0 ? null : num;
        bool = (i11 & 8) != 0 ? null : bool;
        boolean z10 = (i11 & 16) != 0;
        aVar = (i11 & 32) != 0 ? null : aVar;
        boolean z11 = (i11 & 64) == 0;
        this.f26789a = str2;
        this.f26790b = str3;
        this.f26791c = num;
        this.f26792d = bool;
        this.f26793e = z10;
        this.f26794f = aVar;
        this.f26795g = z11;
        this.f26796h = bool != null;
    }

    public static final /* synthetic */ g3[] k() {
        return new g3[]{f26766w, f26772x, f26777y, f26783z, A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T, U, V, W, X, Y, Z, f26646a0, f26651b0, f26656c0, f26661d0, f26666e0, f26671f0, f26676g0, f26681h0, f26687i0, f26692j0, f26698k0, f26704l0, f26710m0, f26716n0, o0, f26727p0, f26733q0, f26739r0, f26745s0, f26751t0, f26756u0, f26762v0, f26767w0, f26773x0, f26778y0, f26784z0, A0, B0, C0, D0, E0, F0, G0, H0, I0, J0, K0, L0, M0, N0, O0, P0, Q0, R0, S0, T0, U0, V0, W0, X0, Y0, Z0, f26647a1, f26652b1, f26657c1, f26662d1, f26667e1, f26672f1, f26677g1, f26682h1, f26688i1, f26693j1, f26699k1, f26705l1, f26711m1, f26717n1, f26722o1, f26728p1, f26734q1, f26740r1, f26746s1, f26752t1, f26757u1, f26763v1, f26768w1, f26774x1, f26779y1, f26785z1, A1, B1, C1, D1, E1, F1, G1, H1, I1, J1, K1, L1, M1, N1, O1, P1, Q1, R1, S1, T1, U1, V1, W1, X1, Y1, Z1, f26648a2, f26653b2, f26658c2, f26663d2, f26668e2, f26673f2, f26678g2, f26683h2, f26689i2, f26694j2, f26700k2, f26706l2, f26712m2, f26718n2, f26723o2, f26729p2, f26735q2, f26741r2, f26747s2, f26753t2, f26758u2, f26764v2, f26769w2, x2, f26780y2, f26786z2, A2, B2, C2, D2, E2, F2, G2, H2, I2, J2, K2, L2, M2, N2, O2, P2, Q2, R2, S2, T2, U2, V2, W2, X2, Y2, Z2, f26649a3, f26654b3, f26659c3, f26664d3, f26669e3, f26674f3, f26679g3, f26684h3, f26690i3, f26695j3, f26701k3, f26707l3, f26713m3, f26719n3, f26724o3, f26730p3, f26736q3, f26742r3, f26748s3, f26754t3, f26759u3, v3, f26770w3, f26775x3, f26781y3, f26787z3, A3, B3, C3, D3, E3, F3, G3, H3, I3, J3, K3, L3, M3, N3, O3, P3, Q3, R3, S3, T3, U3, V3, W3, X3, Y3, Z3, f26650a4, f26655b4, f26660c4, f26665d4, f26670e4, f26675f4, f26680g4, f26685h4, f26691i4, f26696j4, f26702k4, f26708l4, f26714m4, f26720n4, f26725o4, f26731p4, f26737q4, f26743r4, f26749s4, f26755t4, f26760u4, f26765v4, f26771w4, f26776x4, f26782y4, f26788z4, A4, B4};
    }

    public static boolean m(g3 g3Var) {
        return g3Var.l(true);
    }

    public static List s(g3 g3Var, char c10) {
        String strY = g3Var.y(true);
        if (strY == null) {
            return dc.u.f21755a;
        }
        List listW = xc.n.W(strY, new char[]{c10}, 6);
        ArrayList arrayList = new ArrayList();
        Iterator it = listW.iterator();
        while (it.hasNext()) {
            String strE = ag.h0.E((String) it.next());
            if (strE != null) {
                arrayList.add(strE);
            }
        }
        return arrayList;
    }

    public static g3 valueOf(String str) {
        return (g3) Enum.valueOf(g3.class, str);
    }

    public static g3[] values() {
        return (g3[]) C4.clone();
    }

    public final boolean l(boolean z10) {
        String strY = y(z10);
        if (strY != null) {
            return Boolean.parseBoolean(strY);
        }
        String strV = v();
        if (strV != null) {
            return Boolean.parseBoolean(strV);
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int p() {
        f26686i.getClass();
        cc.j jVar = (cc.j) a.g().get(y(true));
        if (jVar != null) {
            return ((Number) jVar.f5588a).intValue();
        }
        return 0;
    }

    public final int q() {
        f26686i.getClass();
        Integer num = (Integer) ((Map) u.getValue()).get(y(true));
        return num != null ? num.intValue() : R.style.FontStyle_Normal;
    }

    public final boolean r() {
        String strX = x();
        return strX == null || strX.equals(v());
    }

    public final long t(boolean z10) {
        String strY = y(z10);
        if (strY != null) {
            try {
                return Long.parseLong(strY);
            } catch (NumberFormatException unused) {
            }
        }
        String strV = v();
        if (strV != null) {
            return Long.parseLong(strV);
        }
        return 0L;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0027  */
    /* JADX WARN: Code duplicated, block: B:12:0x002a A[RETURN] */
    public final e3 u() {
        String strY = y(true);
        e3.f26557f.getClass();
        for (e3 e3Var : (e3[]) e3.f26559g.getValue()) {
            if (kotlin.jvm.internal.l.a(e3Var.f26591a, strY)) {
                if (e3Var == null) {
                    return e3.f26561h;
                }
                return e3Var;
            }
        }
        e3Var = null;
        if (e3Var == null) {
            return e3.f26561h;
        }
        return e3Var;
    }

    public final String v() {
        HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
        String str = studio.scillarium.ottnavigator.a.f33449b.get(this.f26789a);
        if (str != null) {
            return str;
        }
        pc.a<String> aVar = this.f26794f;
        if (aVar != null) {
            return (String) aVar.invoke();
        }
        Integer num = this.f26791c;
        if (num != null) {
            return num.toString();
        }
        Boolean bool = this.f26792d;
        return bool != null ? bool.toString() : this.f26790b;
    }

    public final String x() {
        String strValueOf;
        a aVar = f26686i;
        int iOrdinal = ordinal();
        AtomicReferenceArray<String> atomicReferenceArray = f26697k;
        String str = atomicReferenceArray.get(iOrdinal);
        String[] strArr = xa.k.f36809a;
        if (str != null) {
            if (str.equals(ah.a.f(156229435392000L, strArr))) {
                return null;
            }
            return str;
        }
        ag.x<SparseArray<String>> xVar = lg.a.f27900a;
        String strR = nl.f29247a.r(this.f26789a);
        try {
            aVar.getClass();
            strValueOf = a.f().getString(strR, null);
        } catch (ClassCastException unused) {
            aVar.getClass();
            strValueOf = String.valueOf(a.f().getAll().get(strR));
        } catch (NullPointerException unused2) {
            cc.n nVar = ag.g0.f588c;
            xa.k.a(156255205195776L);
            strValueOf = null;
        }
        atomicReferenceArray.set(ordinal(), (strValueOf == null || xc.n.J(strValueOf)) ? ah.a.f(156293859901440L, strArr) : strValueOf);
        if (strValueOf == null || xc.n.J(strValueOf)) {
            return null;
        }
        return strValueOf;
    }

    public final String y(boolean z10) {
        if (z10 && this.f26795g) {
            if (x() == null) {
                return v();
            }
            if ((jg.a.f25653b & 64) == 64) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    return v();
                }
            } else if (!f3.f26628p.a()) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    return v();
                }
            }
        }
        String strX = x();
        return strX == null ? v() : strX;
    }
}
