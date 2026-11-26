package studio.scillarium.ottnavigator;

import ag.g0;
import android.annotation.SuppressLint;
import android.app.PictureInPictureParams;
import android.os.Build;
import android.os.Bundle;
import android.util.Rational;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.WindowManager;
import android.widget.FrameLayout;
import c5.n1;
import java.lang.ref.WeakReference;
import jg.y0;
import kg.e3;
import kg.g3;
import lh.q;
import og.j;
import sh.x;
import studio.scillarium.ottnavigator.f.c;
import studio.scillarium.ottnavigator.f.d;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import vh.f1;
import vh.h0;
import vh.k0;

/* JADX INFO: loaded from: classes4.dex */
public final class VodPlayActivity extends BaseTopLevelActivity {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public f f33447m;

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final String k() {
        return (String) f1.f35866w.getValue();
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final boolean l() {
        return true;
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    @SuppressLint({"MissingSuperCall"})
    public final void onBackPressed() {
        f fVar = this.f33447m;
        if (fVar != null) {
            f.d dVar = fVar.f33539b;
            if (dVar == null) {
                dVar = null;
            }
            if (dVar.f33578g.getVisibility() == 0) {
                f.d dVar2 = fVar.f33539b;
                (dVar2 != null ? dVar2 : null).f33578g.setVisibility(8);
                return;
            }
            f.d dVar3 = fVar.f33539b;
            if (dVar3 == null) {
                dVar3 = null;
            }
            if (dVar3.f33575d.getVisibility() == 0) {
                f.d dVar4 = fVar.f33539b;
                (dVar4 != null ? dVar4 : null).f33575d.setVisibility(8);
                return;
            }
        }
        getOnBackPressedDispatcher().c();
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.vod_play_screen);
        f fVar = new f(this);
        LayoutInflater.from(this);
        fVar.f33541d = new lh.e(this);
        fVar.f33540c = new f.a(fVar);
        fVar.f33539b = fVar.new d();
        f.a aVar = fVar.f33540c;
        if (aVar == null) {
            aVar = null;
        }
        j.f30035d = new WeakReference<>(aVar);
        lh.e eVar = fVar.f33541d;
        (eVar != null ? eVar : null).postDelayed(fVar.new c(), 1000L);
        this.f33447m = fVar;
    }

    @Override // android.app.Activity
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        boolean zA;
        f fVar = this.f33447m;
        boolean z10 = false;
        if (fVar != null) {
            if ((motionEvent.getSource() & 8194) == 0 || motionEvent.getAction() != 9) {
                zA = false;
            } else {
                float axisValue = motionEvent.getAxisValue(9);
                if (axisValue < 0.0f) {
                    zA = fVar.a(-1);
                } else {
                    zA = axisValue > 0.0f ? fVar.a(1) : true;
                }
            }
            if (zA) {
                z10 = true;
            }
        }
        if (z10) {
            return true;
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x004d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:33:0x004f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0051  */
    /* JADX WARN: Code duplicated, block: B:35:0x0056  */
    /* JADX WARN: Code duplicated, block: B:36:0x005d  */
    /* JADX WARN: Code duplicated, block: B:39:0x0067  */
    /* JADX WARN: Code duplicated, block: B:47:0x007e  */
    /* JADX WARN: Code duplicated, block: B:54:0x008a  */
    /* JADX WARN: Code duplicated, block: B:55:0x008c  */
    /* JADX WARN: Code duplicated, block: B:57:0x0090  */
    /* JADX WARN: Code duplicated, block: B:59:0x0094  */
    /* JADX WARN: Code duplicated, block: B:61:0x0098  */
    /* JADX WARN: Code duplicated, block: B:63:0x009c  */
    /* JADX WARN: Code duplicated, block: B:65:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:67:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:74:0x00be  */
    /* JADX WARN: Code duplicated, block: B:75:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:77:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:78:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:83:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:84:0x00f0  */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x00aa, code lost:
    
        if (r9 != 275) goto L87;
     */
    @Override // android.app.Activity, android.view.KeyEvent.Callback
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final boolean onKeyDown(int r9, android.view.KeyEvent r10) {
        /*
            Method dump skipped, instruction units count: 265
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: studio.scillarium.ottnavigator.VodPlayActivity.onKeyDown(int, android.view.KeyEvent):boolean");
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0015  */
    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyLongPress(int i10, KeyEvent keyEvent) {
        boolean zD;
        f fVar = this.f33447m;
        boolean z10 = false;
        if (fVar != null) {
            f.d dVar = fVar.f33539b;
            e3 e3VarU = null;
            if (dVar == null) {
                dVar = null;
            }
            if (dVar.f33578g.getVisibility() != 0) {
                if (k0.f35915a.contains(Integer.valueOf(i10))) {
                    e3VarU = g3.f26706l2.u();
                } else if (i10 == 21) {
                    e3VarU = g3.f26678g2.u();
                } else if (i10 == 22) {
                    e3VarU = g3.f26764v2.u();
                } else if (i10 == 19) {
                    e3VarU = g3.C2.u();
                } else if (i10 == 20) {
                    e3VarU = g3.f26663d2.u();
                } else if (i10 == 82) {
                    e3VarU = g3.f26689i2.u();
                }
                if (e3VarU == null) {
                    zD = false;
                } else {
                    zD = fVar.d(e3VarU);
                }
            } else {
                zD = false;
            }
            if (zD) {
                z10 = true;
            }
        }
        if (z10) {
            return true;
        }
        return super.onKeyLongPress(i10, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyUp(int i10, KeyEvent keyEvent) {
        e3 e3VarU;
        fg.c cVar;
        pc.a<Boolean> aVar;
        f fVar = this.f33447m;
        if (fVar != null) {
            if (!fVar.f33557v) {
                f.d dVar = fVar.f33539b;
                if (dVar == null) {
                    dVar = null;
                }
                if (dVar.f33578g.getVisibility() != 0) {
                    if (i10 != 21) {
                        e3VarU = i10 != 22 ? h0.d(i10, null) : g3.f26758u2.u();
                    } else {
                        e3VarU = g3.f26673f2.u();
                    }
                    if (e3VarU == e3.f26561h || (((aVar = e3VarU.f26594d) == null || !((Boolean) aVar.invoke()).booleanValue()) && !fVar.d(e3VarU))) {
                        if (i10 == 19) {
                            fVar.g(false);
                            return true;
                        }
                        if (i10 == 20) {
                            f.a aVar2 = fVar.f33540c;
                            jh.j jVar = (aVar2 != null ? aVar2 : null).f33567f;
                            if (jVar != null && (cVar = jVar.f25967c) != null && !cVar.n()) {
                                i iVar = fVar.f33559x;
                                g0.d(new y0(1, iVar, new x(iVar.f33615a)));
                                return true;
                            }
                        }
                    }
                }
            }
            return true;
        }
        return super.onKeyUp(i10, keyEvent);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onPause() {
        super.onPause();
        f fVar = this.f33447m;
        if (fVar != null) {
            lh.e eVar = fVar.f33541d;
            if (eVar == null) {
                eVar = null;
            }
            eVar.b(true);
            n1 n1Var = fVar.f33542e;
            if (n1Var != null) {
                n1Var.m(false);
            }
            f.e(fVar);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        super.onResume();
        f fVar = this.f33447m;
        if (fVar != null) {
            VodPlayActivity vodPlayActivity = fVar.f33538a;
            lh.e eVar = fVar.f33541d;
            if (eVar == null) {
                eVar = null;
            }
            eVar.b(false);
            n1 n1Var = fVar.f33542e;
            if (n1Var == null) {
                f.d dVar = fVar.f33539b;
                if (dVar == null) {
                    dVar = null;
                }
                FrameLayout frameLayout = dVar.f33580i;
                Float f10 = q.f27956c;
                if (f10 != null) {
                    float fFloatValue = f10.floatValue();
                    WindowManager.LayoutParams attributes = vodPlayActivity.getWindow().getAttributes();
                    attributes.screenBrightness = fFloatValue;
                    vodPlayActivity.getWindow().setAttributes(attributes);
                }
                Float f11 = q.f27955b;
                if (f11 != null) {
                    float fFloatValue2 = f11.floatValue();
                    if (fFloatValue2 < 1.0f) {
                        q.b(vodPlayActivity, frameLayout, fFloatValue2);
                    }
                }
                f.a aVar = fVar.f33540c;
                if (aVar == null) {
                    aVar = null;
                }
                pg.e.a aVarA = pg.e.a(vodPlayActivity, null, false, aVar.f33562a, false, 44);
                n1 n1Var2 = aVarA.f31012a;
                fVar.f33542e = n1Var2;
                fVar.f33543f = aVarA.f31013b;
                n1Var2.f5150d.T(new g(fVar));
                n1 n1Var3 = fVar.f33542e;
                if (n1Var3 != null) {
                    n1Var3.d(new h(fVar));
                }
                n1 n1Var4 = fVar.f33542e;
                if (n1Var4 != null) {
                    f.d dVar2 = fVar.f33539b;
                    n1Var4.f0((dVar2 != null ? dVar2 : null).f33573b);
                }
                fVar.j(true);
            } else {
                n1Var.m(true);
            }
            fVar.g(false);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onStop() {
        f fVar = this.f33447m;
        if (fVar != null) {
            n1 n1Var = fVar.f33542e;
            if (n1Var != null) {
                n1Var.D(false);
            }
            n1 n1Var2 = fVar.f33542e;
            if (n1Var2 != null) {
                n1Var2.X();
            }
            fVar.f33542e = null;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            nh.e.d(this);
        }
        super.onStop();
    }

    public final void p() {
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 26 || isInPictureInPictureMode() || !getPackageManager().hasSystemFeature("android.software.picture_in_picture")) {
            return;
        }
        try {
            f fVar = this.f33447m;
            int i11 = fVar != null ? fVar.f33547k : 0;
            int i12 = fVar != null ? fVar.f33548l : 0;
            PictureInPictureParams pictureInPictureParamsBuild = new PictureInPictureParams.Builder().setAspectRatio((i11 <= 0 || i12 <= 0) ? new Rational(16, 9) : new Rational(i11, i12)).build();
            if (i10 >= 31) {
                setPictureInPictureParams(pictureInPictureParamsBuild);
            }
            enterPictureInPictureMode(pictureInPictureParamsBuild);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
