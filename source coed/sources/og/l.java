package og;

import ah.q0;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ComponentName;
import android.content.Intent;
import android.net.Uri;
import java.util.List;
import java.util.NoSuchElementException;
import kg.g3;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f30053a = new cc.n(new q0(14));

    public static final class a extends c {
        @Override // og.l.c
        public final boolean d(h hVar, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(38994008080384L, strArr);
            ah.a.f(39024072851456L, strArr);
            try {
                Intent intent = new Intent(ah.a.f(39049842655232L, strArr));
                intent.setDataAndTypeAndNormalize(iVar.f30059c, ah.a.f(39165806772224L, strArr));
                intent.addFlags(1);
                iVar.f30057a.startActivity(Intent.createChooser(intent, null));
                return true;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return false;
            }
        }
    }

    public static final class b extends c {
        @Override // og.l.c
        public final boolean d(h hVar, i iVar) {
            Activity activity = iVar.f30057a;
            String[] strArr = xa.k.f36809a;
            ah.a.f(102752797589504L, strArr);
            ah.a.f(102782862360576L, strArr);
            try {
                Intent intent = new Intent(ah.a.f(102808632164352L, strArr));
                intent.setDataAndTypeAndNormalize(iVar.f30059c, ah.a.f(102924596281344L, strArr));
                intent.addFlags(1);
                activity.startActivity(intent);
                return true;
            } catch (ActivityNotFoundException unused) {
                boolean z10 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device);
                ah.a.f(102963250987008L, strArr);
                m1.B(activity, string, null);
                return false;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return false;
            }
        }
    }

    public static class c {
        public static boolean b(Intent intent, i iVar) {
            try {
                iVar.f30057a.startActivityForResult(intent, 1004);
                return true;
            } catch (SecurityException unused) {
                if (intent.getComponent() == null) {
                    return true;
                }
                intent.setComponent(null);
                return b(intent, iVar);
            }
        }

        public Intent a(h hVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(102069897789440L, strArr);
            Intent intent = new Intent(ah.a.f(102099962560512L, strArr));
            String str = hVar.f30055b;
            if (ag.h0.E(str) != null) {
                intent.setPackage(str);
            }
            return intent;
        }

        public void c(Intent intent, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(102215926677504L, strArr);
            ah.a.f(102245991448576L, strArr);
            ah.a.f(102276056219648L, strArr);
        }

        public boolean d(h hVar, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(101717710471168L, strArr);
            ah.a.f(101747775242240L, strArr);
            try {
                Intent intentA = a(hVar);
                ah.a.f(101842264522752L, strArr);
                ah.a.f(101872329293824L, strArr);
                intentA.setDataAndTypeAndNormalize(iVar.f30059c, ah.a.f(101898099097600L, strArr));
                ah.a.f(101932458835968L, strArr);
                c(intentA, iVar);
                intentA.addFlags(1);
                return b(intentA, iVar);
            } catch (ActivityNotFoundException unused) {
                boolean z10 = m1.f35931a;
                Activity activity = iVar.f30057a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device);
                ah.a.f(101777840013312L, strArr);
                m1.B(activity, string, null);
                return false;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return false;
            }
        }
    }

    public static final class d extends c {
        @Override // og.l.c
        public final void c(Intent intent, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(102301826023424L, strArr);
            ah.a.f(102331890794496L, strArr);
            ah.a.f(102361955565568L, strArr);
            if (iVar.f30060d != null) {
                intent.putExtra(ah.a.f(102387725369344L, strArr), iVar.f30060d);
            }
            intent.putExtra(ah.a.f(102413495173120L, strArr), true);
            intent.putExtra(ah.a.f(102473624715264L, strArr), 6);
        }
    }

    public static final class e extends c {
        @Override // og.l.c
        public final void c(Intent intent, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(103942503530496L, strArr);
            ah.a.f(103972568301568L, strArr);
            ah.a.f(104002633072640L, strArr);
            if (iVar.f30060d != null) {
                intent.putExtra(ah.a.f(104028402876416L, strArr), iVar.f30060d);
            }
        }
    }

    public static final class f extends c {
        @Override // og.l.c
        public final Intent a(h hVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(104784317120512L, strArr);
            Intent intentA = super.a(hVar);
            intentA.setComponent(new ComponentName(hVar.f30055b, ah.a.f(104814381891584L, strArr)));
            return intentA;
        }

        @Override // og.l.c
        public final void c(Intent intent, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(105016245354496L, strArr);
            ah.a.f(105046310125568L, strArr);
            ah.a.f(105076374896640L, strArr);
            if (iVar.f30060d != null) {
                intent.putExtra(ah.a.f(105102144700416L, strArr), iVar.f30060d);
            }
        }
    }

    public static final class g extends c {
        @Override // og.l.c
        public final void c(Intent intent, i iVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(102525164322816L, strArr);
            ah.a.f(102555229093888L, strArr);
            ah.a.f(102585293864960L, strArr);
            if (iVar.f30060d != null) {
                intent.putExtra(ah.a.f(102611063668736L, strArr), iVar.f30060d);
            }
        }
    }

    public static final class h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f30054a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f30055b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final c f30056c;

        public h(String str, String str2, c cVar) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(102654013341696L, strArr);
            ah.a.f(102666898243584L, strArr);
            ah.a.f(102714142883840L, strArr);
            this.f30054a = str;
            this.f30055b = str2;
            this.f30056c = cVar;
        }
    }

    public static final class i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Activity f30057a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f30058b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Uri f30059c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f30060d;

        public i(Activity activity, boolean z10) {
            ah.a.f(39200166510592L, xa.k.f36809a);
            this.f30057a = activity;
            this.f30058b = z10;
        }

        public final void a(String str) {
            String strE = ag.h0.E(str);
            if (strE != null) {
                cc.n nVar = ag.g0.f588c;
                xa.k.a(39238821216256L);
                this.f30059c = Uri.parse(strE);
            }
        }
    }

    public static boolean a(i iVar, int i10) {
        ClipboardManager clipboardManager;
        Activity activity = iVar.f30057a;
        String[] strArr = xa.k.f36809a;
        ah.a.f(37735582662656L, strArr);
        if (iVar.f30059c != null) {
            boolean z10 = iVar.f30058b;
            cc.n nVar = f30053a;
            if (z10) {
                for (h hVar : (Iterable) nVar.getValue()) {
                    if (kotlin.jvm.internal.l.a(hVar.f30054a, ah.a.f(37761352466432L, strArr))) {
                        return hVar.f30056c.d(hVar, iVar);
                    }
                }
                throw new NoSuchElementException(ah.a.f(37795712204800L, strArr));
            }
            String strY = g3.I0.y(true);
            if (!kotlin.jvm.internal.l.a(strY, ah.a.f(38031935406080L, strArr))) {
                if (strY != null) {
                    for (h hVar2 : (List) nVar.getValue()) {
                        if (strY.equals(hVar2.f30054a) && hVar2.f30056c.d(hVar2, iVar)) {
                            String str = hVar2.f30054a;
                            String strF = i10 != 0 ? i10 != 1 ? ah.a.f(207339546214400L, strArr) : ah.a.f(207305186476032L, strArr) : ah.a.f(207283711639552L, strArr);
                            b0.a(ah.a.f(207365316018176L, strArr), ah.a.f(207438330462208L, strArr), str, ah.a.f(207468395233280L, strArr), ah.a.f(207511344906240L, strArr), ah.a.f(207541409677312L, strArr), strF);
                            b0.l(ah.a.f(207562884513792L, strArr).concat(strF));
                            return true;
                        }
                    }
                }
                h hVar3 = (h) dc.s.i0((List) nVar.getValue());
                return hVar3.f30056c.d(hVar3, iVar);
            }
            if (!studio.scillarium.ottnavigator.a.f33453f && (clipboardManager = (ClipboardManager) activity.getSystemService(ah.a.f(38053410242560L, strArr))) != null) {
                String strF2 = iVar.f30060d;
                if (strF2 == null) {
                    strF2 = ah.a.f(38096359915520L, strArr);
                }
                clipboardManager.setPrimaryClip(ClipData.newRawUri(strF2, iVar.f30059c));
                boolean z11 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.copied_clipboard);
                ah.a.f(38130719653888L, strArr);
                m1.B(activity, string, null);
            }
        }
        return false;
    }
}
