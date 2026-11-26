package t0;

import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import android.view.InputDevice;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.Objects;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f33891a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f f33892b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public VelocityTracker f33893c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f33894d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f33895e = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f33896f = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f33897g = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f33898h = {NetworkUtil.UNAVAILABLE, 0};

    public e(Context context, f fVar) {
        this.f33891a = context;
        this.f33892b = fVar;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x007d  */
    /* JADX WARN: Code duplicated, block: B:51:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:83:0x0169  */
    public final void a(MotionEvent motionEvent, int i10) {
        char c10;
        int scaledMinimumFlingVelocity;
        int scaledMaximumFlingVelocity;
        boolean z10;
        float f10;
        float yVelocity;
        long j;
        float f11;
        float fSqrt;
        int source = motionEvent.getSource();
        int deviceId = motionEvent.getDeviceId();
        int i11 = this.f33896f;
        int[] iArr = this.f33898h;
        if (i11 == source && this.f33897g == deviceId && this.f33895e == i10) {
            z10 = false;
            c10 = 0;
        } else {
            Context context = this.f33891a;
            ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
            int deviceId2 = motionEvent.getDeviceId();
            int source2 = motionEvent.getSource();
            int i12 = Build.VERSION.SDK_INT;
            c10 = 0;
            if (i12 >= 34) {
                Method method = j0.f33926a;
                scaledMinimumFlingVelocity = j0.c.b(viewConfiguration, deviceId2, i10, source2);
            } else {
                Method method2 = j0.f33926a;
                InputDevice device = InputDevice.getDevice(deviceId2);
                if (device == null || device.getMotionRange(i10, source2) == null) {
                    scaledMinimumFlingVelocity = NetworkUtil.UNAVAILABLE;
                } else {
                    Resources resources = context.getResources();
                    int identifier = (source2 == 4194304 && i10 == 26) ? resources.getIdentifier("config_viewMinRotaryEncoderFlingVelocity", "dimen", "android") : -1;
                    Objects.requireNonNull(viewConfiguration);
                    if (identifier == -1) {
                        scaledMinimumFlingVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
                    } else if (identifier == 0 || (scaledMinimumFlingVelocity = resources.getDimensionPixelSize(identifier)) < 0) {
                        scaledMinimumFlingVelocity = NetworkUtil.UNAVAILABLE;
                    }
                }
            }
            iArr[0] = scaledMinimumFlingVelocity;
            int deviceId3 = motionEvent.getDeviceId();
            int source3 = motionEvent.getSource();
            if (i12 >= 34) {
                scaledMaximumFlingVelocity = j0.c.a(viewConfiguration, deviceId3, i10, source3);
            } else {
                InputDevice device2 = InputDevice.getDevice(deviceId3);
                if (device2 == null || device2.getMotionRange(i10, source3) == null) {
                    scaledMaximumFlingVelocity = Integer.MIN_VALUE;
                } else {
                    Resources resources2 = context.getResources();
                    int identifier2 = (source3 == 4194304 && i10 == 26) ? resources2.getIdentifier("config_viewMaxRotaryEncoderFlingVelocity", "dimen", "android") : -1;
                    Objects.requireNonNull(viewConfiguration);
                    if (identifier2 == -1) {
                        scaledMaximumFlingVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
                    } else if (identifier2 == 0 || (scaledMaximumFlingVelocity = resources2.getDimensionPixelSize(identifier2)) < 0) {
                        scaledMaximumFlingVelocity = Integer.MIN_VALUE;
                    }
                }
            }
            iArr[1] = scaledMaximumFlingVelocity;
            this.f33896f = source;
            this.f33897g = deviceId;
            this.f33895e = i10;
            z10 = true;
        }
        if (iArr[c10] == Integer.MAX_VALUE) {
            VelocityTracker velocityTracker = this.f33893c;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f33893c = null;
                return;
            }
            return;
        }
        if (this.f33893c == null) {
            this.f33893c = VelocityTracker.obtain();
        }
        VelocityTracker velocityTracker2 = this.f33893c;
        Map<VelocityTracker, c0> map = b0.f33870a;
        velocityTracker2.addMovement(motionEvent);
        float f12 = 0.0f;
        int i13 = 20;
        if (Build.VERSION.SDK_INT < 34 && motionEvent.getSource() == 4194304) {
            Map<VelocityTracker, c0> map2 = b0.f33870a;
            if (!map2.containsKey(velocityTracker2)) {
                map2.put(velocityTracker2, new c0());
            }
            c0 c0Var = map2.get(velocityTracker2);
            long[] jArr = c0Var.f33872b;
            long eventTime = motionEvent.getEventTime();
            if (c0Var.f33874d != 0 && eventTime - jArr[c0Var.f33875e] > 40) {
                c0Var.f33874d = 0;
                c0Var.f33873c = 0.0f;
            }
            int i14 = (c0Var.f33875e + 1) % 20;
            c0Var.f33875e = i14;
            int i15 = c0Var.f33874d;
            if (i15 != 20) {
                c0Var.f33874d = i15 + 1;
            }
            c0Var.f33871a[i14] = motionEvent.getAxisValue(26);
            jArr[c0Var.f33875e] = eventTime;
        }
        velocityTracker2.computeCurrentVelocity(1000, Float.MAX_VALUE);
        c0 c0Var2 = b0.f33870a.get(velocityTracker2);
        if (c0Var2 != null) {
            float[] fArr = c0Var2.f33871a;
            long[] jArr2 = c0Var2.f33872b;
            int i16 = c0Var2.f33874d;
            if (i16 < 2) {
                f11 = Float.MAX_VALUE;
                fSqrt = 0.0f;
                f10 = 0.0f;
            } else {
                int i17 = c0Var2.f33875e;
                int i18 = ((i17 + 20) - (i16 - 1)) % 20;
                long j10 = jArr2[i17];
                while (true) {
                    j = jArr2[i18];
                    if (j10 - j <= 100) {
                        break;
                    }
                    c0Var2.f33874d--;
                    i18 = (i18 + 1) % 20;
                }
                int i19 = c0Var2.f33874d;
                if (i19 < 2) {
                    f11 = Float.MAX_VALUE;
                    fSqrt = 0.0f;
                    f10 = 0.0f;
                } else if (i19 == 2) {
                    int i20 = (i18 + 1) % 20;
                    long j11 = jArr2[i20];
                    if (j == j11) {
                        f11 = Float.MAX_VALUE;
                        fSqrt = 0.0f;
                    } else {
                        fSqrt = fArr[i20] / (j11 - j);
                        f11 = Float.MAX_VALUE;
                    }
                    f10 = 0.0f;
                } else {
                    f11 = Float.MAX_VALUE;
                    int i21 = 0;
                    int i22 = 0;
                    float fAbs = 0.0f;
                    while (true) {
                        if (i21 >= c0Var2.f33874d - 1) {
                            break;
                        }
                        int i23 = i21 + i18;
                        long j12 = jArr2[i23 % 20];
                        int i24 = (i23 + 1) % i13;
                        if (jArr2[i24] != j12) {
                            i22++;
                            float fSqrt2 = (fAbs < f12 ? -1.0f : 1.0f) * ((float) Math.sqrt(Math.abs(fAbs) * 2.0f));
                            float f13 = fArr[i24] / (jArr2[i24] - j12);
                            fAbs += Math.abs(f13) * (f13 - fSqrt2);
                            if (i22 == 1) {
                                fAbs *= 0.5f;
                            }
                        }
                        i21++;
                        f12 = 0.0f;
                        i13 = 20;
                    }
                    f10 = 0.0f;
                    fSqrt = (fAbs < 0.0f ? -1.0f : 1.0f) * ((float) Math.sqrt(Math.abs(fAbs) * 2.0f));
                }
            }
            float f14 = fSqrt * 1000;
            c0Var2.f33873c = f14;
            if (f14 < (-Math.abs(f11))) {
                c0Var2.f33873c = -Math.abs(f11);
            } else if (c0Var2.f33873c > Math.abs(f11)) {
                c0Var2.f33873c = Math.abs(f11);
            }
        } else {
            f10 = 0.0f;
        }
        if (Build.VERSION.SDK_INT >= 34) {
            yVelocity = b0.a.a(velocityTracker2, i10);
        } else if (i10 == 0) {
            yVelocity = velocityTracker2.getXVelocity();
        } else if (i10 == 1) {
            yVelocity = velocityTracker2.getYVelocity();
        } else {
            c0 c0Var3 = b0.f33870a.get(velocityTracker2);
            yVelocity = (c0Var3 == null || i10 != 26) ? 0.0f : c0Var3.f33873c;
        }
        f fVar = this.f33892b;
        float fB = fVar.b() * yVelocity;
        float fSignum = Math.signum(fB);
        if (z10 || (fSignum != Math.signum(this.f33894d) && fSignum != f10)) {
            fVar.c();
        }
        if (Math.abs(fB) < iArr[0]) {
            return;
        }
        int i25 = iArr[1];
        float fMax = Math.max(-i25, Math.min(fB, i25));
        this.f33894d = fVar.a(fMax) ? fMax : 0.0f;
    }
}
