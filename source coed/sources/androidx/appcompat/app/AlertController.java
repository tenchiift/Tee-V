package androidx.appcompat.app;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Message;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewStub;
import android.view.Window;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.core.widget.NestedScrollView;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class AlertController {
    public final int A;
    public final int B;
    public final int C;
    public final boolean D;
    public final c E;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1257a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f1258b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Window f1259c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public CharSequence f1260d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f1261e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public RecycleListView f1262f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public View f1263g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Button f1265i;
    public CharSequence j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Message f1266k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Button f1267l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f1268m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Message f1269n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Button f1270o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f1271p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Message f1272q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public NestedScrollView f1273r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Drawable f1274s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public ImageView f1275t;
    public TextView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public TextView f1276v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public View f1277w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public ListAdapter f1278x;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f1280z;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1264h = false;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f1279y = -1;
    public final a F = new a();

    public static class RecycleListView extends ListView {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f1281a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f1282b;

        public RecycleListView(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24175t);
            this.f1282b = typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, -1);
            this.f1281a = typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, -1);
        }
    }

    public class a implements View.OnClickListener {
        public a() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            Message messageObtain;
            Message message;
            Message message2;
            Message message3;
            AlertController alertController = AlertController.this;
            if (view == alertController.f1265i && (message3 = alertController.f1266k) != null) {
                messageObtain = Message.obtain(message3);
            } else if (view != alertController.f1267l || (message2 = alertController.f1269n) == null) {
                messageObtain = (view != alertController.f1270o || (message = alertController.f1272q) == null) ? null : Message.obtain(message);
            } else {
                messageObtain = Message.obtain(message2);
            }
            if (messageObtain != null) {
                messageObtain.sendToTarget();
            }
            alertController.E.obtainMessage(1, alertController.f1258b).sendToTarget();
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ContextThemeWrapper f1284a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final LayoutInflater f1285b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Drawable f1286c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public CharSequence f1287d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public View f1288e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f1289f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public CharSequence f1290g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public DialogInterface.OnClickListener f1291h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public CharSequence f1292i;
        public DialogInterface.OnClickListener j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public androidx.appcompat.view.menu.i f1293k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Object f1294l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public DialogInterface.OnClickListener f1295m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public View f1296n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public boolean f1297o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f1298p = -1;

        public b(ContextThemeWrapper contextThemeWrapper) {
            this.f1284a = contextThemeWrapper;
            this.f1285b = (LayoutInflater) contextThemeWrapper.getSystemService("layout_inflater");
        }
    }

    public static final class c extends Handler {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public WeakReference<DialogInterface> f1299a;

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            int i10 = message.what;
            if (i10 == -3 || i10 == -2 || i10 == -1) {
                ((DialogInterface.OnClickListener) message.obj).onClick(this.f1299a.get(), message.what);
            } else {
                if (i10 != 1) {
                    return;
                }
                ((DialogInterface) message.obj).dismiss();
            }
        }
    }

    public static class d extends ArrayAdapter<CharSequence> {
        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public final long getItemId(int i10) {
            return i10;
        }

        @Override // android.widget.BaseAdapter, android.widget.Adapter
        public final boolean hasStableIds() {
            return true;
        }
    }

    public AlertController(Context context, g gVar, Window window) {
        this.f1257a = context;
        this.f1258b = gVar;
        this.f1259c = window;
        c cVar = new c();
        cVar.f1299a = new WeakReference<>(gVar);
        this.E = cVar;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, i.a.f24161e, R.attr.alertDialogStyle, 0);
        this.f1280z = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        typedArrayObtainStyledAttributes.getResourceId(2, 0);
        this.A = typedArrayObtainStyledAttributes.getResourceId(4, 0);
        typedArrayObtainStyledAttributes.getResourceId(5, 0);
        this.B = typedArrayObtainStyledAttributes.getResourceId(7, 0);
        this.C = typedArrayObtainStyledAttributes.getResourceId(3, 0);
        this.D = typedArrayObtainStyledAttributes.getBoolean(6, true);
        typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        gVar.c().m(1);
    }

    public static boolean a(View view) {
        if (view.onCheckIsTextEditor()) {
            return true;
        }
        if (!(view instanceof ViewGroup)) {
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        while (childCount > 0) {
            childCount--;
            if (a(viewGroup.getChildAt(childCount))) {
                return true;
            }
        }
        return false;
    }

    public static void b(View view, View view2, View view3) {
        if (view2 != null) {
            view2.setVisibility(view.canScrollVertically(-1) ? 0 : 4);
        }
        if (view3 != null) {
            view3.setVisibility(view.canScrollVertically(1) ? 0 : 4);
        }
    }

    public static ViewGroup c(View view, View view2) {
        if (view == null) {
            if (view2 instanceof ViewStub) {
                view2 = ((ViewStub) view2).inflate();
            }
            return (ViewGroup) view2;
        }
        if (view2 != null) {
            ViewParent parent = view2.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(view2);
            }
        }
        if (view instanceof ViewStub) {
            view = ((ViewStub) view).inflate();
        }
        return (ViewGroup) view;
    }

    public final void d(int i10, CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
        Message messageObtainMessage = onClickListener != null ? this.E.obtainMessage(i10, onClickListener) : null;
        if (i10 == -3) {
            this.f1271p = charSequence;
            this.f1272q = messageObtainMessage;
        } else if (i10 == -2) {
            this.f1268m = charSequence;
            this.f1269n = messageObtainMessage;
        } else {
            if (i10 != -1) {
                throw new IllegalArgumentException("Button does not exist");
            }
            this.j = charSequence;
            this.f1266k = messageObtainMessage;
        }
    }
}
