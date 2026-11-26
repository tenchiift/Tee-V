package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import cc.n;
import dc.l;
import dc.s;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.d3;
import kg.f3;
import kg.x2;
import studio.scillarium.ottnavigator.ui.views.SubtitleOverlayContainer;
import vh.m1;
import xg.e;

/* JADX INFO: loaded from: classes4.dex */
public final class SubtitleOverlayContainer extends FrameLayout {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ int f33856d = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f33857a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedList<TextView> f33858b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f33859c;

    public SubtitleOverlayContainer(Context context) {
        super(context);
        this.f33857a = new LinkedHashMap();
        this.f33858b = new LinkedList<>();
        setClickable(false);
        setFocusable(false);
    }

    private final TextView getOrCreateTextView() {
        TextView textViewPoll = this.f33858b.poll();
        if (textViewPoll == null) {
            textViewPoll = new OutlineTextView(getContext(), null, 6, 0);
            textViewPoll.setTypeface((Typeface) m1.f35932b.getValue());
            CopyOnWriteArrayList<String> copyOnWriteArrayList = x2.f26973a;
            n nVar = d3.f26534e;
            d3.a.C0266a c0266aA = d3.a.a(f3.Y.c());
            int iC = x2.c(c0266aA != null ? c0266aA.f26544d : 16777215, 100);
            d3.a.C0266a c0266aA2 = d3.a.a(f3.Z.c());
            int iC2 = x2.c(c0266aA2 != null ? c0266aA2.f26544d : 0, f3.f26601a0.d());
            textViewPoll.setTextColor(iC);
            textViewPoll.setBackgroundColor(iC2);
            textViewPoll.setPadding(16, 8, 16, 8);
            textViewPoll.setTextSize(2, (f3.f26603b0.d() / 100.0f) * 18.0f);
            textViewPoll.setShadowLayer(2.0f, 1.0f, 1.0f, -16777216);
            textViewPoll.setGravity(17);
            textViewPoll.setTextAlignment(4);
            textViewPoll.setMaxWidth((int) (((double) textViewPoll.getResources().getDisplayMetrics().widthPixels) * 0.9d));
        }
        int i10 = this.f33859c;
        this.f33859c = i10 + 1;
        textViewPoll.setId(i10);
        return textViewPoll;
    }

    public final void a() {
        setVisibility(8);
        LinkedHashMap linkedHashMap = this.f33857a;
        for (TextView textView : linkedHashMap.values()) {
            textView.setVisibility(8);
            textView.setText("");
            removeView(textView);
            this.f33858b.add(textView);
        }
        linkedHashMap.clear();
    }

    public final void b(List<e> list) {
        Set setA0;
        List<e> list2 = list;
        if (list2 == null || list2.isEmpty()) {
            a();
            setVisibility(8);
            return;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Iterator<T> it = list.iterator();
        int i10 = 0;
        while (true) {
            boolean zHasNext = it.hasNext();
            LinkedHashMap linkedHashMap = this.f33857a;
            if (!zHasNext) {
                Set setKeySet = linkedHashMap.keySet();
                if (linkedHashSet.isEmpty()) {
                    setA0 = s.A0(setKeySet);
                } else {
                    LinkedHashSet linkedHashSet2 = new LinkedHashSet();
                    for (Object obj : setKeySet) {
                        if (!linkedHashSet.contains(obj)) {
                            linkedHashSet2.add(obj);
                        }
                    }
                    setA0 = linkedHashSet2;
                }
                Iterator it2 = setA0.iterator();
                while (it2.hasNext()) {
                    int iIntValue = ((Number) it2.next()).intValue();
                    TextView textView = (TextView) linkedHashMap.get(Integer.valueOf(iIntValue));
                    if (textView != null) {
                        textView.setVisibility(8);
                        textView.setText("");
                        removeView(textView);
                        this.f33858b.add(textView);
                        linkedHashMap.remove(Integer.valueOf(iIntValue));
                    }
                }
                setVisibility(0);
                return;
            }
            Object next = it.next();
            int i11 = i10 + 1;
            if (i10 < 0) {
                l.N();
                throw null;
            }
            final e eVar = (e) next;
            linkedHashSet.add(Integer.valueOf(i10));
            TextView orCreateTextView = (TextView) linkedHashMap.get(Integer.valueOf(i10));
            if (orCreateTextView == null) {
                orCreateTextView = getOrCreateTextView();
                linkedHashMap.put(Integer.valueOf(i10), orCreateTextView);
                addView(orCreateTextView);
            }
            final TextView textView2 = orCreateTextView;
            textView2.setText(eVar.f36899a);
            final FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            Integer num = eVar.f36903e;
            final float fIntValue = num != null ? (num.intValue() - 1) / 12.0f : eVar.f36900b;
            post(new Runnable() { // from class: rh.y
                @Override // java.lang.Runnable
                public final void run() {
                    int i12 = SubtitleOverlayContainer.f33856d;
                    SubtitleOverlayContainer subtitleOverlayContainer = this.f32268a;
                    int width = subtitleOverlayContainer.getWidth();
                    int height = subtitleOverlayContainer.getHeight();
                    if (width <= 0 || height <= 0) {
                        return;
                    }
                    int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(width, Integer.MIN_VALUE);
                    int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(height, Integer.MIN_VALUE);
                    TextView textView3 = textView2;
                    textView3.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                    int measuredWidth = textView3.getMeasuredWidth();
                    int measuredHeight = textView3.getMeasuredHeight();
                    int i13 = width - measuredWidth;
                    xg.e eVar2 = eVar;
                    int i14 = (int) (i13 * eVar2.f36901c);
                    int i15 = height - measuredHeight;
                    int i16 = (int) (i15 * fIntValue);
                    int iQ = uc.j.q(i14, 0, i13);
                    FrameLayout.LayoutParams layoutParams2 = layoutParams;
                    layoutParams2.leftMargin = iQ;
                    layoutParams2.topMargin = uc.j.q(i16, 0, i15);
                    textView3.setLayoutParams(layoutParams2);
                    textView3.setGravity(eVar2.f36902d);
                }
            });
            textView2.setVisibility(0);
            i10 = i11;
        }
    }
}
