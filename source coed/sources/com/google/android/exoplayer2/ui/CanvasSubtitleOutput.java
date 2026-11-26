package com.google.android.exoplayer2.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Rect;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.view.View;
import d7.j0;
import d7.p;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
final class CanvasSubtitleOutput extends View implements SubtitleView.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f10106a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<r6.a> f10107b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10108c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f10109d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f10110e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f10111f;

    public CanvasSubtitleOutput(Context context, int i10) {
        super(context, null);
        this.f10106a = new ArrayList();
        this.f10107b = Collections.EMPTY_LIST;
        this.f10108c = 0;
        this.f10109d = 0.0533f;
        this.f10110e = a.f10189g;
        this.f10111f = 0.08f;
    }

    @Override // com.google.android.exoplayer2.ui.SubtitleView.a
    public final void a(List<r6.a> list, a aVar, float f10, int i10, float f11) {
        this.f10107b = list;
        this.f10110e = aVar;
        this.f10109d = f10;
        this.f10108c = i10;
        this.f10111f = f11;
        while (true) {
            ArrayList arrayList = this.f10106a;
            if (arrayList.size() >= list.size()) {
                invalidate();
                return;
            }
            arrayList.add(new i(getContext()));
        }
    }

    /* JADX WARN: Code duplicated, block: B:187:0x0471  */
    /* JADX WARN: Code duplicated, block: B:189:0x0474  */
    /* JADX WARN: Code duplicated, block: B:191:0x0477  */
    @Override // android.view.View
    public final void dispatchDraw(Canvas canvas) {
        float f10;
        int i10;
        int i11;
        int iRound;
        float f11;
        int i12;
        float f12;
        int i13;
        int iMax;
        int iMin;
        int iRound2;
        int i14;
        CanvasSubtitleOutput canvasSubtitleOutput = this;
        List<r6.a> list = canvasSubtitleOutput.f10107b;
        if (list.isEmpty()) {
            return;
        }
        int height = canvasSubtitleOutput.getHeight();
        int paddingLeft = canvasSubtitleOutput.getPaddingLeft();
        int paddingTop = canvasSubtitleOutput.getPaddingTop();
        int width = canvasSubtitleOutput.getWidth() - canvasSubtitleOutput.getPaddingRight();
        int paddingBottom = height - canvasSubtitleOutput.getPaddingBottom();
        if (paddingBottom <= paddingTop || width <= paddingLeft) {
            return;
        }
        int i15 = paddingBottom - paddingTop;
        float fB = j.b(canvasSubtitleOutput.f10108c, canvasSubtitleOutput.f10109d, height, i15);
        if (fB <= 0.0f) {
            return;
        }
        int size = list.size();
        int i16 = 0;
        while (i16 < size) {
            r6.a aVarA = list.get(i16);
            if (aVarA.f32061p != Integer.MIN_VALUE) {
                r6.a.C0327a c0327aA = aVarA.a();
                float f13 = aVarA.f32051e;
                c0327aA.f32070h = -3.4028235E38f;
                c0327aA.f32071i = Integer.MIN_VALUE;
                c0327aA.f32065c = null;
                if (aVarA.f32052f == 0) {
                    c0327aA.f32067e = 1.0f - f13;
                    i14 = 0;
                    c0327aA.f32068f = 0;
                } else {
                    i14 = 0;
                    c0327aA.f32067e = (-f13) - 1.0f;
                    c0327aA.f32068f = 1;
                }
                int i17 = aVarA.f32053g;
                if (i17 == 0) {
                    c0327aA.f32069g = 2;
                } else if (i17 == 2) {
                    c0327aA.f32069g = i14;
                }
                aVarA = c0327aA.a();
            }
            float fB2 = j.b(aVarA.f32059n, aVarA.f32060o, height, i15);
            i iVar = (i) canvasSubtitleOutput.f10106a.get(i16);
            a aVar = canvasSubtitleOutput.f10110e;
            float f14 = canvasSubtitleOutput.f10111f;
            TextPaint textPaint = iVar.f10240f;
            int i18 = height;
            Bitmap bitmap = aVarA.f32050d;
            int i19 = i15;
            float f15 = aVarA.f32056k;
            int i20 = size;
            float f16 = aVarA.j;
            int i21 = i16;
            int i22 = aVarA.f32055i;
            float f17 = aVarA.f32054h;
            int i23 = aVarA.f32053g;
            float f18 = fB;
            int i24 = aVarA.f32052f;
            float f19 = aVarA.f32051e;
            Layout.Alignment alignment = aVarA.f32048b;
            CharSequence charSequence = aVarA.f32047a;
            boolean z10 = bitmap == null;
            if (z10) {
                if (TextUtils.isEmpty(charSequence)) {
                    paddingLeft = paddingLeft;
                    paddingTop = paddingTop;
                } else {
                    f10 = f17;
                    i10 = aVarA.f32057l ? aVarA.f32058m : aVar.f10192c;
                }
                i16 = i21 + 1;
                canvasSubtitleOutput = this;
                list = list;
                height = i18;
                i15 = i19;
                size = i20;
                fB = f18;
                paddingLeft = paddingLeft;
                paddingTop = paddingTop;
            } else {
                f10 = f17;
                i10 = -16777216;
            }
            CharSequence charSequence2 = iVar.f10243i;
            if ((charSequence2 == charSequence || (charSequence2 != null && charSequence2.equals(charSequence))) && j0.a(iVar.j, alignment) && iVar.f10244k == bitmap && iVar.f10245l == f19 && iVar.f10246m == i24) {
                i11 = i23;
                if (Integer.valueOf(iVar.f10247n).equals(Integer.valueOf(i11)) && iVar.f10248o == f10 && Integer.valueOf(iVar.f10249p).equals(Integer.valueOf(i22)) && iVar.f10250q == f16 && iVar.f10251r == f15 && iVar.f10252s == aVar.f10190a && iVar.f10253t == aVar.f10191b && iVar.u == i10 && iVar.f10255w == aVar.f10193d && iVar.f10254v == aVar.f10194e && j0.a(textPaint.getTypeface(), aVar.f10195f) && iVar.f10256x == f18 && iVar.f10257y == fB2 && iVar.f10258z == f14 && iVar.A == paddingLeft && iVar.B == paddingTop && iVar.C == width && iVar.D == paddingBottom) {
                    iVar.a(canvas, z10);
                    paddingLeft = paddingLeft;
                    paddingTop = paddingTop;
                }
                i16 = i21 + 1;
                canvasSubtitleOutput = this;
                list = list;
                height = i18;
                i15 = i19;
                size = i20;
                fB = f18;
                paddingLeft = paddingLeft;
                paddingTop = paddingTop;
            } else {
                i11 = i23;
            }
            iVar.f10243i = charSequence;
            iVar.j = alignment;
            iVar.f10244k = bitmap;
            iVar.f10245l = f19;
            iVar.f10246m = i24;
            iVar.f10247n = i11;
            iVar.f10248o = f10;
            iVar.f10249p = i22;
            iVar.f10250q = f16;
            iVar.f10251r = f15;
            iVar.f10252s = aVar.f10190a;
            iVar.f10253t = aVar.f10191b;
            iVar.u = i10;
            iVar.f10255w = aVar.f10193d;
            iVar.f10254v = aVar.f10194e;
            textPaint.setTypeface(aVar.f10195f);
            iVar.f10256x = f18;
            iVar.f10257y = fB2;
            iVar.f10258z = f14;
            iVar.A = paddingLeft;
            iVar.B = paddingTop;
            iVar.C = width;
            iVar.D = paddingBottom;
            if (z10) {
                iVar.f10243i.getClass();
                CharSequence charSequence3 = iVar.f10243i;
                SpannableStringBuilder spannableStringBuilder = charSequence3 instanceof SpannableStringBuilder ? (SpannableStringBuilder) charSequence3 : new SpannableStringBuilder(iVar.f10243i);
                int i25 = iVar.C - iVar.A;
                int i26 = iVar.D - iVar.B;
                textPaint.setTextSize(iVar.f10256x);
                int i27 = (int) ((iVar.f10256x * 0.125f) + 0.5f);
                int i28 = i27 * 2;
                int i29 = i25 - i28;
                float f20 = iVar.f10250q;
                if (f20 != -3.4028235E38f) {
                    i29 = (int) (i29 * f20);
                }
                int i30 = i29;
                if (i30 <= 0) {
                    p.f("SubtitlePainter", "Skipped drawing subtitle cue (insufficient space)");
                    f18 = f18;
                    paddingLeft = paddingLeft;
                    paddingTop = paddingTop;
                } else {
                    if (iVar.f10257y > 0.0f) {
                        f18 = f18;
                        i13 = 0;
                        spannableStringBuilder.setSpan(new AbsoluteSizeSpan((int) iVar.f10257y), 0, spannableStringBuilder.length(), 16711680);
                    } else {
                        f18 = f18;
                        i13 = 0;
                    }
                    SpannableStringBuilder spannableStringBuilder2 = new SpannableStringBuilder(spannableStringBuilder);
                    if (iVar.f10255w == 1) {
                        ForegroundColorSpan[] foregroundColorSpanArr = (ForegroundColorSpan[]) spannableStringBuilder2.getSpans(i13, spannableStringBuilder2.length(), ForegroundColorSpan.class);
                        int i31 = 0;
                        for (int length = foregroundColorSpanArr.length; i31 < length; length = length) {
                            spannableStringBuilder2.removeSpan(foregroundColorSpanArr[i31]);
                            i31++;
                        }
                    }
                    if (Color.alpha(iVar.f10253t) > 0) {
                        int i32 = iVar.f10255w;
                        if (i32 == 0 || i32 == 2) {
                            spannableStringBuilder.setSpan(new BackgroundColorSpan(iVar.f10253t), 0, spannableStringBuilder.length(), 16711680);
                        } else {
                            spannableStringBuilder2.setSpan(new BackgroundColorSpan(iVar.f10253t), 0, spannableStringBuilder2.length(), 16711680);
                        }
                    }
                    Layout.Alignment alignment2 = iVar.j;
                    if (alignment2 == null) {
                        alignment2 = Layout.Alignment.ALIGN_CENTER;
                    }
                    Layout.Alignment alignment3 = alignment2;
                    SpannableStringBuilder spannableStringBuilder3 = spannableStringBuilder;
                    StaticLayout staticLayout = new StaticLayout(spannableStringBuilder3, textPaint, i30, alignment3, iVar.f10238d, iVar.f10239e, true);
                    iVar.E = staticLayout;
                    int height2 = staticLayout.getHeight();
                    int lineCount = iVar.E.getLineCount();
                    int i33 = 0;
                    int iMax2 = 0;
                    while (i33 < lineCount) {
                        iMax2 = Math.max((int) Math.ceil(iVar.E.getLineWidth(i33)), iMax2);
                        i33++;
                        height2 = height2;
                        lineCount = lineCount;
                        spannableStringBuilder2 = spannableStringBuilder2;
                    }
                    SpannableStringBuilder spannableStringBuilder4 = spannableStringBuilder2;
                    int i34 = height2;
                    int i35 = ((iVar.f10250q == -3.4028235E38f || iMax2 >= i30) ? iMax2 : i30) + i28;
                    float f21 = iVar.f10248o;
                    if (f21 != -3.4028235E38f) {
                        int iRound3 = Math.round(i25 * f21);
                        int i36 = iVar.A;
                        int i37 = iRound3 + i36;
                        int i38 = iVar.f10249p;
                        if (i38 == 1) {
                            i37 = ((i37 * 2) - i35) / 2;
                        } else if (i38 == 2) {
                            i37 -= i35;
                        }
                        iMax = Math.max(i37, i36);
                        iMin = Math.min(iMax + i35, iVar.C);
                    } else {
                        iMax = iVar.A + ((i25 - i35) / 2);
                        iMin = iMax + i35;
                    }
                    int i39 = iMin - iMax;
                    if (i39 <= 0) {
                        p.f("SubtitlePainter", "Skipped drawing subtitle cue (invalid horizontal positioning)");
                    } else {
                        float f22 = iVar.f10245l;
                        if (f22 != -3.4028235E38f) {
                            if (iVar.f10246m == 0) {
                                iRound2 = Math.round(i26 * f22) + iVar.B;
                                int i40 = iVar.f10247n;
                                if (i40 == 2) {
                                    iRound2 -= i34;
                                } else if (i40 == 1) {
                                    iRound2 = ((iRound2 * 2) - i34) / 2;
                                }
                            } else {
                                int lineBottom = iVar.E.getLineBottom(0) - iVar.E.getLineTop(0);
                                float f23 = iVar.f10245l;
                                iRound2 = f23 >= 0.0f ? Math.round(f23 * lineBottom) + iVar.B : (Math.round((f23 + 1.0f) * lineBottom) + iVar.D) - i34;
                            }
                            int i41 = iRound2 + i34;
                            int i42 = iVar.D;
                            if (i41 > i42) {
                                iRound2 = i42 - i34;
                            } else {
                                int i43 = iVar.B;
                                if (iRound2 < i43) {
                                    iRound2 = i43;
                                }
                            }
                        } else {
                            iRound2 = (iVar.D - i34) - ((int) (i26 * iVar.f10258z));
                        }
                        iVar.E = new StaticLayout(spannableStringBuilder3, textPaint, i39, alignment3, iVar.f10238d, iVar.f10239e, true);
                        iVar.F = new StaticLayout(spannableStringBuilder4, textPaint, i39, alignment3, iVar.f10238d, iVar.f10239e, true);
                        iVar.G = iMax;
                        iVar.H = iRound2;
                        iVar.I = i27;
                    }
                }
            } else {
                paddingLeft = paddingLeft;
                paddingTop = paddingTop;
                iVar.f10244k.getClass();
                Bitmap bitmap2 = iVar.f10244k;
                int i44 = iVar.C;
                int i45 = iVar.A;
                int i46 = iVar.D;
                int i47 = iVar.B;
                float f24 = i44 - i45;
                float f25 = (iVar.f10248o * f24) + i45;
                float f26 = i46 - i47;
                float f27 = (iVar.f10245l * f26) + i47;
                int iRound4 = Math.round(f24 * iVar.f10250q);
                float f28 = iVar.f10251r;
                if (f28 != -3.4028235E38f) {
                    f18 = f18;
                    iRound = Math.round(f26 * f28);
                } else {
                    f18 = f18;
                    iRound = Math.round((bitmap2.getHeight() / bitmap2.getWidth()) * iRound4);
                }
                int i48 = iVar.f10249p;
                if (i48 == 2) {
                    f11 = iRound4;
                } else {
                    if (i48 == 1) {
                        f11 = iRound4 / 2;
                    }
                    int iRound5 = Math.round(f25);
                    i12 = iVar.f10247n;
                    if (i12 == 2) {
                        f12 = iRound;
                    } else {
                        if (i12 == 1) {
                            f12 = iRound / 2;
                        }
                        int iRound6 = Math.round(f27);
                        iVar.J = new Rect(iRound5, iRound6, iRound4 + iRound5, iRound + iRound6);
                    }
                    f27 -= f12;
                    int iRound7 = Math.round(f27);
                    iVar.J = new Rect(iRound5, iRound7, iRound4 + iRound5, iRound + iRound7);
                }
                f25 -= f11;
                int iRound8 = Math.round(f25);
                i12 = iVar.f10247n;
                if (i12 == 2) {
                    f12 = iRound;
                } else {
                    if (i12 == 1) {
                        f12 = iRound / 2;
                    }
                    int iRound9 = Math.round(f27);
                    iVar.J = new Rect(iRound8, iRound9, iRound4 + iRound8, iRound + iRound9);
                }
                f27 -= f12;
                int iRound10 = Math.round(f27);
                iVar.J = new Rect(iRound8, iRound10, iRound4 + iRound8, iRound + iRound10);
            }
            iVar.a(canvas, z10);
            i16 = i21 + 1;
            canvasSubtitleOutput = this;
            list = list;
            height = i18;
            i15 = i19;
            size = i20;
            fB = f18;
            paddingLeft = paddingLeft;
            paddingTop = paddingTop;
        }
    }
}
