package l4;

import b5.m;
import b5.r;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.ArrayList;
import java.util.Arrays;
import org.codehaus.stax2.validation.XMLValidationSchemaFactory;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {
    public static final int A0;
    public static final int B0;
    public static final int C0;
    public static final int D0;
    public static final int E0;
    public static final int F0;
    public static final int G0;
    public static final int H0;
    public static final int I0;
    public static final int J0;
    public static final int K0;
    public static final int L0;
    public static final int M0;
    public static final int N0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public static final int f27158l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public static final int f27160m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public static final int f27162n0;
    public static final int o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public static final int f27165p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public static final int f27167q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public static final int f27169r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public static final int f27171s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public static final int f27173t0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public static final int f27174u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public static final int f27176v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public static final int f27178w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public static final int f27180x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public static final int f27182y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public static final int f27184z0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27185a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f27138b = r.g("ftyp");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f27140c = r.g("avc1");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f27142d = r.g("avc3");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f27144e = r.g("hvc1");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f27146f = r.g("hev1");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f27148g = r.g("s263");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f27150h = r.g("d263");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int f27152i = r.g("mdat");
    public static final int j = r.g("mp4a");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int f27155k = r.g(".mp3");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int f27157l = r.g("wave");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int f27159m = r.g("lpcm");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int f27161n = r.g("sowt");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int f27163o = r.g("ac-3");

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final int f27164p = r.g("dac3");

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int f27166q = r.g("ec-3");

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final int f27168r = r.g("dec3");

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final int f27170s = r.g("dtsc");

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final int f27172t = r.g("dtsh");
    public static final int u = r.g("dtsl");

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final int f27175v = r.g("dtse");

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final int f27177w = r.g("ddts");

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final int f27179x = r.g("tfdt");

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int f27181y = r.g("tfhd");

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final int f27183z = r.g(XMLValidationSchemaFactory.INTERNAL_ID_SCHEMA_TREX);
    public static final int A = r.g("trun");
    public static final int B = r.g("sidx");
    public static final int C = r.g("moov");
    public static final int D = r.g("mvhd");
    public static final int E = r.g("trak");
    public static final int F = r.g("mdia");
    public static final int G = r.g("minf");
    public static final int H = r.g("stbl");
    public static final int I = r.g("avcC");
    public static final int J = r.g("hvcC");
    public static final int K = r.g("esds");
    public static final int L = r.g("moof");
    public static final int M = r.g("traf");
    public static final int N = r.g("mvex");
    public static final int O = r.g("mehd");
    public static final int P = r.g("tkhd");
    public static final int Q = r.g("edts");
    public static final int R = r.g("elst");
    public static final int S = r.g("mdhd");
    public static final int T = r.g("hdlr");
    public static final int U = r.g("stsd");
    public static final int V = r.g("pssh");
    public static final int W = r.g("sinf");
    public static final int X = r.g("schm");
    public static final int Y = r.g("schi");
    public static final int Z = r.g("tenc");

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public static final int f27137a0 = r.g("encv");

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final int f27139b0 = r.g("enca");

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final int f27141c0 = r.g("frma");

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final int f27143d0 = r.g("saiz");

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final int f27145e0 = r.g("saio");

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public static final int f27147f0 = r.g("sbgp");

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public static final int f27149g0 = r.g("sgpd");

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public static final int f27151h0 = r.g(Constant.MAP_KEY_UUID);

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public static final int f27153i0 = r.g("senc");

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final int f27154j0 = r.g("pasp");

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final int f27156k0 = r.g("TTML");

    /* JADX INFO: renamed from: l4.a$a, reason: collision with other inner class name */
    public static final class C0268a extends a {
        public final long O0;
        public final ArrayList P0;
        public final ArrayList Q0;

        public C0268a(int i10, long j) {
            super(i10);
            this.O0 = j;
            this.P0 = new ArrayList();
            this.Q0 = new ArrayList();
        }

        public final C0268a c(int i10) {
            ArrayList arrayList = this.Q0;
            int size = arrayList.size();
            for (int i11 = 0; i11 < size; i11++) {
                C0268a c0268a = (C0268a) arrayList.get(i11);
                if (c0268a.f27185a == i10) {
                    return c0268a;
                }
            }
            return null;
        }

        public final b d(int i10) {
            ArrayList arrayList = this.P0;
            int size = arrayList.size();
            for (int i11 = 0; i11 < size; i11++) {
                b bVar = (b) arrayList.get(i11);
                if (bVar.f27185a == i10) {
                    return bVar;
                }
            }
            return null;
        }

        @Override // l4.a
        public final String toString() {
            return a.a(this.f27185a) + " leaves: " + Arrays.toString(this.P0.toArray(new b[0])) + " containers: " + Arrays.toString(this.Q0.toArray(new C0268a[0]));
        }
    }

    public static final class b extends a {
        public final m O0;

        public b(int i10, m mVar) {
            super(i10);
            this.O0 = mVar;
        }
    }

    static {
        r.g("vmhd");
        f27158l0 = r.g("mp4v");
        f27160m0 = r.g("stts");
        f27162n0 = r.g("stss");
        o0 = r.g("ctts");
        f27165p0 = r.g("stsc");
        f27167q0 = r.g("stsz");
        f27169r0 = r.g("stz2");
        f27171s0 = r.g("stco");
        f27173t0 = r.g("co64");
        f27174u0 = r.g("tx3g");
        f27176v0 = r.g("wvtt");
        f27178w0 = r.g("stpp");
        f27180x0 = r.g("samr");
        f27182y0 = r.g("sawb");
        f27184z0 = r.g("udta");
        A0 = r.g("meta");
        B0 = r.g("ilst");
        C0 = r.g("mean");
        D0 = r.g("name");
        E0 = r.g("data");
        F0 = r.g("emsg");
        G0 = r.g("st3d");
        H0 = r.g("sv3d");
        I0 = r.g("proj");
        J0 = r.g("vp08");
        K0 = r.g("vp09");
        L0 = r.g("vpcC");
        M0 = r.g("camm");
        N0 = r.g("----");
    }

    public a(int i10) {
        this.f27185a = i10;
    }

    public static String a(int i10) {
        return "" + ((char) (i10 >> 24)) + ((char) ((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) + ((char) ((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) + ((char) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG));
    }

    public static int b(int i10) {
        return (i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG;
    }

    public String toString() {
        return a(this.f27185a);
    }
}
