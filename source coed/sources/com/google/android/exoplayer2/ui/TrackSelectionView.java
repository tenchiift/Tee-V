package com.google.android.exoplayer2.ui;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.SparseArray;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckedTextView;
import android.widget.LinearLayout;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.trackselection.DefaultTrackSelector;
import d7.j0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
public class TrackSelectionView extends LinearLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10163a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LayoutInflater f10164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CheckedTextView f10165c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CheckedTextView f10166d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f10167e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final SparseArray<DefaultTrackSelector.SelectionOverride> f10168f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f10169g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f10170h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k f10171i;
    public CheckedTextView[][] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public com.google.android.exoplayer2.trackselection.c.a f10172k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10173l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TrackGroupArray f10174m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f10175n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public pg.g f10176o;

    public class a implements View.OnClickListener {
        public a() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            TrackSelectionView trackSelectionView = TrackSelectionView.this;
            SparseArray<DefaultTrackSelector.SelectionOverride> sparseArray = trackSelectionView.f10168f;
            if (view == trackSelectionView.f10165c) {
                trackSelectionView.f10175n = true;
                sparseArray.clear();
            } else if (view == trackSelectionView.f10166d) {
                trackSelectionView.f10175n = false;
                sparseArray.clear();
            } else {
                trackSelectionView.f10175n = false;
                Object tag = view.getTag();
                tag.getClass();
                b bVar = (b) tag;
                int i10 = bVar.f10178a;
                int i11 = bVar.f10179b;
                DefaultTrackSelector.SelectionOverride selectionOverride = sparseArray.get(i10);
                trackSelectionView.f10172k.getClass();
                if (selectionOverride == null) {
                    if (!trackSelectionView.f10170h && sparseArray.size() > 0) {
                        sparseArray.clear();
                    }
                    sparseArray.put(i10, new DefaultTrackSelector.SelectionOverride(i10, i11));
                } else {
                    int i12 = selectionOverride.f10001c;
                    int[] iArr = selectionOverride.f10000b;
                    boolean zIsChecked = ((CheckedTextView) view).isChecked();
                    boolean zA = trackSelectionView.a(i10);
                    boolean z10 = zA || (trackSelectionView.f10170h && trackSelectionView.f10174m.f9692a > 1);
                    if (zIsChecked && z10) {
                        if (i12 == 1) {
                            sparseArray.remove(i10);
                        } else {
                            int[] iArr2 = new int[iArr.length - 1];
                            int i13 = 0;
                            for (int i14 : iArr) {
                                if (i14 != i11) {
                                    iArr2[i13] = i14;
                                    i13++;
                                }
                            }
                            sparseArray.put(i10, new DefaultTrackSelector.SelectionOverride(i10, iArr2));
                        }
                    } else if (!zIsChecked) {
                        if (zA) {
                            int[] iArrCopyOf = Arrays.copyOf(iArr, iArr.length + 1);
                            iArrCopyOf[iArrCopyOf.length - 1] = i11;
                            sparseArray.put(i10, new DefaultTrackSelector.SelectionOverride(i10, iArrCopyOf));
                        } else {
                            sparseArray.put(i10, new DefaultTrackSelector.SelectionOverride(i10, i11));
                        }
                    }
                }
            }
            trackSelectionView.b();
            pg.g gVar = trackSelectionView.f10176o;
            if (gVar != null) {
                boolean isDisabled = trackSelectionView.getIsDisabled();
                List<DefaultTrackSelector.SelectionOverride> overrides = trackSelectionView.getOverrides();
                DefaultTrackSelector.Parameters parameters = gVar.f31019a;
                int i15 = gVar.f31020b;
                l lVar = gVar.f31021c;
                com.google.android.exoplayer2.trackselection.c.a aVar = gVar.f31022d;
                pg.e.d dVar = gVar.f31023e;
                androidx.appcompat.app.g gVar2 = gVar.f31024f;
                DefaultTrackSelector.c cVar = new DefaultTrackSelector.c(parameters);
                SparseArray<Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride>> sparseArray2 = cVar.H;
                Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride> map = sparseArray2.get(i15);
                if (map != null && !map.isEmpty()) {
                    sparseArray2.remove(i15);
                }
                SparseBooleanArray sparseBooleanArray = cVar.I;
                if (sparseBooleanArray.get(i15) != isDisabled) {
                    if (isDisabled) {
                        sparseBooleanArray.put(i15, true);
                    } else {
                        sparseBooleanArray.delete(i15);
                    }
                }
                if (isDisabled || overrides.isEmpty()) {
                    lVar.invoke(null);
                } else {
                    DefaultTrackSelector.SelectionOverride selectionOverride2 = overrides.get(0);
                    cVar.d(i15, aVar.f10097c[i15], selectionOverride2);
                    lVar.invoke(new qg.d("", (selectionOverride2.f9999a * 100) + selectionOverride2.f10000b[0], "", (String) null));
                }
                dVar.f31016a.j(new DefaultTrackSelector.Parameters(cVar));
                gVar2.dismiss();
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f10178a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f10179b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Format f10180c;

        public b(int i10, int i11, Format format) {
            this.f10178a = i10;
            this.f10179b = i11;
            this.f10180c = format;
        }
    }

    public TrackSelectionView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        setOrientation(1);
        this.f10168f = new SparseArray<>();
        setSaveFromParentEnabled(false);
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(new int[]{R.attr.selectableItemBackground});
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        this.f10163a = resourceId;
        typedArrayObtainStyledAttributes.recycle();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        this.f10164b = layoutInflaterFrom;
        a aVar = new a();
        this.f10167e = aVar;
        this.f10171i = new com.google.android.exoplayer2.ui.b(getResources());
        this.f10174m = TrackGroupArray.f9691d;
        CheckedTextView checkedTextView = (CheckedTextView) layoutInflaterFrom.inflate(R.layout.simple_list_item_single_choice, (ViewGroup) this, false);
        this.f10165c = checkedTextView;
        checkedTextView.setBackgroundResource(resourceId);
        checkedTextView.setText(studio.scillarium.ottnavigator.R.string.exo_track_selection_none);
        checkedTextView.setEnabled(false);
        checkedTextView.setFocusable(true);
        checkedTextView.setOnClickListener(aVar);
        checkedTextView.setVisibility(8);
        addView(checkedTextView);
        addView(layoutInflaterFrom.inflate(studio.scillarium.ottnavigator.R.layout.exo_list_divider, (ViewGroup) this, false));
        CheckedTextView checkedTextView2 = (CheckedTextView) layoutInflaterFrom.inflate(R.layout.simple_list_item_single_choice, (ViewGroup) this, false);
        this.f10166d = checkedTextView2;
        checkedTextView2.setBackgroundResource(resourceId);
        checkedTextView2.setText(studio.scillarium.ottnavigator.R.string.exo_track_selection_auto);
        checkedTextView2.setEnabled(false);
        checkedTextView2.setFocusable(true);
        checkedTextView2.setOnClickListener(aVar);
        addView(checkedTextView2);
    }

    @RequiresNonNull({"mappedTrackInfo"})
    public final boolean a(int i10) {
        if (this.f10169g && this.f10174m.f9693b[i10].f9688a > 1) {
            com.google.android.exoplayer2.trackselection.c.a aVar = this.f10172k;
            int i11 = this.f10173l;
            TrackGroupArray[] trackGroupArrayArr = aVar.f10097c;
            int[][][] iArr = aVar.f10099e;
            int i12 = trackGroupArrayArr[i11].f9693b[i10].f9688a;
            int[] iArr2 = new int[i12];
            int i13 = 0;
            for (int i14 = 0; i14 < i12; i14++) {
                if ((iArr[i11][i10][i14] & 7) == 4) {
                    iArr2[i13] = i14;
                    i13++;
                }
            }
            int[] iArrCopyOf = Arrays.copyOf(iArr2, i13);
            int iMin = 16;
            String str = null;
            int i15 = 0;
            boolean z10 = false;
            int i16 = 0;
            while (i15 < iArrCopyOf.length) {
                String str2 = trackGroupArrayArr[i11].f9693b[i10].f9689b[iArrCopyOf[i15]].f9425l;
                int i17 = i16 + 1;
                if (i16 == 0) {
                    str = str2;
                } else {
                    z10 |= !j0.a(str, str2);
                }
                iMin = Math.min(iMin, iArr[i11][i10][i15] & 24);
                i15++;
                i16 = i17;
            }
            if (z10) {
                iMin = Math.min(iMin, aVar.f10098d[i11]);
            }
            if (iMin != 0) {
                return true;
            }
        }
        return false;
    }

    public final void b() {
        boolean z10;
        this.f10165c.setChecked(this.f10175n);
        boolean z11 = this.f10175n;
        SparseArray<DefaultTrackSelector.SelectionOverride> sparseArray = this.f10168f;
        this.f10166d.setChecked(!z11 && sparseArray.size() == 0);
        for (int i10 = 0; i10 < this.j.length; i10++) {
            DefaultTrackSelector.SelectionOverride selectionOverride = sparseArray.get(i10);
            int i11 = 0;
            while (true) {
                CheckedTextView[] checkedTextViewArr = this.j[i10];
                if (i11 < checkedTextViewArr.length) {
                    if (selectionOverride != null) {
                        Object tag = checkedTextViewArr[i11].getTag();
                        tag.getClass();
                        CheckedTextView checkedTextView = this.j[i10][i11];
                        int i12 = ((b) tag).f10179b;
                        int[] iArr = selectionOverride.f10000b;
                        int length = iArr.length;
                        int i13 = 0;
                        while (true) {
                            if (i13 >= length) {
                                z10 = false;
                                break;
                            } else {
                                if (iArr[i13] == i12) {
                                    z10 = true;
                                    break;
                                }
                                i13++;
                            }
                        }
                        checkedTextView.setChecked(z10);
                    } else {
                        checkedTextViewArr[i11].setChecked(false);
                    }
                    i11++;
                }
            }
        }
    }

    public final void c() {
        for (int childCount = getChildCount() - 1; childCount >= 3; childCount--) {
            removeViewAt(childCount);
        }
        com.google.android.exoplayer2.trackselection.c.a aVar = this.f10172k;
        CheckedTextView checkedTextView = this.f10166d;
        CheckedTextView checkedTextView2 = this.f10165c;
        if (aVar == null) {
            checkedTextView2.setEnabled(false);
            checkedTextView.setEnabled(false);
            return;
        }
        checkedTextView2.setEnabled(true);
        checkedTextView.setEnabled(true);
        TrackGroupArray trackGroupArray = this.f10172k.f10097c[this.f10173l];
        this.f10174m = trackGroupArray;
        int i10 = trackGroupArray.f9692a;
        this.j = new CheckedTextView[i10][];
        boolean z10 = this.f10170h && i10 > 1;
        int i11 = 0;
        while (true) {
            TrackGroupArray trackGroupArray2 = this.f10174m;
            if (i11 >= trackGroupArray2.f9692a) {
                b();
                return;
            }
            TrackGroup trackGroup = trackGroupArray2.f9693b[i11];
            boolean zA = a(i11);
            CheckedTextView[][] checkedTextViewArr = this.j;
            int i12 = trackGroup.f9688a;
            checkedTextViewArr[i11] = new CheckedTextView[i12];
            b[] bVarArr = new b[i12];
            for (int i13 = 0; i13 < trackGroup.f9688a; i13++) {
                bVarArr[i13] = new b(i11, i13, trackGroup.f9689b[i13]);
            }
            for (int i14 = 0; i14 < i12; i14++) {
                LayoutInflater layoutInflater = this.f10164b;
                if (i14 == 0) {
                    addView(layoutInflater.inflate(studio.scillarium.ottnavigator.R.layout.exo_list_divider, (ViewGroup) this, false));
                }
                CheckedTextView checkedTextView3 = (CheckedTextView) layoutInflater.inflate((zA || z10) ? R.layout.simple_list_item_multiple_choice : R.layout.simple_list_item_single_choice, (ViewGroup) this, false);
                checkedTextView3.setBackgroundResource(this.f10163a);
                checkedTextView3.setText(this.f10171i.j(bVarArr[i14].f10180c));
                checkedTextView3.setTag(bVarArr[i14]);
                if ((this.f10172k.f10099e[this.f10173l][i11][i14] & 7) == 4) {
                    checkedTextView3.setFocusable(true);
                    checkedTextView3.setOnClickListener(this.f10167e);
                } else {
                    checkedTextView3.setFocusable(false);
                    checkedTextView3.setEnabled(false);
                }
                this.j[i11][i14] = checkedTextView3;
                addView(checkedTextView3);
            }
            i11++;
        }
    }

    public boolean getIsDisabled() {
        return this.f10175n;
    }

    public List<DefaultTrackSelector.SelectionOverride> getOverrides() {
        SparseArray<DefaultTrackSelector.SelectionOverride> sparseArray = this.f10168f;
        ArrayList arrayList = new ArrayList(sparseArray.size());
        for (int i10 = 0; i10 < sparseArray.size(); i10++) {
            arrayList.add(sparseArray.valueAt(i10));
        }
        return arrayList;
    }

    public void setAllowAdaptiveSelections(boolean z10) {
        if (this.f10169g != z10) {
            this.f10169g = z10;
            c();
        }
    }

    public void setAllowMultipleOverrides(boolean z10) {
        if (this.f10170h != z10) {
            this.f10170h = z10;
            if (!z10) {
                SparseArray<DefaultTrackSelector.SelectionOverride> sparseArray = this.f10168f;
                if (sparseArray.size() > 1) {
                    for (int size = sparseArray.size() - 1; size > 0; size--) {
                        sparseArray.remove(size);
                    }
                }
            }
            c();
        }
    }

    public void setShowDisableOption(boolean z10) {
        this.f10165c.setVisibility(z10 ? 0 : 8);
    }

    public void setTrackNameProvider(k kVar) {
        kVar.getClass();
        this.f10171i = kVar;
        c();
    }
}
