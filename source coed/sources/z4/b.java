package z4;

import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class b extends u4.b {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f37347i;
    public final long j;

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f37348a;

        static {
            int[] iArr = new int[Layout.Alignment.values().length];
            f37348a = iArr;
            try {
                iArr[Layout.Alignment.ALIGN_NORMAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f37348a[Layout.Alignment.ALIGN_CENTER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f37348a[Layout.Alignment.ALIGN_OPPOSITE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: renamed from: z4.b$b, reason: collision with other inner class name */
    public static final class C0404b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f37349a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f37350b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public SpannableStringBuilder f37351c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Layout.Alignment f37352d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f37353e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f37354f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f37355g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f37356h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f37357i;
        public float j;

        public C0404b() {
            b();
        }

        public final b a() {
            if (this.f37356h != Float.MIN_VALUE && this.f37357i == Integer.MIN_VALUE) {
                Layout.Alignment alignment = this.f37352d;
                if (alignment == null) {
                    this.f37357i = Integer.MIN_VALUE;
                } else {
                    int i10 = a.f37348a[alignment.ordinal()];
                    if (i10 == 1) {
                        this.f37357i = 0;
                    } else if (i10 == 2) {
                        this.f37357i = 1;
                    } else if (i10 != 3) {
                        Log.w("WebvttCueBuilder", "Unrecognized alignment: " + this.f37352d);
                        this.f37357i = 0;
                    } else {
                        this.f37357i = 2;
                    }
                }
            }
            return new b(this.f37349a, this.f37350b, this.f37351c, this.f37352d, this.f37353e, this.f37354f, this.f37355g, this.f37356h, this.f37357i, this.j);
        }

        public final void b() {
            this.f37349a = 0L;
            this.f37350b = 0L;
            this.f37351c = null;
            this.f37352d = null;
            this.f37353e = Float.MIN_VALUE;
            this.f37354f = Integer.MIN_VALUE;
            this.f37355g = Integer.MIN_VALUE;
            this.f37356h = Float.MIN_VALUE;
            this.f37357i = Integer.MIN_VALUE;
            this.j = Float.MIN_VALUE;
        }
    }

    public b(long j, long j10, SpannableStringBuilder spannableStringBuilder, Layout.Alignment alignment, float f10, int i10, int i11, float f11, int i12, float f12) {
        super(spannableStringBuilder, alignment, f10, i10, i11, f11, i12, f12);
        this.f37347i = j;
        this.j = j10;
    }
}
