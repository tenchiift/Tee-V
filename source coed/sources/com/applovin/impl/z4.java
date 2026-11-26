package com.applovin.impl;

import com.applovin.impl.adview.AppLovinTouchToClickListener;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.sdk.AppLovinAdSize;
import com.applovin.sdk.AppLovinEventTypes;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.DesugarCollections;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public class z4 implements Comparable {
    public static final z4 A;
    public static final z4 A0;
    public static final z4 A1;
    public static final z4 A2;
    public static final z4 A3;
    public static final z4 A4;
    public static final z4 A5;
    public static final z4 A6;
    public static final z4 B;
    public static final z4 B0;
    public static final z4 B1;
    public static final z4 B2;
    public static final z4 B3;
    public static final z4 B4;
    public static final z4 B5;
    public static final z4 B6;
    public static final z4 C;
    public static final z4 C0;
    public static final z4 C1;
    public static final z4 C2;
    public static final z4 C3;
    public static final z4 C4;
    public static final z4 C5;
    public static final z4 C6;
    public static final z4 D;
    public static final z4 D0;
    public static final z4 D1;
    public static final z4 D2;
    public static final z4 D3;
    public static final z4 D4;
    public static final z4 D5;
    public static final z4 D6;
    public static final z4 E;
    public static final z4 E0;
    public static final z4 E1;
    public static final z4 E2;
    public static final z4 E3;
    public static final z4 E4;
    public static final z4 E5;
    public static final z4 E6;
    public static final z4 F;
    public static final z4 F0;
    public static final z4 F1;
    public static final z4 F2;
    public static final z4 F3;
    public static final z4 F4;
    public static final z4 F5;
    public static final z4 F6;
    public static final z4 G;
    public static final z4 G0;
    public static final z4 G1;
    public static final z4 G2;
    public static final z4 G3;
    public static final z4 G4;
    public static final z4 G5;
    public static final z4 G6;
    public static final z4 H;
    public static final z4 H0;
    public static final z4 H1;
    public static final z4 H2;
    public static final z4 H3;
    public static final z4 H4;
    public static final z4 H5;
    public static final z4 H6;
    public static final z4 I;
    public static final z4 I0;
    public static final z4 I1;
    public static final z4 I2;
    public static final z4 I3;
    public static final z4 I4;
    public static final z4 I5;
    public static final z4 I6;
    public static final z4 J;
    public static final z4 J0;
    public static final z4 J1;
    public static final z4 J2;
    public static final z4 J3;
    public static final z4 J4;
    public static final z4 J5;
    public static final z4 J6;
    public static final z4 K;
    public static final z4 K0;
    public static final z4 K1;
    public static final z4 K2;
    public static final z4 K3;
    public static final z4 K4;
    public static final z4 K5;
    public static final z4 K6;
    public static final z4 L;
    public static final z4 L0;
    public static final z4 L1;
    public static final z4 L2;
    public static final z4 L3;
    public static final z4 L4;
    public static final z4 L5;
    public static final z4 L6;
    public static final z4 M;
    public static final z4 M0;
    public static final z4 M1;
    public static final z4 M2;
    public static final z4 M3;
    public static final z4 M4;
    public static final z4 M5;
    public static final z4 M6;
    public static final z4 N;
    public static final z4 N0;
    public static final z4 N1;
    public static final z4 N2;
    public static final z4 N3;
    public static final z4 N4;
    public static final z4 N5;
    public static final z4 N6;
    public static final z4 O;
    public static final z4 O0;
    public static final z4 O1;
    public static final z4 O2;
    public static final z4 O3;
    public static final z4 O4;
    public static final z4 O5;
    public static final z4 O6;
    public static final z4 P;
    public static final z4 P0;
    public static final z4 P1;
    public static final z4 P2;
    public static final z4 P3;
    public static final z4 P4;
    public static final z4 P5;
    public static final z4 P6;
    public static final z4 Q;
    public static final z4 Q0;
    public static final z4 Q1;
    public static final z4 Q2;
    public static final z4 Q3;
    public static final z4 Q4;
    public static final z4 Q5;
    public static final z4 Q6;
    public static final z4 R;
    public static final z4 R0;
    public static final z4 R1;
    public static final z4 R2;
    public static final z4 R3;
    public static final z4 R4;
    public static final z4 R5;
    public static final z4 R6;
    public static final z4 S;
    public static final z4 S0;
    public static final z4 S1;
    public static final z4 S2;
    public static final z4 S3;
    public static final z4 S4;
    public static final z4 S5;
    public static final z4 S6;
    public static final z4 T;
    public static final z4 T0;
    public static final z4 T1;
    public static final z4 T2;
    public static final z4 T3;
    public static final z4 T4;
    public static final z4 T5;
    public static final z4 T6;
    public static final z4 U;
    public static final z4 U0;
    public static final z4 U1;
    public static final z4 U2;
    public static final z4 U3;
    public static final z4 U4;
    public static final z4 U5;
    public static final z4 U6;
    public static final z4 V;
    public static final z4 V0;
    public static final z4 V1;
    public static final z4 V2;
    public static final z4 V3;
    public static final z4 V4;
    public static final z4 V5;
    public static final z4 V6;
    public static final z4 W;
    public static final z4 W0;
    public static final z4 W1;
    public static final z4 W2;
    public static final z4 W3;
    public static final z4 W4;
    public static final z4 W5;
    public static final z4 W6;
    public static final z4 X;
    public static final z4 X0;
    public static final z4 X1;
    public static final z4 X2;
    public static final z4 X3;
    public static final z4 X4;
    public static final z4 X5;
    public static final z4 X6;
    public static final z4 Y;
    public static final z4 Y0;
    public static final z4 Y1;
    public static final z4 Y2;
    public static final z4 Y3;
    public static final z4 Y4;
    public static final z4 Y5;
    public static final z4 Y6;
    public static final z4 Z;
    public static final z4 Z0;
    public static final z4 Z1;
    public static final z4 Z2;
    public static final z4 Z3;
    public static final z4 Z4;
    public static final z4 Z5;
    public static final z4 Z6;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public static final z4 f8986a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public static final z4 f8987a1;

    /* JADX INFO: renamed from: a2, reason: collision with root package name */
    public static final z4 f8988a2;

    /* JADX INFO: renamed from: a3, reason: collision with root package name */
    public static final z4 f8989a3;

    /* JADX INFO: renamed from: a4, reason: collision with root package name */
    public static final z4 f8990a4;

    /* JADX INFO: renamed from: a5, reason: collision with root package name */
    public static final z4 f8991a5;

    /* JADX INFO: renamed from: a6, reason: collision with root package name */
    public static final z4 f8992a6;

    /* JADX INFO: renamed from: a7, reason: collision with root package name */
    public static final z4 f8993a7;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final z4 f8994b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public static final z4 f8995b1;

    /* JADX INFO: renamed from: b2, reason: collision with root package name */
    public static final z4 f8996b2;

    /* JADX INFO: renamed from: b3, reason: collision with root package name */
    public static final z4 f8997b3;

    /* JADX INFO: renamed from: b4, reason: collision with root package name */
    public static final z4 f8998b4;

    /* JADX INFO: renamed from: b5, reason: collision with root package name */
    public static final z4 f8999b5;

    /* JADX INFO: renamed from: b6, reason: collision with root package name */
    public static final z4 f9000b6;

    /* JADX INFO: renamed from: b7, reason: collision with root package name */
    public static final z4 f9001b7;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final z4 f9003c0;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public static final z4 f9004c1;

    /* JADX INFO: renamed from: c2, reason: collision with root package name */
    public static final z4 f9005c2;

    /* JADX INFO: renamed from: c3, reason: collision with root package name */
    public static final z4 f9006c3;

    /* JADX INFO: renamed from: c4, reason: collision with root package name */
    public static final z4 f9007c4;

    /* JADX INFO: renamed from: c5, reason: collision with root package name */
    public static final z4 f9008c5;

    /* JADX INFO: renamed from: c6, reason: collision with root package name */
    public static final z4 f9009c6;

    /* JADX INFO: renamed from: c7, reason: collision with root package name */
    public static final z4 f9010c7;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final z4 f9012d0;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public static final z4 f9013d1;

    /* JADX INFO: renamed from: d2, reason: collision with root package name */
    public static final z4 f9014d2;

    /* JADX INFO: renamed from: d3, reason: collision with root package name */
    public static final z4 f9015d3;

    /* JADX INFO: renamed from: d4, reason: collision with root package name */
    public static final z4 f9016d4;

    /* JADX INFO: renamed from: d5, reason: collision with root package name */
    public static final z4 f9017d5;

    /* JADX INFO: renamed from: d6, reason: collision with root package name */
    public static final z4 f9018d6;

    /* JADX INFO: renamed from: d7, reason: collision with root package name */
    public static final z4 f9019d7;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final z4 f9020e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final z4 f9021e0;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public static final z4 f9022e1;

    /* JADX INFO: renamed from: e2, reason: collision with root package name */
    public static final z4 f9023e2;

    /* JADX INFO: renamed from: e3, reason: collision with root package name */
    public static final z4 f9024e3;

    /* JADX INFO: renamed from: e4, reason: collision with root package name */
    public static final z4 f9025e4;

    /* JADX INFO: renamed from: e5, reason: collision with root package name */
    public static final z4 f9026e5;

    /* JADX INFO: renamed from: e6, reason: collision with root package name */
    public static final z4 f9027e6;

    /* JADX INFO: renamed from: e7, reason: collision with root package name */
    public static final z4 f9028e7;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final z4 f9029f;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public static final z4 f9030f0;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public static final z4 f9031f1;

    /* JADX INFO: renamed from: f2, reason: collision with root package name */
    public static final z4 f9032f2;

    /* JADX INFO: renamed from: f3, reason: collision with root package name */
    public static final z4 f9033f3;

    /* JADX INFO: renamed from: f4, reason: collision with root package name */
    public static final z4 f9034f4;

    /* JADX INFO: renamed from: f5, reason: collision with root package name */
    public static final z4 f9035f5;

    /* JADX INFO: renamed from: f6, reason: collision with root package name */
    public static final z4 f9036f6;

    /* JADX INFO: renamed from: f7, reason: collision with root package name */
    public static final z4 f9037f7;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final z4 f9038g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public static final z4 f9039g0;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public static final z4 f9040g1;

    /* JADX INFO: renamed from: g2, reason: collision with root package name */
    public static final z4 f9041g2;

    /* JADX INFO: renamed from: g3, reason: collision with root package name */
    public static final z4 f9042g3;

    /* JADX INFO: renamed from: g4, reason: collision with root package name */
    public static final z4 f9043g4;

    /* JADX INFO: renamed from: g5, reason: collision with root package name */
    public static final z4 f9044g5;

    /* JADX INFO: renamed from: g6, reason: collision with root package name */
    public static final z4 f9045g6;

    /* JADX INFO: renamed from: g7, reason: collision with root package name */
    public static final z4 f9046g7;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final z4 f9047h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public static final z4 f9048h0;

    /* JADX INFO: renamed from: h1, reason: collision with root package name */
    public static final z4 f9049h1;

    /* JADX INFO: renamed from: h2, reason: collision with root package name */
    public static final z4 f9050h2;

    /* JADX INFO: renamed from: h3, reason: collision with root package name */
    public static final z4 f9051h3;

    /* JADX INFO: renamed from: h4, reason: collision with root package name */
    public static final z4 f9052h4;

    /* JADX INFO: renamed from: h5, reason: collision with root package name */
    public static final z4 f9053h5;

    /* JADX INFO: renamed from: h6, reason: collision with root package name */
    public static final z4 f9054h6;

    /* JADX INFO: renamed from: h7, reason: collision with root package name */
    public static final z4 f9055h7;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final z4 f9056i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public static final z4 f9057i0;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public static final z4 f9058i1;

    /* JADX INFO: renamed from: i2, reason: collision with root package name */
    public static final z4 f9059i2;

    /* JADX INFO: renamed from: i3, reason: collision with root package name */
    public static final z4 f9060i3;

    /* JADX INFO: renamed from: i4, reason: collision with root package name */
    public static final z4 f9061i4;

    /* JADX INFO: renamed from: i5, reason: collision with root package name */
    public static final z4 f9062i5;

    /* JADX INFO: renamed from: i6, reason: collision with root package name */
    public static final z4 f9063i6;

    /* JADX INFO: renamed from: i7, reason: collision with root package name */
    public static final z4 f9064i7;
    public static final z4 j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final z4 f9065j0;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public static final z4 f9066j1;

    /* JADX INFO: renamed from: j2, reason: collision with root package name */
    public static final z4 f9067j2;

    /* JADX INFO: renamed from: j3, reason: collision with root package name */
    public static final z4 f9068j3;

    /* JADX INFO: renamed from: j4, reason: collision with root package name */
    public static final z4 f9069j4;

    /* JADX INFO: renamed from: j5, reason: collision with root package name */
    public static final z4 f9070j5;

    /* JADX INFO: renamed from: j6, reason: collision with root package name */
    public static final z4 f9071j6;

    /* JADX INFO: renamed from: j7, reason: collision with root package name */
    public static final z4 f9072j7;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final z4 f9073k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final z4 f9074k0;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public static final z4 f9075k1;

    /* JADX INFO: renamed from: k2, reason: collision with root package name */
    public static final z4 f9076k2;

    /* JADX INFO: renamed from: k3, reason: collision with root package name */
    public static final z4 f9077k3;

    /* JADX INFO: renamed from: k4, reason: collision with root package name */
    public static final z4 f9078k4;

    /* JADX INFO: renamed from: k5, reason: collision with root package name */
    public static final z4 f9079k5;

    /* JADX INFO: renamed from: k6, reason: collision with root package name */
    public static final z4 f9080k6;

    /* JADX INFO: renamed from: k7, reason: collision with root package name */
    public static final z4 f9081k7;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final z4 f9082l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public static final z4 f9083l0;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public static final z4 f9084l1;

    /* JADX INFO: renamed from: l2, reason: collision with root package name */
    public static final z4 f9085l2;

    /* JADX INFO: renamed from: l3, reason: collision with root package name */
    public static final z4 f9086l3;

    /* JADX INFO: renamed from: l4, reason: collision with root package name */
    public static final z4 f9087l4;

    /* JADX INFO: renamed from: l5, reason: collision with root package name */
    public static final z4 f9088l5;

    /* JADX INFO: renamed from: l6, reason: collision with root package name */
    public static final z4 f9089l6;

    /* JADX INFO: renamed from: l7, reason: collision with root package name */
    public static final z4 f9090l7;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final z4 f9091m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public static final z4 f9092m0;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public static final z4 f9093m1;

    /* JADX INFO: renamed from: m2, reason: collision with root package name */
    public static final z4 f9094m2;

    /* JADX INFO: renamed from: m3, reason: collision with root package name */
    public static final z4 f9095m3;

    /* JADX INFO: renamed from: m4, reason: collision with root package name */
    public static final z4 f9096m4;

    /* JADX INFO: renamed from: m5, reason: collision with root package name */
    public static final z4 f9097m5;

    /* JADX INFO: renamed from: m6, reason: collision with root package name */
    public static final z4 f9098m6;

    /* JADX INFO: renamed from: m7, reason: collision with root package name */
    public static final z4 f9099m7;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final z4 f9100n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public static final z4 f9101n0;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public static final z4 f9102n1;

    /* JADX INFO: renamed from: n2, reason: collision with root package name */
    public static final z4 f9103n2;

    /* JADX INFO: renamed from: n3, reason: collision with root package name */
    public static final z4 f9104n3;

    /* JADX INFO: renamed from: n4, reason: collision with root package name */
    public static final z4 f9105n4;

    /* JADX INFO: renamed from: n5, reason: collision with root package name */
    public static final z4 f9106n5;

    /* JADX INFO: renamed from: n6, reason: collision with root package name */
    public static final z4 f9107n6;

    /* JADX INFO: renamed from: n7, reason: collision with root package name */
    public static final z4 f9108n7;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final z4 f9109o;
    public static final z4 o0;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public static final z4 f9110o1;

    /* JADX INFO: renamed from: o2, reason: collision with root package name */
    public static final z4 f9111o2;

    /* JADX INFO: renamed from: o3, reason: collision with root package name */
    public static final z4 f9112o3;

    /* JADX INFO: renamed from: o4, reason: collision with root package name */
    public static final z4 f9113o4;

    /* JADX INFO: renamed from: o5, reason: collision with root package name */
    public static final z4 f9114o5;

    /* JADX INFO: renamed from: o6, reason: collision with root package name */
    public static final z4 f9115o6;

    /* JADX INFO: renamed from: o7, reason: collision with root package name */
    public static final z4 f9116o7;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final z4 f9117p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public static final z4 f9118p0;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public static final z4 f9119p1;

    /* JADX INFO: renamed from: p2, reason: collision with root package name */
    public static final z4 f9120p2;

    /* JADX INFO: renamed from: p3, reason: collision with root package name */
    public static final z4 f9121p3;

    /* JADX INFO: renamed from: p4, reason: collision with root package name */
    public static final z4 f9122p4;

    /* JADX INFO: renamed from: p5, reason: collision with root package name */
    public static final z4 f9123p5;
    public static final z4 p6;

    /* JADX INFO: renamed from: p7, reason: collision with root package name */
    public static final z4 f9124p7;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final z4 f9125q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public static final z4 f9126q0;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public static final z4 f9127q1;

    /* JADX INFO: renamed from: q2, reason: collision with root package name */
    public static final z4 f9128q2;

    /* JADX INFO: renamed from: q3, reason: collision with root package name */
    public static final z4 f9129q3;

    /* JADX INFO: renamed from: q4, reason: collision with root package name */
    public static final z4 f9130q4;

    /* JADX INFO: renamed from: q5, reason: collision with root package name */
    public static final z4 f9131q5;

    /* JADX INFO: renamed from: q6, reason: collision with root package name */
    public static final z4 f9132q6;

    /* JADX INFO: renamed from: q7, reason: collision with root package name */
    public static final z4 f9133q7;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final z4 f9134r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public static final z4 f9135r0;

    /* JADX INFO: renamed from: r1, reason: collision with root package name */
    public static final z4 f9136r1;

    /* JADX INFO: renamed from: r2, reason: collision with root package name */
    public static final z4 f9137r2;

    /* JADX INFO: renamed from: r3, reason: collision with root package name */
    public static final z4 f9138r3;

    /* JADX INFO: renamed from: r4, reason: collision with root package name */
    public static final z4 f9139r4;

    /* JADX INFO: renamed from: r5, reason: collision with root package name */
    public static final z4 f9140r5;

    /* JADX INFO: renamed from: r6, reason: collision with root package name */
    public static final z4 f9141r6;

    /* JADX INFO: renamed from: r7, reason: collision with root package name */
    public static final z4 f9142r7;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final z4 f9143s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public static final z4 f9144s0;

    /* JADX INFO: renamed from: s1, reason: collision with root package name */
    public static final z4 f9145s1;

    /* JADX INFO: renamed from: s2, reason: collision with root package name */
    public static final z4 f9146s2;

    /* JADX INFO: renamed from: s3, reason: collision with root package name */
    public static final z4 f9147s3;

    /* JADX INFO: renamed from: s4, reason: collision with root package name */
    public static final z4 f9148s4;

    /* JADX INFO: renamed from: s5, reason: collision with root package name */
    public static final z4 f9149s5;

    /* JADX INFO: renamed from: s6, reason: collision with root package name */
    public static final z4 f9150s6;

    /* JADX INFO: renamed from: s7, reason: collision with root package name */
    public static final z4 f9151s7;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final z4 f9152t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public static final z4 f9153t0;

    /* JADX INFO: renamed from: t1, reason: collision with root package name */
    public static final z4 f9154t1;

    /* JADX INFO: renamed from: t2, reason: collision with root package name */
    public static final z4 f9155t2;

    /* JADX INFO: renamed from: t3, reason: collision with root package name */
    public static final z4 f9156t3;

    /* JADX INFO: renamed from: t4, reason: collision with root package name */
    public static final z4 f9157t4;

    /* JADX INFO: renamed from: t5, reason: collision with root package name */
    public static final z4 f9158t5;

    /* JADX INFO: renamed from: t6, reason: collision with root package name */
    public static final z4 f9159t6;

    /* JADX INFO: renamed from: t7, reason: collision with root package name */
    public static final z4 f9160t7;
    public static final z4 u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public static final z4 f9161u0;

    /* JADX INFO: renamed from: u1, reason: collision with root package name */
    public static final z4 f9162u1;

    /* JADX INFO: renamed from: u2, reason: collision with root package name */
    public static final z4 f9163u2;

    /* JADX INFO: renamed from: u3, reason: collision with root package name */
    public static final z4 f9164u3;

    /* JADX INFO: renamed from: u4, reason: collision with root package name */
    public static final z4 f9165u4;

    /* JADX INFO: renamed from: u5, reason: collision with root package name */
    public static final z4 f9166u5;

    /* JADX INFO: renamed from: u6, reason: collision with root package name */
    public static final z4 f9167u6;

    /* JADX INFO: renamed from: u7, reason: collision with root package name */
    public static final z4 f9168u7;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final z4 f9169v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public static final z4 f9170v0;

    /* JADX INFO: renamed from: v1, reason: collision with root package name */
    public static final z4 f9171v1;

    /* JADX INFO: renamed from: v2, reason: collision with root package name */
    public static final z4 f9172v2;
    public static final z4 v3;

    /* JADX INFO: renamed from: v4, reason: collision with root package name */
    public static final z4 f9173v4;

    /* JADX INFO: renamed from: v5, reason: collision with root package name */
    public static final z4 f9174v5;

    /* JADX INFO: renamed from: v6, reason: collision with root package name */
    public static final z4 f9175v6;

    /* JADX INFO: renamed from: v7, reason: collision with root package name */
    public static final z4 f9176v7;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final z4 f9177w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public static final z4 f9178w0;

    /* JADX INFO: renamed from: w1, reason: collision with root package name */
    public static final z4 f9179w1;

    /* JADX INFO: renamed from: w2, reason: collision with root package name */
    public static final z4 f9180w2;

    /* JADX INFO: renamed from: w3, reason: collision with root package name */
    public static final z4 f9181w3;

    /* JADX INFO: renamed from: w4, reason: collision with root package name */
    public static final z4 f9182w4;

    /* JADX INFO: renamed from: w5, reason: collision with root package name */
    public static final z4 f9183w5;

    /* JADX INFO: renamed from: w6, reason: collision with root package name */
    public static final z4 f9184w6;

    /* JADX INFO: renamed from: w7, reason: collision with root package name */
    public static final z4 f9185w7;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final z4 f9186x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public static final z4 f9187x0;

    /* JADX INFO: renamed from: x1, reason: collision with root package name */
    public static final z4 f9188x1;
    public static final z4 x2;

    /* JADX INFO: renamed from: x3, reason: collision with root package name */
    public static final z4 f9189x3;

    /* JADX INFO: renamed from: x4, reason: collision with root package name */
    public static final z4 f9190x4;

    /* JADX INFO: renamed from: x5, reason: collision with root package name */
    public static final z4 f9191x5;

    /* JADX INFO: renamed from: x6, reason: collision with root package name */
    public static final z4 f9192x6;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final z4 f9193y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public static final z4 f9194y0;

    /* JADX INFO: renamed from: y1, reason: collision with root package name */
    public static final z4 f9195y1;

    /* JADX INFO: renamed from: y2, reason: collision with root package name */
    public static final z4 f9196y2;

    /* JADX INFO: renamed from: y3, reason: collision with root package name */
    public static final z4 f9197y3;

    /* JADX INFO: renamed from: y4, reason: collision with root package name */
    public static final z4 f9198y4;

    /* JADX INFO: renamed from: y5, reason: collision with root package name */
    public static final z4 f9199y5;

    /* JADX INFO: renamed from: y6, reason: collision with root package name */
    public static final z4 f9200y6;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final z4 f9201z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public static final z4 f9202z0;

    /* JADX INFO: renamed from: z1, reason: collision with root package name */
    public static final z4 f9203z1;

    /* JADX INFO: renamed from: z2, reason: collision with root package name */
    public static final z4 f9204z2;

    /* JADX INFO: renamed from: z3, reason: collision with root package name */
    public static final z4 f9205z3;

    /* JADX INFO: renamed from: z4, reason: collision with root package name */
    public static final z4 f9206z4;

    /* JADX INFO: renamed from: z5, reason: collision with root package name */
    public static final z4 f9207z5;

    /* JADX INFO: renamed from: z6, reason: collision with root package name */
    public static final z4 f9208z6;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f9209a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f9210b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final List f9002c = Arrays.asList(Boolean.class, Float.class, Double.class, Integer.class, Long.class, String.class);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Map f9011d = new HashMap(512);

    static {
        Boolean bool = Boolean.FALSE;
        f9020e = a("is_disabled", bool);
        f9029f = a("device_id", "");
        Boolean bool2 = Boolean.TRUE;
        f9038g = a("rss", bool2);
        f9047h = a("rssoitf", bool);
        f9056i = a("cpoitf", bool);
        j = a("device_token", "");
        f9073k = a("is_verbose_logging", bool);
        f9082l = a("sc", "");
        f9091m = a("sc2", "");
        f9100n = a("sc3", "");
        f9109o = a("server_installed_at", "");
        f9117p = a("clear_completion_callback_on_failure", bool);
        f9125q = a("sicd_ms", 0L);
        f9134r = a("logcat_max_line_size", 1000);
        f9143s = a("exception_handler_enabled", bool2);
        f9152t = a("md", "");
        u = a("lsu", bool);
        f9169v = a("tla_ms", -1L);
        f9177w = a("uactlac", bool);
        f9186x = a("vsk", bool);
        f9193y = a("avt_ms", -1L);
        f9201z = a("avsves", bool);
        A = a("avrctr", "");
        B = a("error_reporter_v1_sample_percent", 100);
        C = a("health_events_reporter_v1_endpoint", "http://=");
        D = a("health_events_reporter_v1_event_level_sampling_percentages", "");
        Float fValueOf = Float.valueOf(-1.0f);
        E = a("health_events_reporter_v1_ad_sampling_percent", fValueOf);
        F = a("health_events_reporter_v1_error_sampling_percent", fValueOf);
        G = a("health_events_reporter_v1_user_session_sampling_percent", fValueOf);
        H = a("health_events_reporter_v1_sampling_percent", Float.valueOf(1.0f));
        I = a("health_events_reporter_v1_batch_grouped_events", bool);
        J = a("health_events_reporter_should_skip_al_events_in_max", bool);
        K = a("health_events_reporter_valid_network_status_codes", "");
        L = a("health_events_reporter_include_cached_asset_info", bool);
        M = a("health_events_reporter_include_html_source", bool);
        N = a("stps", 2);
        O = a("auxiliary_operations_threads", 1);
        P = a("apsobt", bool2);
        Q = a("tmtp", 1);
        R = a("network_thread_count", 2);
        S = a("ntp", 5);
        T = a("ueq", bool);
        U = a("coretc", 1);
        V = a("cachetc", 1);
        W = a("mtc", 1);
        X = a("ttc", 1);
        Y = a("otc", 1);
        Z = a("uaeq", bool);
        f8986a0 = a("init_omsdk", bool2);
        f8994b0 = a("omsdk_partner_name", "applovin");
        TimeUnit timeUnit = TimeUnit.SECONDS;
        f9003c0 = a3.c.b("ttc_max_click_duration_ms", 1L, timeUnit);
        f9012d0 = a("ttc_max_click_distance_dp", 10);
        AppLovinTouchToClickListener.ClickRecognitionState clickRecognitionState = AppLovinTouchToClickListener.ClickRecognitionState.ACTION_DOWN;
        f9021e0 = a("ttc_acrsv2a", Integer.valueOf(clickRecognitionState.ordinal()));
        f9030f0 = a("ttc_acrsnv", Integer.valueOf(clickRecognitionState.ordinal()));
        f9039g0 = a("ttc_acrsn", Integer.valueOf(clickRecognitionState.ordinal()));
        f9048h0 = a("ttc_edge_buffer_dp", 0);
        f9057i0 = a("whitelisted_postback_endpoints", "http://=");
        f9065j0 = a("fetch_settings_endpoint", "http://=");
        f9074k0 = a("fetch_settings_backup_endpoint", "http://=");
        f9083l0 = a("adserver_endpoint", "http://=");
        f9092m0 = a("adserver_backup_endpoint", "http://=");
        f9101n0 = a("api_endpoint", "http://=");
        o0 = a("api_backup_endpoint", "http://=");
        f9118p0 = a("event_tracking_endpoint_v2", "http://=");
        f9126q0 = a("event_tracking_backup_endpoint_v2", "http://=");
        f9135r0 = a("eete", "http://=");
        f9144s0 = a("eetbe", "");
        f9153t0 = a("webview_network_error_endpoints_to_report", "TryRoom");
        f9161u0 = a("vle", "");
        f9170v0 = a("vlbe", "");
        f9178w0 = a("vlep", "");
        f9187x0 = a("token_type_prefixes_r", "4!");
        f9194y0 = a("token_type_prefixes_arj", "json_v3!");
        f9202z0 = a("top_level_events", "landing,paused,resumed,cf_start,tos_ok,gdpr_ok,ref,rdf,checkout,iap");
        A0 = a("axon_events", a9.b.d(new CharSequence[]{"rewarded_ad_opportunity", "ad_view", "ad_clicked", "page_view", "view_item", "add_to_cart", "begin_checkout", "purchase", "add_payment_info", "remove_from_cart", "view_cart", "wishlist_updated", "refund_requested", "financial_deposit", "financial_withdraw", "financial_transaction", "level_start", "level_complete", "level_fail", "virtual_resource_transaction", "tutorial_complete", "energy_depleted", "use_prop", "game_shop_enter", "generate_lead", AppLovinEventTypes.USER_LOGGED_IN, "sign_up", AppLovinEventTypes.USER_EXECUTED_SEARCH, "product_review", "app_open", "account_verification_start", "account_verification_complete", "order", "account_linked", "friend_invite", "gift_transaction", "group_joined", "chat_sent", "post_view", "post_created", "subscribe", "start_trial"}));
        B0 = a("max_tracked_axon_events", 20);
        C0 = a("cache_file_ttl_seconds", Long.valueOf(TimeUnit.DAYS.toSeconds(1L)));
        D0 = a("cache_max_size_mb", -1);
        E0 = a("precache_delimiters", ")]', ");
        F0 = a("ad_resource_caching_enabled", bool2);
        G0 = a("resource_cache_prefix", "http://=");
        H0 = a("preserved_cached_assets", "sound_off.png,sound_on.png,closeOptOut.png,1381250003_28x28.png,zepto-1.1.3.min.js,jquery-2.1.1.min.js,jquery-1.9.1.min.js,jquery.knob.js");
        I0 = a("resource_max_filename_length", Integer.valueOf(SnappyFramed.STREAM_IDENTIFIER_FLAG));
        J0 = a("ccrc", bool);
        K0 = a("ustpfcrc", bool);
        L0 = a("mcct", 3);
        M0 = a("mchct", 3);
        N0 = a("dfirf", bool);
        O0 = a("dfipf", bool);
        P0 = a("dcrome", bool);
        Q0 = a("dcrobs", bool);
        R0 = a("pcro", bool);
        S0 = a("serfaad", bool);
        T0 = a("mdafra", 1);
        U0 = a("ssch", bool2);
        V0 = a("suaf", bool);
        W0 = a("lfblrs", bool);
        X0 = a("pawnrrm", bool);
        Y0 = a("rctoa", bool);
        Z0 = a("staurao", bool);
        f8987a1 = a("altb_ms", -1L);
        f8995b1 = a("ape", bool);
        f9004c1 = a("pafqi", bool);
        TimeUnit timeUnit2 = TimeUnit.MINUTES;
        f9013d1 = a3.c.b("pae_ms", 5L, timeUnit2);
        f9022e1 = a3.c.b("pamttl_ms", 5L, timeUnit);
        f9031f1 = a("saewib", bool);
        f9040g1 = a("fsae_ms", -1L);
        f9049h1 = a("raae", bool);
        f9058i1 = a("vr_retry_count_v1", 1);
        f9066j1 = a("cr_retry_count_v1", 1);
        f9075k1 = a("saru", bool);
        f9084l1 = a("spvtzians", bool);
        f9093m1 = a("close_button_touch_area", 0);
        f9102n1 = a("close_button_outside_touch_area", 0);
        f9110o1 = a("creative_debugger_enabled", bool2);
        f9119p1 = a("smdfhcdb", bool2);
        f9127q1 = a("use_background_view_for_ad_clicks", bool2);
        f9136r1 = a3.c.b("viewability_adview_imp_delay_ms", 1L, timeUnit);
        f9145s1 = a("viewability_adview_banner_min_width", 320);
        f9154t1 = a("viewability_adview_banner_min_height", Integer.valueOf(AppLovinAdSize.BANNER.getHeight()));
        MaxAdFormat maxAdFormat = MaxAdFormat.MREC;
        f9162u1 = a("viewability_adview_mrec_min_width", Integer.valueOf(maxAdFormat.getSize().getWidth()));
        f9171v1 = a("viewability_adview_mrec_min_height", Integer.valueOf(maxAdFormat.getSize().getHeight()));
        f9179w1 = a("viewability_adview_leader_min_width", 728);
        f9188x1 = a("viewability_adview_leader_min_height", Integer.valueOf(AppLovinAdSize.LEADER.getHeight()));
        f9195y1 = a("viewability_adview_native_min_width", 0);
        f9203z1 = a("viewability_adview_native_min_height", 0);
        A1 = a("viewability_adview_min_alpha", Float.valueOf(10.0f));
        B1 = a3.c.b("viewability_timer_min_visible_ms", 1L, timeUnit);
        C1 = a("viewability_timer_interval_ms", 100L);
        D1 = a("expandable_close_button_size", 27);
        E1 = a("expandable_h_close_button_margin", 10);
        F1 = a("expandable_t_close_button_margin", 10);
        G1 = a("expandable_lhs_close_button", bool);
        H1 = a("expandable_close_button_touch_area", 0);
        I1 = a("forward_lifecycle_events_to_adview_webview", bool);
        J1 = a("forward_in_app_browser_events_to_adview_webview", bool);
        K1 = a("forward_external_redirect_events_to_adview_webview", bool);
        L1 = a("forward_preload_events_to_adview_webview", bool);
        M1 = a("iaad", bool);
        N1 = a3.c.b("fullscreen_ad_pending_display_state_timeout_ms", 10L, timeUnit);
        O1 = a3.c.b("fullscreen_ad_showing_state_timeout_ms", 2L, timeUnit2);
        P1 = a("lhs_close_button_video", bool);
        Q1 = a("close_button_right_margin_video", 4);
        R1 = a("close_button_size_video", 30);
        S1 = a("close_button_top_margin_video", 8);
        T1 = a("video_countdown_clock_margin", 10);
        U1 = a("video_countdown_clock_gravity", 83);
        V1 = a("countdown_clock_size", 32);
        W1 = a("countdown_clock_stroke_size", 4);
        X1 = a("countdown_clock_text_size", 28);
        Y1 = a("draw_countdown_clock", bool2);
        Z1 = a("inter_display_delay", 200L);
        f8988a2 = a("maximum_close_button_delay_seconds", 999L);
        f8996b2 = a("respect_close_button", bool2);
        f9005c2 = a("lhs_skip_button", bool2);
        f9014d2 = a("mute_controls_enabled", bool);
        f9023e2 = a("allow_user_muting", bool2);
        f9032f2 = a("mute_videos", bool);
        f9041g2 = a("show_mute_by_default", bool);
        f9050h2 = a("mute_with_user_settings", bool2);
        f9059i2 = a("mute_button_size", 32);
        f9067j2 = a("mute_button_margin", 10);
        f9076k2 = a("mute_button_gravity", 85);
        f9085l2 = a("progress_bar_step", 25L);
        f9094m2 = a("progress_bar_scale", 10000);
        f9103n2 = a("progress_bar_vertical_padding", -8);
        f9111o2 = a("vs_buffer_indicator_size", 50);
        f9120p2 = a("video_zero_length_as_computed", bool);
        f9128q2 = a("set_poststitial_muted_initial_delay_ms", 500L);
        f9137r2 = a("fsahrpg", bool2);
        f9146s2 = a("eaafrwsoa", bool2);
        f9155t2 = a("postitial_progress_bar_step_ms", 25L);
        f9163u2 = a("postitial_progress_bar_on_bottom", bool2);
        f9172v2 = a("postitial_progress_bar_vertical_padding", -8);
        f9180w2 = a("postitial_progress_bar_scale", 10000);
        x2 = a("fahosu", bool);
        f9196y2 = a("system_insets_mask", Integer.valueOf(q7.g()));
        f9204z2 = a("system_bars_hide_list", "");
        A2 = a("aarwdc", bool);
        B2 = a("track_app_killed", bool);
        C2 = a("track_ad_duration", bool);
        D2 = a3.c.b("track_ad_duration_interval_ms", 1L, timeUnit);
        E2 = a("simplified_app_killed_detection", bool);
        F2 = a3.c.b("app_closed_time_threshold_for_app_killed_event_ms", 60L, timeUnit);
        G2 = a("track_app_killed_during_mediated_ad", bool);
        H2 = a("track_mediated_ad_duration_interval_ms", -1L);
        I2 = a3.c.b("app_closed_time_threshold_for_app_killed_during_mediated_ad_event_ms", 60L, timeUnit);
        J2 = a("nsuttcl", bool);
        K2 = a("submit_postback_timeout", Integer.valueOf((int) timeUnit.toMillis(10L)));
        L2 = a("submit_postback_retries", 4);
        M2 = a("max_postback_attempts", 3);
        N2 = a("max_persisted_postbacks", 100);
        O2 = a("submit_web_tracker_timeout", Integer.valueOf((int) timeUnit.toMillis(7L)));
        P2 = a("sossp", bool);
        Q2 = a("spp", bool2);
        R2 = a("fire_native_ad_postbacks_from_webview", bool);
        S2 = a("use_requests_for_native_ad_click_postbacks", bool);
        T2 = a("preload_postback_webview", bool);
        U2 = a("sejwp", bool);
        V2 = a3.c.b("ejt_ms", 5L, timeUnit);
        W2 = a("stahcmi", bool);
        X2 = a("get_retry_delay_v1", Integer.valueOf((int) timeUnit.toMillis(10L)));
        Y2 = a("http_connection_timeout", Integer.valueOf((int) timeUnit.toMillis(30L)));
        Z2 = a("http_socket_timeout", Integer.valueOf((int) timeUnit.toMillis(20L)));
        f8989a3 = a("fetch_ad_connection_timeout", Integer.valueOf((int) timeUnit.toMillis(30L)));
        f8997b3 = a("fetch_ad_retry_count_v1", 1);
        f9006c3 = a("faer", bool);
        f9015d3 = a("faroae", bool);
        f9024e3 = a("submit_data_retry_count_v1", 1);
        f9033f3 = a("response_buffer_size", 16000);
        f9042g3 = a("fetch_basic_settings_connection_timeout_ms", Integer.valueOf((int) timeUnit.toMillis(10L)));
        f9051h3 = a("fetch_basic_settings_retry_count", 3);
        f9060i3 = a("fetch_basic_settings_on_reconnect", bool);
        f9068j3 = a("skip_fetch_basic_settings_if_not_connected", bool);
        f9077k3 = a("fetch_basic_settings_retry_delay_ms", Integer.valueOf((int) timeUnit.toMillis(2L)));
        f9086l3 = a("idflrwbe", bool);
        f9095m3 = a("falawpr", bool);
        f9104n3 = a("sort_query_parameters", bool);
        f9112o3 = a3.c.b("communicator_request_timeout_ms", 10L, timeUnit);
        f9121p3 = a("communicator_request_retry_count", 3);
        f9129q3 = a3.c.b("communicator_request_retry_delay_ms", 2L, timeUnit);
        f9138r3 = a("rfbsd_ms", -1L);
        f9147s3 = a("ehkpd_ms", 500L);
        f9156t3 = a("rironc", bool);
        f9164u3 = a("rroncbd", bool);
        v3 = a3.c.b("wverc_ms", 5L, timeUnit);
        f9181w3 = a("scrsifm", bool);
        f9189x3 = a("suohfrl", bool);
        f9197y3 = a("lvrc", 1);
        f9205z3 = a("spbuuws", bool);
        A3 = a("session_tracking_cooldown_on_event_fire", bool2);
        B3 = a("session_tracking_resumed_cooldown_minutes", 90L);
        C3 = a("session_tracking_paused_cooldown_minutes", 90L);
        D3 = a("qq", bool);
        E3 = a("qq1", bool2);
        F3 = a("qq2", bool);
        G3 = a("qq3", bool2);
        H3 = a("qq4", bool2);
        I3 = a("qq5", bool2);
        J3 = a("qq6", bool2);
        K3 = a("qq7", bool2);
        L3 = a("qq8", bool2);
        M3 = a("qq9", bool);
        N3 = a("qq10", bool2);
        O3 = a("qq11", bool2);
        P3 = a("qq12", bool2);
        Q3 = a("pui", bool2);
        R3 = a("plugin_version", "");
        S3 = a("validate_admob_adapter_sdk_version", bool2);
        T3 = a("ccbtbsic", bool);
        U3 = a("hgn", bool2);
        V3 = a("cso", bool2);
        W3 = a("cfs", bool2);
        X3 = a("cmi", bool2);
        Y3 = a("crat", bool2);
        Z3 = a("cvs", bool2);
        f8990a4 = a("caf", bool2);
        f8998b4 = a("cf", bool2);
        f9007c4 = a("cmtl", bool2);
        f9016d4 = a("cnr", bool2);
        f9025e4 = a("ccr", bool);
        f9034f4 = a("adr", bool2);
        f9043g4 = a("volume_normalization_factor", Float.valueOf(100.0f));
        f9052h4 = a("system_user_agent_collection_enabled", bool);
        f9061i4 = a("user_agent_collection_enabled", bool);
        f9069j4 = a("use_cached_user_agent_as_default", bool2);
        f9078k4 = a("collect_device_angle", bool2);
        f9087l4 = a("collect_device_movement", bool2);
        f9096m4 = a("movement_degradation", Float.valueOf(0.75f));
        f9105n4 = a("device_sensor_period_ms", 250);
        f9113o4 = a("mps", "");
        f9122p4 = a("mpsl", 3);
        f9130q4 = a("mpis", "com.applovin,dalvik,java,android,com.android");
        f9139r4 = a("cmps", bool);
        f9148s4 = a("rmps", bool);
        f9157t4 = a("collect_webview_package_info", bool);
        f9165u4 = a("webview_package_names", "com.google.android.webview,com.android.webview");
        f9173v4 = a("collect_opengl_version", bool);
        f9182w4 = a("ncre", bool);
        f9190x4 = a("ncrs", "4,5,6,7,8,11,16");
        f9198y4 = a("ncrcs", bool);
        f9206z4 = a("ncrcai", bool2);
        A4 = a("tmas", "");
        B4 = a("tmasl", "");
        C4 = a("tmahl", 1);
        D4 = a("suia", bool2);
        E4 = a("asicl", 1);
        F4 = a("aeicl", 1);
        G4 = a("aeisupf", bool);
        H4 = a("aeistl", -1);
        I4 = a("aeistsr", "5");
        J4 = a("csbi", bool);
        K4 = a3.c.b("btt_ms", 20L, timeUnit);
        L4 = a("chs", bool);
        M4 = a("dltc", "");
        N4 = a("sy_stc", JsonUtils.EMPTY_JSON);
        O4 = a("se_stc", JsonUtils.EMPTY_JSON);
        P4 = a("gl_stc", JsonUtils.EMPTY_JSON);
        Q4 = a("crpaf", bool);
        R4 = a("umsm", bool);
        S4 = a("vast_image_html", "<html><head><style>html,body{height:100%;width:100%}body{background-image:url({SOURCE});background-repeat:no-repeat;background-size:contain;background-position:center;}a{position:absolute;top:0;bottom:0;left:0;right:0}</style></head><body><a href=\"applovin://com.applovin.sdk/adservice/track_click_now\"></a></body></html>");
        T4 = a("vast_link_html", "<html><head><style>html,body,iframe{height:100%;width:100%;}body{margin:0}iframe{border:0;overflow:hidden;position:absolute}</style></head><body><iframe src={SOURCE} frameborder=0></iframe></body></html>");
        U4 = a("vast_max_response_length", 640000);
        V4 = a("vast_max_wrapper_depth", 5);
        W4 = a("vast_unsupported_video_extensions", "ogv,flv");
        X4 = a("vast_unsupported_video_types", "video/ogg,video/x-flv");
        Y4 = a("vast_validate_with_extension_if_no_video_type", bool2);
        Z4 = a("vast_wrapper_resolution_retry_count_v1", 1);
        f8991a5 = a("vast_wrapper_resolution_connection_timeout", Integer.valueOf((int) timeUnit.toMillis(30L)));
        f8999b5 = a("vast_industry_icon_max_size", 20);
        f9008c5 = a("vast_industry_icon_margin", 12);
        f9017d5 = a("vast_industry_icon_gravity", 85);
        f9026e5 = a("vast_native_mute_button_size", 24);
        f9035f5 = a("vast_native_play_pause_button_size", 24);
        f9044g5 = a("vast_native_video_widget_padding", 6);
        f9053h5 = a("vast_native_video_widget_alpha", Float.valueOf(0.5f));
        f9062i5 = a("vast_native_video_widgets_enabled", bool2);
        f9070j5 = a("vast_replay_video_upon_completion", bool2);
        f9079k5 = a("vast_replay_icon_size", 64);
        f9088l5 = a("vcjfhr", bool);
        f9097m5 = a("vcjfhrr", "(?:<|%3C)script[^>]*src=\"(https[^\"]*\\.js[^\"]*)\".*?(?:>|%3E)");
        f9106n5 = a("vpenfxr", "(<Error><!\\[CDATA\\[[^>]*><\\/Error>)");
        f9114o5 = a("vast_fire_trackers_from_webview", bool);
        f9123p5 = a("ree", bool2);
        w4.a aVar = w4.a.DEFAULT;
        f9131q5 = a("ree_t", Integer.valueOf(aVar.b()));
        f9140r5 = a("btee", bool2);
        f9149s5 = a("btet", Integer.valueOf(aVar.b()));
        f9158t5 = a("reetoa", bool);
        f9166u5 = a("reet_msfs", Integer.valueOf(aVar.b()));
        w4.a aVar2 = w4.a.V2;
        f9174v5 = a("reet_msma", Integer.valueOf(aVar2.b()));
        f9183w5 = a("reet_msmd", Integer.valueOf(aVar.b()));
        f9191x5 = a("reet_asfp", Integer.valueOf(aVar.b()));
        f9199y5 = a("reet_asfg", Integer.valueOf(aVar.b()));
        f9207z5 = a("reet_aset", Integer.valueOf(aVar.b()));
        A5 = a("reet_asaet", Integer.valueOf(aVar2.b()));
        B5 = a("reet_esdi", Integer.valueOf(aVar.b()));
        C5 = a("reet_esrp", Integer.valueOf(aVar.b()));
        D5 = a("reet_lv", Integer.valueOf(aVar2.b()));
        E5 = a("apdra", bool);
        F5 = a("apdrfs", bool);
        G5 = a("apdrma", bool);
        H5 = a("apdrmd", bool);
        I5 = a("apdrfa", bool);
        J5 = a("apdrev", bool);
        K5 = a("apdrdi", bool);
        L5 = a("apdrrp", bool);
        M5 = a("server_timestamp_ms", 0L);
        N5 = a("device_timestamp_ms", 0L);
        O5 = a("stpfef", bool);
        P5 = a("gzip_min_length", 0);
        Q5 = a("gzip_encoding_default", bool);
        R5 = a("fetch_settings_gzip", bool);
        S5 = a("device_init_gzip", bool);
        T5 = a("fetch_ad_gzip", bool);
        U5 = a("event_tracking_gzip", bool);
        V5 = a("reward_postback_gzip", bool);
        W5 = a("avg", bool);
        X5 = a("handle_render_process_gone", bool2);
        Y5 = a("rworpg", bool2);
        Z5 = a("fdadaomr", bool2);
        f8992a6 = a("vfswccar", bool);
        f9000b6 = a("sparafad", bool);
        f9009c6 = a("fahctdmr", bool);
        f9018d6 = a("mmcarc", bool);
        f9027e6 = a("teorpc", bool);
        f9036f6 = a("set_webview_render_process_client", bool);
        f9045g6 = a("disable_webview_hardware_acceleration", bool);
        f9054h6 = a("anr_detection_enabled", bool);
        f9063i6 = a("anr_trigger_millis", 4000L);
        f9071j6 = a("anr_touch_millis", 3000L);
        f9080k6 = a("anr_check_millis", 3000L);
        f9089l6 = a("spadib", bool);
        f9098m6 = a("uobid", bool2);
        f9107n6 = a("bvde", bool);
        f9115o6 = a("bvdidm", 1000L);
        p6 = a("bvdim", 4000L);
        f9132q6 = a("bvdrs", 10);
        f9141r6 = a("bvdct", 230);
        f9150s6 = a("bvdict", 3);
        f9159t6 = a("bvad", bool);
        f9167u6 = a("bvebb", bool2);
        f9175v6 = a("bvscb", bool2);
        f9184w6 = a("bvlmtb", -1L);
        f9192x6 = a("bvsafw", bool2);
        f9200y6 = a("bvdtr", 2);
        f9208z6 = a("bvdtc", 2);
        A6 = a("stcpc", bool);
        B6 = a("stcic", bool2);
        C6 = a("qjscwwvl", bool);
        D6 = a("web_contents_debugging_enabled", bool);
        E6 = a("fcioiauiidb", bool2);
        F6 = a("teouauiidb", bool2);
        G6 = a("usc", bool);
        H6 = a("should_apply_web_view_settings_to_web_view_button", bool);
        I6 = a("should_use_cached_screen_size_for_foldable_devices", bool2);
        J6 = a("should_persist_shared_prefs_with_background_commit", bool);
        K6 = a("wvmldt", -1);
        L6 = a("fmldt", -1);
        M6 = a("csl", -1);
        N6 = a("should_use_applovin_adaptive_sizing_formula", bool);
        O6 = a("cdbpn", bool);
        P6 = a("cavdi", bool);
        Q6 = a("pvdiaqp", bool);
        R6 = a("sudbia", bool);
        S6 = a("pbpn", "");
        T6 = a("nvelifapd", bool);
        U6 = a("ssarwusa", bool);
        V6 = a("ignored_auto_redirect_schemes", a9.b.d(new CharSequence[]{"about", "data", "file"}));
        W6 = a("esowod", bool);
        X6 = a("sswskan", bool);
        Y6 = a("rfipt", bool);
        Z6 = a("fraseon", bool);
        f8993a7 = a("mraorpg", -1);
        f9001b7 = a("ardorpgm", 50L);
        f9010c7 = a("rafafe", bool);
        f9019d7 = a("pafafoefc", bool);
        f9028e7 = a("stiofc", 2);
        f9037f7 = a("swvlbparpg", bool2);
        f9046g7 = a("config_consent_dialog_state", "unknown");
        f9055h7 = a("country_code", "");
        f9064i7 = a("approved_installers_for_package_name_override", aw.cI);
        f9072j7 = a("consent_flow_doc_url", "https://support.axon.ai/en/max/android/overview/terms-and-privacy-policy-flow");
        f9081k7 = a("consent_flow_unity_doc_url", "https://support.axon.ai/en/max/unity/overview/terms-and-privacy-policy-flow");
        f9090l7 = a("cfadtml", 20);
        f9099m7 = a("cfgcsmrc", -1);
        f9108n7 = a("cfgcsrec", String.valueOf(3));
        f9116o7 = a("enable_custom_tabs_service", bool2);
        f9124p7 = a("custom_tabs_chrome_package_names", "com.android.chrome");
        f9133q7 = a("custom_tabs_prefer_default_browser", bool2);
        f9142r7 = a("custom_tabs_animation_enabled", bool2);
        f9151s7 = a("custom_tabs_open_external_browser_on_failure", bool2);
        f9160t7 = a("gawvbu", "http://=");
        f9168u7 = a("c_sticky_topics", "safedk_init,user_info");
        f9176v7 = a("communicator_enabled", bool2);
        f9185w7 = a("adse", bool2);
    }

    public z4(String str, Object obj) {
        if (str == null) {
            throw new IllegalArgumentException("No name specified");
        }
        if (obj == null) {
            throw new IllegalArgumentException("No default value specified");
        }
        this.f9209a = str;
        this.f9210b = obj;
    }

    public static z4 a(String str) {
        return (z4) f9011d.get(str);
    }

    public static z4 a(String str, Object obj) {
        if (obj == null) {
            throw new IllegalArgumentException("No default value specified");
        }
        if (!f9002c.contains(obj.getClass())) {
            throw new IllegalArgumentException("Unsupported value type: " + obj.getClass());
        }
        z4 z4Var = new z4(str, obj);
        Map map = f9011d;
        if (map.containsKey(str)) {
            throw new IllegalArgumentException(androidx.appcompat.widget.y.e("Setting has already been used: ", str));
        }
        map.put(str, z4Var);
        return z4Var;
    }

    public static Collection c() {
        return DesugarCollections.synchronizedCollection(f9011d.values());
    }

    public Object a() {
        return this.f9210b;
    }

    public Object a(Object obj) {
        return this.f9210b.getClass().cast(obj);
    }

    public String b() {
        return this.f9209a;
    }

    @Override // java.lang.Comparable
    public int compareTo(Object obj) {
        if (!(obj instanceof z4)) {
            return 0;
        }
        return this.f9209a.compareTo(((z4) obj).b());
    }
}
