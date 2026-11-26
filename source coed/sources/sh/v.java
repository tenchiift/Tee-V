package sh;

import android.annotation.SuppressLint;
import android.content.DialogInterface;
import android.graphics.drawable.ColorDrawable;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.GridView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.applovin.impl.e9;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<cc.j<String, T>> f33307a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f33308b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f33309c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f33310d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.l<T, cc.r> f33311e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public TextView f33312f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ListView f33313g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayAdapter<String> f33314h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public GridView f33315i;
    public ArrayAdapter<String> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f33316k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f33317l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f33318m;

    public v(List list, String str, pc.l lVar, int i10) {
        str = (i10 & 2) != 0 ? null : str;
        this.f33307a = list;
        this.f33308b = str;
        this.f33309c = true;
        this.f33310d = 20;
        this.f33311e = lVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"SetTextI18n"})
    public final void a(boolean z10) {
        List listSingletonList;
        boolean zY;
        TextView textView = this.f33312f;
        if (textView == null) {
            textView = null;
        }
        String string = textView.getText().toString();
        View view = this.f33316k;
        if (view == null) {
            view = null;
        }
        view.setVisibility(string.length() > 0 ? 0 : 4);
        View view2 = this.f33317l;
        if (view2 == null) {
            view2 = null;
        }
        view2.setVisibility(string.length() > 2 ? 0 : 4);
        View view3 = this.f33318m;
        if (view3 == null) {
            view3 = null;
        }
        if (view3.getVisibility() == 0 && string.length() > 0) {
            View view4 = this.f33318m;
            if (view4 == null) {
                view4 = null;
            }
            view4.setVisibility(8);
        }
        int length = string.length();
        Iterable iterable = this.f33307a;
        boolean z11 = true;
        Object obj = iterable;
        if (length != 0) {
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : iterable) {
                cc.j jVar = (cc.j) obj2;
                boolean z12 = this.f33309c;
                if (z12) {
                    zY = xc.l.w((String) jVar.f5588a, string, true);
                } else {
                    if (z12) {
                        throw new cc.h();
                    }
                    zY = xc.n.y((CharSequence) jVar.f5588a, string, true);
                }
                if (zY) {
                    arrayList.add(obj2);
                }
            }
            obj = arrayList;
        }
        Iterable iterable2 = (Iterable) obj;
        wc.f fVarD = wc.q.D(wc.q.B(new dc.r(iterable2), new lh.s(string, 1)), new ah.k4(string, 9));
        og.q qVar = new og.q(7);
        ArrayList arrayList2 = new ArrayList();
        wc.b bVar = new wc.b(new wc.f.a(fVarD), qVar);
        while (bVar.hasNext()) {
            arrayList2.add(bVar.next());
        }
        dc.p.R(arrayList2);
        Iterator it = arrayList2.iterator();
        if (it.hasNext()) {
            Object next = it.next();
            if (it.hasNext()) {
                ArrayList arrayList3 = new ArrayList();
                arrayList3.add(next);
                while (it.hasNext()) {
                    arrayList3.add(it.next());
                }
                listSingletonList = arrayList3;
            } else {
                listSingletonList = Collections.singletonList(next);
            }
        } else {
            listSingletonList = dc.u.f21755a;
        }
        if (z10 && listSingletonList.size() == 1) {
            if (!(iterable2 instanceof Collection) || !((Collection) iterable2).isEmpty()) {
                Iterator it2 = iterable2.iterator();
                while (it2.hasNext()) {
                    if (kotlin.jvm.internal.l.a(((cc.j) it2.next()).f5588a, string)) {
                        z11 = false;
                        break;
                    }
                }
            }
            if (z11) {
                TextView textView2 = this.f33312f;
                TextView textView3 = textView2 != null ? textView2 : null;
                textView3.setText(string + listSingletonList.get(0));
                a(z10);
                return;
            }
        }
        ArrayAdapter<String> arrayAdapter = this.f33314h;
        if (arrayAdapter == null) {
            arrayAdapter = null;
        }
        arrayAdapter.clear();
        if (!xc.n.J(string)) {
            ArrayAdapter<String> arrayAdapter2 = this.f33314h;
            if (arrayAdapter2 == null) {
                arrayAdapter2 = null;
            }
            ArrayList arrayList4 = new ArrayList(dc.m.O(iterable2));
            Iterator it3 = iterable2.iterator();
            while (it3.hasNext()) {
                arrayList4.add((String) ((cc.j) it3.next()).f5588a);
            }
            arrayAdapter2.addAll(dc.s.s0(dc.s.V(arrayList4), this.f33310d));
        }
        ArrayAdapter<String> arrayAdapter3 = this.j;
        if (arrayAdapter3 == null) {
            arrayAdapter3 = null;
        }
        arrayAdapter3.clear();
        ArrayAdapter<String> arrayAdapter4 = this.j;
        if (arrayAdapter4 == null) {
            arrayAdapter4 = null;
        }
        List<String> list = listSingletonList;
        ArrayList arrayList5 = new ArrayList(dc.m.O(list));
        for (String str : list) {
            if (kotlin.jvm.internal.l.a(str, " ")) {
                str = "␣";
            }
            arrayList5.add(str);
        }
        arrayAdapter4.addAll(arrayList5);
        ArrayAdapter<String> arrayAdapter5 = this.j;
        if (arrayAdapter5 == null) {
            arrayAdapter5 = null;
        }
        if (arrayAdapter5.getCount() <= 0) {
            ArrayAdapter<String> arrayAdapter6 = this.f33314h;
            if (arrayAdapter6 == null) {
                arrayAdapter6 = null;
            }
            if (arrayAdapter6.getCount() > 0) {
                ListView listView = this.f33313g;
                (listView != null ? listView : null).requestFocus();
                return;
            }
            return;
        }
        GridView gridView = this.f33315i;
        if (gridView == null) {
            gridView = null;
        }
        gridView.requestFocus();
        ArrayAdapter<String> arrayAdapter7 = this.j;
        if (arrayAdapter7 == null) {
            arrayAdapter7 = null;
        }
        int count = arrayAdapter7.getCount();
        GridView gridView2 = this.f33315i;
        if (gridView2 == null) {
            gridView2 = null;
        }
        if (count <= gridView2.getNumColumns()) {
            GridView gridView3 = this.f33315i;
            if (gridView3 == null) {
                gridView3 = null;
            }
            ArrayAdapter<String> arrayAdapter8 = this.j;
            gridView3.setSelection((arrayAdapter8 != null ? arrayAdapter8 : null).getCount() / 2);
            return;
        }
        ArrayAdapter<String> arrayAdapter9 = this.j;
        if (arrayAdapter9 == null) {
            arrayAdapter9 = null;
        }
        int count2 = arrayAdapter9.getCount();
        GridView gridView4 = this.f33315i;
        if (gridView4 == null) {
            gridView4 = null;
        }
        int numColumns = (count2 / gridView4.getNumColumns()) / 2;
        GridView gridView5 = this.f33315i;
        GridView gridView6 = gridView5 == null ? null : gridView5;
        if (gridView5 == null) {
            gridView5 = null;
        }
        int numColumns2 = gridView5.getNumColumns() * numColumns;
        GridView gridView7 = this.f33315i;
        gridView6.setSelection(((gridView7 != null ? gridView7 : null).getNumColumns() / 2) + numColumns2);
    }

    @SuppressLint({"SetTextI18n"})
    public final void b(FragmentActivity fragmentActivity) {
        Window window;
        if (this.f33307a.isEmpty()) {
            boolean z10 = vh.m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            vh.m1.B(fragmentActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
            return;
        }
        final androidx.appcompat.app.w wVar = new androidx.appcompat.app.w(fragmentActivity, 0);
        int i10 = 2;
        if (kg.g3.f26665d4.l(true) && (window = wVar.getWindow()) != null) {
            window.clearFlags(2);
        }
        Window window2 = wVar.getWindow();
        if (window2 != null) {
            window2.setBackgroundDrawable(new ColorDrawable(0));
        }
        wVar.setCancelable(true);
        wVar.requestWindowFeature(1);
        wVar.setContentView(R.layout.w_letter_search);
        Window window3 = wVar.getWindow();
        if (window3 != null) {
            window3.setLayout(-1, -1);
        }
        View viewFindViewById = wVar.findViewById(R.id.hide_button);
        if (viewFindViewById != null) {
            boolean z11 = vh.m1.f35931a;
            vh.m1.a(viewFindViewById);
            viewFindViewById.setOnClickListener(new com.google.android.material.datepicker.p(wVar, i10));
            if (!viewFindViewById.isInTouchMode()) {
                viewFindViewById.setVisibility(8);
            }
        }
        this.f33318m = wVar.findViewById(R.id.hint);
        View viewFindViewById2 = wVar.findViewById(R.id.btn_backspace);
        this.f33316k = viewFindViewById2;
        if (viewFindViewById2 == null) {
            viewFindViewById2 = null;
        }
        boolean z12 = vh.m1.f35931a;
        vh.m1.a(viewFindViewById2);
        viewFindViewById2.setOnClickListener(new com.google.android.material.datepicker.q(this, 3));
        View viewFindViewById3 = wVar.findViewById(R.id.btn_clear);
        this.f33317l = viewFindViewById3;
        if (viewFindViewById3 == null) {
            viewFindViewById3 = null;
        }
        vh.m1.a(viewFindViewById3);
        viewFindViewById3.setOnClickListener(new e9(this, i10));
        TextView textView = (TextView) wVar.findViewById(R.id.search_path);
        String str = this.f33308b;
        if (str == null) {
            if (textView == null) {
                textView = null;
            }
            textView.setVisibility(8);
        } else {
            if (textView == null) {
                textView = null;
            }
            textView.setText(str);
        }
        this.f33312f = (TextView) wVar.findViewById(R.id.search_current_value);
        this.f33313g = (ListView) wVar.findViewById(R.id.block_results);
        ArrayAdapter<String> arrayAdapter = new ArrayAdapter<>(fragmentActivity, R.layout.simple_list_item_c_nn);
        this.f33314h = arrayAdapter;
        ListView listView = this.f33313g;
        if (listView == null) {
            listView = null;
        }
        listView.setAdapter((ListAdapter) arrayAdapter);
        ListView listView2 = this.f33313g;
        if (listView2 == null) {
            listView2 = null;
        }
        listView2.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: sh.s
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference fix 'apply assigned field type' failed
            java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
            	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
            	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
            	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
             */
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i11, long j) {
                v vVar = this.f33271a;
                ArrayAdapter<String> arrayAdapter2 = vVar.f33314h;
                Object obj = null;
                if (arrayAdapter2 == null) {
                    arrayAdapter2 = null;
                }
                String item = arrayAdapter2.getItem(i11);
                if (item == null) {
                    item = "";
                }
                for (Object obj2 : vVar.f33307a) {
                    if (xc.l.r((String) ((cc.j) obj2).f5588a, item)) {
                        obj = obj2;
                        break;
                    }
                }
                cc.j jVar = (cc.j) obj;
                if (jVar == null) {
                    return;
                }
                wVar.dismiss();
                vVar.f33311e.invoke(jVar.f5589b);
            }
        });
        GridView gridView = (GridView) wVar.findViewById(R.id.block_buttons);
        this.f33315i = gridView;
        GridView gridView2 = gridView == null ? null : gridView;
        if (gridView == null) {
            gridView = null;
        }
        gridView2.setNumColumns(gridView.isInTouchMode() ? 5 : 7);
        ArrayAdapter<String> arrayAdapter2 = new ArrayAdapter<>(fragmentActivity, R.layout.simple_list_item_c_l);
        this.j = arrayAdapter2;
        GridView gridView3 = this.f33315i;
        if (gridView3 == null) {
            gridView3 = null;
        }
        gridView3.setAdapter((ListAdapter) arrayAdapter2);
        GridView gridView4 = this.f33315i;
        (gridView4 != null ? gridView4 : null).setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: sh.t
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i11, long j) {
                v vVar = this.f33286a;
                ArrayAdapter<String> arrayAdapter3 = vVar.j;
                if (arrayAdapter3 == null) {
                    arrayAdapter3 = null;
                }
                String item = arrayAdapter3.getItem(i11);
                if (item == null) {
                    item = "";
                }
                if (item.equals("␣")) {
                    item = " ";
                }
                TextView textView2 = vVar.f33312f;
                TextView textView3 = textView2 == null ? null : textView2;
                textView3.setText(((Object) (textView2 != null ? textView2 : null).getText()) + item);
                vVar.a(true);
            }
        });
        wVar.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: sh.u
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i11, KeyEvent keyEvent) {
                if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0 && !vh.k0.f35916b.contains(Integer.valueOf(i11)) && !vh.k0.f35915a.contains(Integer.valueOf(i11)) && !vh.k0.f35917c.contains(Integer.valueOf(i11))) {
                    v vVar = this.f33297a;
                    if (i11 == 67) {
                        TextView textView2 = vVar.f33312f;
                        if (textView2 == null) {
                            textView2 = null;
                        }
                        CharSequence text = textView2.getText();
                        if (text.length() > 0) {
                            TextView textView3 = vVar.f33312f;
                            (textView3 != null ? textView3 : null).setText(xc.o.q0(text, text.length() - 1));
                            vVar.a(false);
                        }
                        return true;
                    }
                    int unicodeChar = keyEvent.getUnicodeChar();
                    if (unicodeChar != 0) {
                        String strValueOf = String.valueOf((char) unicodeChar);
                        TextView textView4 = vVar.f33312f;
                        TextView textView5 = textView4 == null ? null : textView4;
                        textView5.setText(((Object) (textView4 != null ? textView4 : null).getText()) + strValueOf);
                        vVar.a(false);
                        return true;
                    }
                }
                return false;
            }
        });
        wVar.show();
        vh.e.b(new ah.i4(wVar, 12));
        a(false);
    }
}
