package androidx.appcompat.app;

import android.R;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.appcompat.widget.LinearLayoutCompat;
import androidx.core.widget.NestedScrollView;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.util.WeakHashMap;
import org.iq80.snappy.SnappyFramed;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public class g extends w implements DialogInterface {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final AlertController f1418f;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final AlertController.b f1419a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f1420b;

        public a(Context context) {
            this(context, g.e(0, context));
        }

        public a(Context context, int i10) {
            this.f1419a = new AlertController.b(new ContextThemeWrapper(context, g.e(i10, context)));
            this.f1420b = i10;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r8v1, types: [android.widget.ListAdapter] */
        /* JADX WARN: Type inference failed for: r8v3 */
        /* JADX WARN: Type inference failed for: r8v4 */
        public g create() {
            AlertController.b bVar = this.f1419a;
            g gVar = new g(bVar.f1284a, this.f1420b);
            View view = bVar.f1288e;
            AlertController alertController = gVar.f1418f;
            if (view != null) {
                alertController.f1277w = view;
            } else {
                CharSequence charSequence = bVar.f1287d;
                if (charSequence != null) {
                    alertController.f1260d = charSequence;
                    TextView textView = alertController.u;
                    if (textView != null) {
                        textView.setText(charSequence);
                    }
                }
                Drawable drawable = bVar.f1286c;
                if (drawable != null) {
                    alertController.f1274s = drawable;
                    ImageView imageView = alertController.f1275t;
                    if (imageView != null) {
                        imageView.setVisibility(0);
                        alertController.f1275t.setImageDrawable(drawable);
                    }
                }
            }
            String str = bVar.f1289f;
            if (str != null) {
                alertController.f1261e = str;
                TextView textView2 = alertController.f1276v;
                if (textView2 != null) {
                    textView2.setText(str);
                }
            }
            CharSequence charSequence2 = bVar.f1290g;
            if (charSequence2 != null) {
                alertController.d(-1, charSequence2, bVar.f1291h);
            }
            CharSequence charSequence3 = bVar.f1292i;
            if (charSequence3 != null) {
                alertController.d(-2, charSequence3, bVar.j);
            }
            if (bVar.f1294l != null) {
                AlertController.RecycleListView recycleListView = (AlertController.RecycleListView) bVar.f1285b.inflate(alertController.A, (ViewGroup) null);
                int i10 = bVar.f1297o ? alertController.B : alertController.C;
                Object obj = bVar.f1294l;
                ?? dVar = obj;
                if (obj == null) {
                    dVar = new AlertController.d(bVar.f1284a, i10, R.id.text1, null);
                }
                alertController.f1278x = dVar;
                alertController.f1279y = bVar.f1298p;
                if (bVar.f1295m != null) {
                    recycleListView.setOnItemClickListener(new f(bVar, alertController));
                }
                if (bVar.f1297o) {
                    recycleListView.setChoiceMode(1);
                }
                alertController.f1262f = recycleListView;
            }
            View view2 = bVar.f1296n;
            if (view2 != null) {
                alertController.f1263g = view2;
                alertController.f1264h = false;
            }
            gVar.setCancelable(true);
            gVar.setCanceledOnTouchOutside(true);
            gVar.setOnCancelListener(null);
            gVar.setOnDismissListener(null);
            androidx.appcompat.view.menu.i iVar = bVar.f1293k;
            if (iVar != null) {
                gVar.setOnKeyListener(iVar);
            }
            return gVar;
        }

        public Context getContext() {
            return this.f1419a.f1284a;
        }

        public a setNegativeButton(int i10, DialogInterface.OnClickListener onClickListener) {
            AlertController.b bVar = this.f1419a;
            bVar.f1292i = bVar.f1284a.getText(i10);
            bVar.j = onClickListener;
            return this;
        }

        public a setPositiveButton(int i10, DialogInterface.OnClickListener onClickListener) {
            AlertController.b bVar = this.f1419a;
            bVar.f1290g = bVar.f1284a.getText(i10);
            bVar.f1291h = onClickListener;
            return this;
        }

        public a setTitle(CharSequence charSequence) {
            this.f1419a.f1287d = charSequence;
            return this;
        }

        public a setView(View view) {
            this.f1419a.f1296n = view;
            return this;
        }
    }

    public g(ContextThemeWrapper contextThemeWrapper, int i10) {
        super(contextThemeWrapper, e(i10, contextThemeWrapper));
        this.f1418f = new AlertController(getContext(), this, getWindow());
    }

    public static int e(int i10, Context context) {
        if (((i10 >>> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG) >= 1) {
            return i10;
        }
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(studio.scillarium.ottnavigator.R.attr.alertDialogTheme, typedValue, true);
        return typedValue.resourceId;
    }

    @Override // androidx.appcompat.app.w, e.k, android.app.Dialog
    public void onCreate(Bundle bundle) {
        int i10;
        ListAdapter listAdapter;
        View view;
        View viewFindViewById;
        super.onCreate(bundle);
        AlertController alertController = this.f1418f;
        alertController.f1258b.setContentView(alertController.f1280z);
        Context context = alertController.f1257a;
        Window window = alertController.f1259c;
        View viewFindViewById2 = window.findViewById(studio.scillarium.ottnavigator.R.id.parentPanel);
        View viewFindViewById3 = viewFindViewById2.findViewById(studio.scillarium.ottnavigator.R.id.topPanel);
        View viewFindViewById4 = viewFindViewById2.findViewById(studio.scillarium.ottnavigator.R.id.contentPanel);
        View viewFindViewById5 = viewFindViewById2.findViewById(studio.scillarium.ottnavigator.R.id.buttonPanel);
        ViewGroup viewGroup = (ViewGroup) viewFindViewById2.findViewById(studio.scillarium.ottnavigator.R.id.customPanel);
        View view2 = alertController.f1263g;
        if (view2 == null) {
            view2 = null;
        }
        int i11 = 0;
        boolean z10 = view2 != null;
        if (!z10 || !AlertController.a(view2)) {
            window.setFlags(InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID, InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID);
        }
        if (z10) {
            FrameLayout frameLayout = (FrameLayout) window.findViewById(studio.scillarium.ottnavigator.R.id.custom);
            frameLayout.addView(view2, new ViewGroup.LayoutParams(-1, -1));
            if (alertController.f1264h) {
                frameLayout.setPadding(0, 0, 0, 0);
            }
            if (alertController.f1262f != null) {
                ((LinearLayout.LayoutParams) ((LinearLayoutCompat.a) viewGroup.getLayoutParams())).weight = 0.0f;
            }
        } else {
            viewGroup.setVisibility(8);
        }
        View viewFindViewById6 = viewGroup.findViewById(studio.scillarium.ottnavigator.R.id.topPanel);
        View viewFindViewById7 = viewGroup.findViewById(studio.scillarium.ottnavigator.R.id.contentPanel);
        View viewFindViewById8 = viewGroup.findViewById(studio.scillarium.ottnavigator.R.id.buttonPanel);
        ViewGroup viewGroupC = AlertController.c(viewFindViewById6, viewFindViewById3);
        ViewGroup viewGroupC2 = AlertController.c(viewFindViewById7, viewFindViewById4);
        ViewGroup viewGroupC3 = AlertController.c(viewFindViewById8, viewFindViewById5);
        NestedScrollView nestedScrollView = (NestedScrollView) window.findViewById(studio.scillarium.ottnavigator.R.id.scrollView);
        alertController.f1273r = nestedScrollView;
        nestedScrollView.setFocusable(false);
        alertController.f1273r.setNestedScrollingEnabled(false);
        TextView textView = (TextView) viewGroupC2.findViewById(R.id.message);
        alertController.f1276v = textView;
        if (textView != null) {
            String str = alertController.f1261e;
            if (str != null) {
                textView.setText(str);
            } else {
                textView.setVisibility(8);
                alertController.f1273r.removeView(alertController.f1276v);
                if (alertController.f1262f != null) {
                    ViewGroup viewGroup2 = (ViewGroup) alertController.f1273r.getParent();
                    int iIndexOfChild = viewGroup2.indexOfChild(alertController.f1273r);
                    viewGroup2.removeViewAt(iIndexOfChild);
                    viewGroup2.addView(alertController.f1262f, iIndexOfChild, new ViewGroup.LayoutParams(-1, -1));
                } else {
                    viewGroupC2.setVisibility(8);
                }
            }
        }
        Button button = (Button) viewGroupC3.findViewById(R.id.button1);
        alertController.f1265i = button;
        AlertController.a aVar = alertController.F;
        button.setOnClickListener(aVar);
        if (TextUtils.isEmpty(alertController.j)) {
            alertController.f1265i.setVisibility(8);
            i10 = 0;
        } else {
            alertController.f1265i.setText(alertController.j);
            alertController.f1265i.setVisibility(0);
            i10 = 1;
        }
        Button button2 = (Button) viewGroupC3.findViewById(R.id.button2);
        alertController.f1267l = button2;
        button2.setOnClickListener(aVar);
        if (TextUtils.isEmpty(alertController.f1268m)) {
            alertController.f1267l.setVisibility(8);
        } else {
            alertController.f1267l.setText(alertController.f1268m);
            alertController.f1267l.setVisibility(0);
            i10 |= 2;
        }
        Button button3 = (Button) viewGroupC3.findViewById(R.id.button3);
        alertController.f1270o = button3;
        button3.setOnClickListener(aVar);
        if (TextUtils.isEmpty(alertController.f1271p)) {
            alertController.f1270o.setVisibility(8);
        } else {
            alertController.f1270o.setText(alertController.f1271p);
            alertController.f1270o.setVisibility(0);
            i10 |= 4;
        }
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(studio.scillarium.ottnavigator.R.attr.alertDialogCenterButtons, typedValue, true);
        if (typedValue.data != 0) {
            if (i10 == 1) {
                Button button4 = alertController.f1265i;
                LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) button4.getLayoutParams();
                layoutParams.gravity = 1;
                layoutParams.weight = 0.5f;
                button4.setLayoutParams(layoutParams);
            } else if (i10 == 2) {
                Button button5 = alertController.f1267l;
                LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) button5.getLayoutParams();
                layoutParams2.gravity = 1;
                layoutParams2.weight = 0.5f;
                button5.setLayoutParams(layoutParams2);
            } else if (i10 == 4) {
                Button button6 = alertController.f1270o;
                LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) button6.getLayoutParams();
                layoutParams3.gravity = 1;
                layoutParams3.weight = 0.5f;
                button6.setLayoutParams(layoutParams3);
            }
        }
        if (i10 == 0) {
            viewGroupC3.setVisibility(8);
        }
        if (alertController.f1277w != null) {
            viewGroupC.addView(alertController.f1277w, 0, new ViewGroup.LayoutParams(-1, -2));
            window.findViewById(studio.scillarium.ottnavigator.R.id.title_template).setVisibility(8);
        } else {
            alertController.f1275t = (ImageView) window.findViewById(R.id.icon);
            if (TextUtils.isEmpty(alertController.f1260d) || !alertController.D) {
                window.findViewById(studio.scillarium.ottnavigator.R.id.title_template).setVisibility(8);
                alertController.f1275t.setVisibility(8);
                viewGroupC.setVisibility(8);
            } else {
                TextView textView2 = (TextView) window.findViewById(studio.scillarium.ottnavigator.R.id.alertTitle);
                alertController.u = textView2;
                textView2.setText(alertController.f1260d);
                Drawable drawable = alertController.f1274s;
                if (drawable != null) {
                    alertController.f1275t.setImageDrawable(drawable);
                } else {
                    alertController.u.setPadding(alertController.f1275t.getPaddingLeft(), alertController.f1275t.getPaddingTop(), alertController.f1275t.getPaddingRight(), alertController.f1275t.getPaddingBottom());
                    alertController.f1275t.setVisibility(8);
                }
            }
        }
        boolean z11 = viewGroup.getVisibility() != 8;
        int i12 = (viewGroupC == null || viewGroupC.getVisibility() == 8) ? 0 : 1;
        boolean z12 = viewGroupC3.getVisibility() != 8;
        if (!z12 && (viewFindViewById = viewGroupC2.findViewById(studio.scillarium.ottnavigator.R.id.textSpacerNoButtons)) != null) {
            viewFindViewById.setVisibility(0);
        }
        if (i12 != 0) {
            NestedScrollView nestedScrollView2 = alertController.f1273r;
            if (nestedScrollView2 != null) {
                nestedScrollView2.setClipToPadding(true);
            }
            View viewFindViewById9 = (alertController.f1261e == null && alertController.f1262f == null) ? null : viewGroupC.findViewById(studio.scillarium.ottnavigator.R.id.titleDividerNoCustom);
            if (viewFindViewById9 != null) {
                viewFindViewById9.setVisibility(0);
            }
        } else {
            View viewFindViewById10 = viewGroupC2.findViewById(studio.scillarium.ottnavigator.R.id.textSpacerNoTitle);
            if (viewFindViewById10 != null) {
                viewFindViewById10.setVisibility(0);
            }
        }
        AlertController.RecycleListView recycleListView = alertController.f1262f;
        if (recycleListView != null) {
            recycleListView.getClass();
            if (!z12 || i12 == 0) {
                recycleListView.setPadding(recycleListView.getPaddingLeft(), i12 != 0 ? recycleListView.getPaddingTop() : recycleListView.f1281a, recycleListView.getPaddingRight(), z12 ? recycleListView.getPaddingBottom() : recycleListView.f1282b);
            }
        }
        if (!z11) {
            View view3 = alertController.f1262f;
            if (view3 == null) {
                view3 = alertController.f1273r;
            }
            if (view3 != null) {
                int i13 = i12 | (z12 ? 2 : 0);
                View viewFindViewById11 = window.findViewById(studio.scillarium.ottnavigator.R.id.scrollIndicatorUp);
                View viewFindViewById12 = window.findViewById(studio.scillarium.ottnavigator.R.id.scrollIndicatorDown);
                int i14 = Build.VERSION.SDK_INT;
                if (i14 >= 23) {
                    WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                    if (i14 >= 23) {
                        i0.e.b(view3, i13, 3);
                    }
                    if (viewFindViewById11 != null) {
                        viewGroupC2.removeView(viewFindViewById11);
                    }
                    if (viewFindViewById12 != null) {
                        viewGroupC2.removeView(viewFindViewById12);
                    }
                } else {
                    if (viewFindViewById11 != null && (i13 & 1) == 0) {
                        viewGroupC2.removeView(viewFindViewById11);
                        viewFindViewById11 = null;
                    }
                    if (viewFindViewById12 == null || (i13 & 2) != 0) {
                        view = viewFindViewById12;
                    } else {
                        viewGroupC2.removeView(viewFindViewById12);
                        view = null;
                    }
                    if (viewFindViewById11 != null || view != null) {
                        if (alertController.f1261e != null) {
                            alertController.f1273r.setOnScrollChangeListener(new b(viewFindViewById11, view));
                            alertController.f1273r.post(new c(alertController, viewFindViewById11, view, i11));
                        } else {
                            AlertController.RecycleListView recycleListView2 = alertController.f1262f;
                            if (recycleListView2 != null) {
                                recycleListView2.setOnScrollListener(new d(viewFindViewById11, view));
                                alertController.f1262f.post(new e(alertController, viewFindViewById11, view));
                            } else {
                                if (viewFindViewById11 != null) {
                                    viewGroupC2.removeView(viewFindViewById11);
                                }
                                if (view != null) {
                                    viewGroupC2.removeView(view);
                                }
                            }
                        }
                    }
                }
            }
        }
        AlertController.RecycleListView recycleListView3 = alertController.f1262f;
        if (recycleListView3 == null || (listAdapter = alertController.f1278x) == null) {
            return;
        }
        recycleListView3.setAdapter(listAdapter);
        int i15 = alertController.f1279y;
        if (i15 > -1) {
            recycleListView3.setItemChecked(i15, true);
            recycleListView3.setSelection(i15);
        }
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i10, KeyEvent keyEvent) {
        NestedScrollView nestedScrollView = this.f1418f.f1273r;
        if (nestedScrollView == null || !nestedScrollView.c(keyEvent)) {
            return super.onKeyDown(i10, keyEvent);
        }
        return true;
    }

    @Override // android.app.Dialog, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i10, KeyEvent keyEvent) {
        NestedScrollView nestedScrollView = this.f1418f.f1273r;
        if (nestedScrollView == null || !nestedScrollView.c(keyEvent)) {
            return super.onKeyUp(i10, keyEvent);
        }
        return true;
    }

    @Override // androidx.appcompat.app.w, android.app.Dialog
    public final void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        AlertController alertController = this.f1418f;
        alertController.f1260d = charSequence;
        TextView textView = alertController.u;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }
}
