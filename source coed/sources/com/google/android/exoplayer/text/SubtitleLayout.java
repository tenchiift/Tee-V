package com.google.android.exoplayer.text;

import android.content.Context;
import android.graphics.Canvas;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import b5.r;
import java.util.ArrayList;
import java.util.List;
import u4.a;
import u4.b;
import u4.c;

/* JADX INFO: loaded from: classes.dex */
public final class SubtitleLayout extends View {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f9408a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<b> f9409b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f9410c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f9411d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f9412e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f9413f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f9414g;

    public SubtitleLayout(Context context) {
        super(context, null);
        this.f9408a = new ArrayList();
        this.f9410c = 0;
        this.f9411d = 0.0533f;
        this.f9412e = true;
        this.f9413f = a.f34621f;
        this.f9414g = 0.08f;
    }

    @Override // android.view.View
    public final void dispatchDraw(Canvas canvas) {
        int i10;
        int iMax;
        int iMin;
        int iRound;
        int iRound2;
        int i11;
        SubtitleLayout subtitleLayout = this;
        List<b> list = subtitleLayout.f9409b;
        int size = list == null ? 0 : list.size();
        int top = subtitleLayout.getTop();
        int bottom = subtitleLayout.getBottom();
        int paddingLeft = subtitleLayout.getPaddingLeft() + subtitleLayout.getLeft();
        int paddingTop = subtitleLayout.getPaddingTop() + top;
        int paddingRight = subtitleLayout.getPaddingRight() + subtitleLayout.getRight();
        int paddingBottom = bottom - subtitleLayout.getPaddingBottom();
        if (paddingBottom <= paddingTop || paddingRight <= paddingLeft) {
            return;
        }
        int i12 = subtitleLayout.f9410c;
        float f10 = i12 == 2 ? subtitleLayout.f9411d : (i12 == 0 ? paddingBottom - paddingTop : bottom - top) * subtitleLayout.f9411d;
        if (f10 <= 0.0f) {
            return;
        }
        int i13 = 0;
        while (i13 < size) {
            c cVar = (c) subtitleLayout.f9408a.get(i13);
            b bVar = subtitleLayout.f9409b.get(i13);
            boolean z10 = subtitleLayout.f9412e;
            a aVar = subtitleLayout.f9413f;
            float f11 = subtitleLayout.f9414g;
            TextPaint textPaint = cVar.f34642h;
            CharSequence charSequence = bVar.f34627a;
            float f12 = bVar.f34634h;
            int i14 = size;
            int i15 = bVar.f34633g;
            int i16 = i13;
            float f13 = bVar.f34632f;
            CharSequence string = charSequence;
            int i17 = bVar.f34631e;
            int i18 = bVar.f34630d;
            float f14 = f10;
            float f15 = bVar.f34629c;
            Layout.Alignment alignment = bVar.f34628b;
            if (TextUtils.isEmpty(string)) {
                f10 = f14;
            } else {
                if (!z10) {
                    string = string.toString();
                }
                CharSequence charSequence2 = string;
                CharSequence charSequence3 = cVar.j;
                if ((charSequence3 == charSequence2 || (charSequence3 != null && charSequence3.equals(charSequence2))) && r.a(cVar.f34644k, alignment) && cVar.f34645l == f15 && cVar.f34646m == i18) {
                    i10 = i15;
                    if (Integer.valueOf(cVar.f34647n).equals(Integer.valueOf(i17)) && cVar.f34648o == f13 && Integer.valueOf(cVar.f34649p).equals(Integer.valueOf(i10)) && cVar.f34650q == f12 && cVar.f34651r == z10 && cVar.f34652s == aVar.f34622a && cVar.f34653t == aVar.f34623b && cVar.f34654v == aVar.f34624c && cVar.u == aVar.f34625d && r.a(textPaint.getTypeface(), aVar.f34626e) && cVar.f34655w == f14 && cVar.f34656x == f11 && cVar.f34657y == paddingLeft && cVar.f34658z == paddingTop && cVar.A == paddingRight && cVar.B == paddingBottom) {
                        cVar.a(canvas);
                        f10 = f14;
                    }
                } else {
                    i10 = i15;
                }
                cVar.j = charSequence2;
                cVar.f34644k = alignment;
                cVar.f34645l = f15;
                cVar.f34646m = i18;
                cVar.f34647n = i17;
                cVar.f34648o = f13;
                cVar.f34649p = i10;
                cVar.f34650q = f12;
                cVar.f34651r = z10;
                cVar.f34652s = aVar.f34622a;
                cVar.f34653t = aVar.f34623b;
                cVar.f34654v = aVar.f34624c;
                cVar.u = aVar.f34625d;
                textPaint.setTypeface(aVar.f34626e);
                f10 = f14;
                cVar.f34655w = f10;
                cVar.f34656x = f11;
                cVar.f34657y = paddingLeft;
                cVar.f34658z = paddingTop;
                cVar.A = paddingRight;
                cVar.B = paddingBottom;
                int i19 = paddingRight - paddingLeft;
                int i20 = paddingBottom - paddingTop;
                textPaint.setTextSize(f10);
                int i21 = (int) ((0.125f * f10) + 0.5f);
                int i22 = i21 * 2;
                int i23 = i19 - i22;
                float f16 = cVar.f34650q;
                if (f16 != Float.MIN_VALUE) {
                    i23 = (int) (i23 * f16);
                }
                int i24 = i23;
                if (i24 <= 0) {
                    Log.w("CuePainter", "Skipped drawing subtitle cue (insufficient space)");
                } else {
                    Layout.Alignment alignment2 = cVar.f34644k;
                    if (alignment2 == null) {
                        alignment2 = Layout.Alignment.ALIGN_CENTER;
                    }
                    Layout.Alignment alignment3 = alignment2;
                    StaticLayout staticLayout = new StaticLayout(charSequence2, textPaint, i24, alignment3, cVar.f34640f, cVar.f34641g, true);
                    int i25 = i24;
                    cVar.C = staticLayout;
                    int height = staticLayout.getHeight();
                    int i26 = 0;
                    int iMax2 = 0;
                    for (int lineCount = cVar.C.getLineCount(); i26 < lineCount; lineCount = lineCount) {
                        iMax2 = Math.max((int) Math.ceil(cVar.C.getLineWidth(i26)), iMax2);
                        i26++;
                        height = height;
                    }
                    int i27 = height;
                    if (cVar.f34650q == Float.MIN_VALUE || iMax2 >= i25) {
                        i25 = iMax2;
                    }
                    int i28 = i25 + i22;
                    float f17 = cVar.f34648o;
                    if (f17 != Float.MIN_VALUE) {
                        int iRound3 = Math.round(i19 * f17);
                        int i29 = cVar.f34657y;
                        int i30 = iRound3 + i29;
                        int i31 = cVar.f34649p;
                        if (i31 == 2) {
                            i30 -= i28;
                        } else if (i31 == 1) {
                            i30 = ((i30 * 2) - i28) / 2;
                        }
                        iMax = Math.max(i30, i29);
                        iMin = Math.min(i28 + iMax, cVar.A);
                    } else {
                        iMax = (i19 - i28) / 2;
                        iMin = iMax + i28;
                    }
                    float f18 = cVar.f34645l;
                    if (f18 != Float.MIN_VALUE) {
                        if (cVar.f34646m == 0) {
                            iRound = Math.round(i20 * f18) + cVar.f34658z;
                        } else {
                            int lineBottom = cVar.C.getLineBottom(0) - cVar.C.getLineTop(0);
                            float f19 = cVar.f34645l;
                            if (f19 >= 0.0f) {
                                iRound2 = Math.round(f19 * lineBottom);
                                i11 = cVar.f34658z;
                            } else {
                                iRound2 = Math.round(f19 * lineBottom);
                                i11 = cVar.B;
                            }
                            iRound = iRound2 + i11;
                        }
                        int i32 = cVar.f34647n;
                        if (i32 == 2) {
                            iRound -= i27;
                        } else if (i32 == 1) {
                            iRound = ((iRound * 2) - i27) / 2;
                        }
                        int i33 = iRound + i27;
                        int i34 = cVar.B;
                        if (i33 > i34) {
                            iRound = i34 - i27;
                        } else {
                            int i35 = cVar.f34658z;
                            if (iRound < i35) {
                                iRound = i35;
                            }
                        }
                    } else {
                        iRound = (cVar.B - i27) - ((int) (i20 * f11));
                    }
                    cVar.C = new StaticLayout(charSequence2, textPaint, iMin - iMax, alignment3, cVar.f34640f, cVar.f34641g, true);
                    cVar.D = iMax;
                    cVar.E = iRound;
                    cVar.F = i21;
                    cVar.a(canvas);
                }
            }
            i13 = i16 + 1;
            subtitleLayout = this;
            size = i14;
        }
    }

    public void setApplyEmbeddedStyles(boolean z10) {
        if (this.f9412e == z10) {
            return;
        }
        this.f9412e = z10;
        invalidate();
    }

    public void setBottomPaddingFraction(float f10) {
        if (this.f9414g == f10) {
            return;
        }
        this.f9414g = f10;
        invalidate();
    }

    public void setCues(List<b> list) {
        if (this.f9409b == list) {
            return;
        }
        this.f9409b = list;
        int size = list == null ? 0 : list.size();
        while (true) {
            ArrayList arrayList = this.f9408a;
            if (arrayList.size() >= size) {
                invalidate();
                return;
            }
            arrayList.add(new c(getContext()));
        }
    }

    public void setFractionalTextSize(float f10) {
        if (this.f9410c == 0 && this.f9411d == f10) {
            return;
        }
        this.f9410c = 0;
        this.f9411d = f10;
        invalidate();
    }

    public void setStyle(a aVar) {
        if (this.f9413f == aVar) {
            return;
        }
        this.f9413f = aVar;
        invalidate();
    }
}
