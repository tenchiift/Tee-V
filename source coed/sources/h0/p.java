package h0;

import android.app.Notification;
import android.app.PendingIntent;
import android.app.Person;
import android.app.RemoteInput;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.Bundle;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import androidx.core.graphics.drawable.IconCompat;
import com.huawei.openalliance.ad.constant.w;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Notification.Builder f23651a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f23652b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Bundle f23653c;

    public static class a {
        public static Notification.Action.Builder a(Icon icon, CharSequence charSequence, PendingIntent pendingIntent) {
            return new Notification.Action.Builder(icon, charSequence, pendingIntent);
        }

        public static void b(Notification.Builder builder, Icon icon) {
            builder.setLargeIcon(icon);
        }
    }

    public static class b {
        public static void a(Notification.Action.Builder builder, boolean z10) {
            builder.setAllowGeneratedReplies(z10);
        }

        public static void b(Notification.Builder builder) {
            builder.setRemoteInputHistory(null);
        }
    }

    public static class c {
        public static Notification.Builder a(Context context, String str) {
            return new Notification.Builder(context, str);
        }

        public static void b(Notification.Builder builder, int i10) {
            builder.setBadgeIconType(i10);
        }

        public static void c(Notification.Builder builder, boolean z10) {
            builder.setColorized(z10);
        }

        public static void d(Notification.Builder builder) {
            builder.setGroupAlertBehavior(0);
        }

        public static void e(Notification.Builder builder) {
            builder.setSettingsText(null);
        }

        public static void f(Notification.Builder builder) {
            builder.setShortcutId(null);
        }

        public static void g(Notification.Builder builder) {
            builder.setTimeoutAfter(0L);
        }
    }

    public static class d {
        public static void a(Notification.Builder builder, Person person) {
            builder.addPerson(person);
        }

        public static void b(Notification.Action.Builder builder) {
            builder.setSemanticAction(0);
        }
    }

    public static class e {
        public static void a(Notification.Builder builder, boolean z10) {
            builder.setAllowSystemGeneratedContextualActions(z10);
        }

        public static void b(Notification.Builder builder) {
            builder.setBubbleMetadata(null);
        }

        public static void c(Notification.Action.Builder builder) {
            builder.setContextual(false);
        }
    }

    public static class f {
        public static void a(Notification.Action.Builder builder) {
            builder.setAuthenticationRequired(false);
        }
    }

    public static final class g {
        public static void a(Notification.Builder builder) {
            builder.setShortCriticalText(null);
        }
    }

    /* JADX WARN: Code duplicated, block: B:132:0x03fa  */
    /* JADX WARN: Code duplicated, block: B:26:0x00cb  */
    public p(m mVar) {
        Bundle[] bundleArr;
        int i10;
        ArrayList<String> arrayList;
        Bitmap bitmapA;
        new ArrayList();
        this.f23653c = new Bundle();
        this.f23652b = mVar;
        Context context = mVar.f23629a;
        ArrayList<String> arrayList2 = mVar.f23649w;
        ArrayList<t> arrayList3 = mVar.f23631c;
        ArrayList<k> arrayList4 = mVar.f23632d;
        int i11 = Build.VERSION.SDK_INT;
        if (i11 >= 26) {
            this.f23651a = c.a(context, mVar.f23646s);
        } else {
            this.f23651a = new Notification.Builder(context);
        }
        Notification notification = mVar.f23648v;
        Resources resources = null;
        this.f23651a.setWhen(notification.when).setSmallIcon(notification.icon, notification.iconLevel).setContent(notification.contentView).setTicker(notification.tickerText, null).setVibrate(notification.vibrate).setLights(notification.ledARGB, notification.ledOnMS, notification.ledOffMS).setOngoing((notification.flags & 2) != 0).setOnlyAlertOnce((notification.flags & 8) != 0).setAutoCancel((notification.flags & 16) != 0).setDefaults(notification.defaults).setContentTitle(mVar.f23633e).setContentText(mVar.f23634f).setContentInfo(null).setContentIntent(mVar.f23635g).setDeleteIntent(notification.deleteIntent).setFullScreenIntent(null, (notification.flags & 128) != 0).setNumber(0).setProgress(0, 0, false);
        if (i11 < 23) {
            Notification.Builder builder = this.f23651a;
            IconCompat iconCompat = mVar.f23636h;
            if (iconCompat != null) {
                int i12 = iconCompat.f2573a;
                if (i12 == -1 && i11 >= 23) {
                    Object obj = iconCompat.f2574b;
                    if (obj instanceof Bitmap) {
                        bitmapA = (Bitmap) obj;
                    } else {
                        bitmapA = null;
                    }
                } else if (i12 == 1) {
                    bitmapA = (Bitmap) iconCompat.f2574b;
                } else {
                    if (i12 != 5) {
                        throw new IllegalStateException("called getBitmap() on " + iconCompat);
                    }
                    bitmapA = IconCompat.a((Bitmap) iconCompat.f2574b, true);
                }
            } else {
                bitmapA = null;
            }
            builder.setLargeIcon(bitmapA);
        } else {
            Notification.Builder builder2 = this.f23651a;
            IconCompat iconCompat2 = mVar.f23636h;
            a.b(builder2, iconCompat2 == null ? null : iconCompat2.e(context));
        }
        this.f23651a.setSubText(mVar.f23640m).setUsesChronometer(mVar.f23638k).setPriority(mVar.f23637i);
        o oVar = mVar.f23639l;
        if (oVar instanceof n) {
            n nVar = (n) oVar;
            int iB = j0.a.b(R.color.call_notification_decline_color, nVar.f23650a.f23629a);
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
            spannableStringBuilder.append((CharSequence) nVar.f23650a.f23629a.getResources().getString(R.string.call_notification_hang_up_action));
            spannableStringBuilder.setSpan(new ForegroundColorSpan(iB), 0, spannableStringBuilder.length(), 18);
            Context context2 = nVar.f23650a.f23629a;
            PorterDuff.Mode mode = IconCompat.f2572k;
            context2.getClass();
            k kVarA = new k.a(IconCompat.b(context2.getResources(), context2.getPackageName(), R.drawable.ic_call_decline), spannableStringBuilder, null, new Bundle()).a();
            kVarA.f23613a.putBoolean("key_action_priority", true);
            ArrayList arrayList5 = new ArrayList(3);
            arrayList5.add(kVarA);
            ArrayList<k> arrayList6 = nVar.f23650a.f23630b;
            if (arrayList6 != null) {
                int size = arrayList6.size();
                int i13 = 0;
                while (i13 < size) {
                    k kVar = arrayList6.get(i13);
                    i13++;
                    k kVar2 = kVar;
                    kVar2.getClass();
                    if (!kVar2.f23613a.getBoolean("key_action_priority")) {
                        arrayList5.add(kVar2);
                    }
                }
            }
            int size2 = arrayList5.size();
            int i14 = 0;
            while (i14 < size2) {
                Object obj2 = arrayList5.get(i14);
                i14++;
                a((k) obj2);
            }
        } else {
            ArrayList<k> arrayList7 = mVar.f23630b;
            int size3 = arrayList7.size();
            int i15 = 0;
            while (i15 < size3) {
                k kVar3 = arrayList7.get(i15);
                i15++;
                a(kVar3);
            }
        }
        Bundle bundle = mVar.f23644q;
        if (bundle != null) {
            this.f23653c.putAll(bundle);
        }
        int i16 = Build.VERSION.SDK_INT;
        this.f23651a.setShowWhen(mVar.j);
        this.f23651a.setLocalOnly(mVar.f23641n);
        this.f23651a.setGroup(null);
        this.f23651a.setSortKey(null);
        this.f23651a.setGroupSummary(false);
        this.f23651a.setCategory(null);
        this.f23651a.setColor(0);
        this.f23651a.setVisibility(mVar.f23645r);
        this.f23651a.setPublicVersion(null);
        this.f23651a.setSound(notification.sound, notification.audioAttributes);
        String str = "";
        if (i16 < 28) {
            if (arrayList3 == null) {
                arrayList = null;
            } else {
                arrayList = new ArrayList<>(arrayList3.size());
                int size4 = arrayList3.size();
                int i17 = 0;
                while (i17 < size4) {
                    t tVar = arrayList3.get(i17);
                    i17++;
                    tVar.getClass();
                    arrayList.add("");
                }
            }
            if (arrayList != null) {
                if (arrayList2 == null) {
                    arrayList2 = arrayList;
                } else {
                    v.b bVar = new v.b(arrayList2.size() + arrayList.size());
                    bVar.addAll(arrayList);
                    bVar.addAll(arrayList2);
                    arrayList2 = new ArrayList<>(bVar);
                }
            }
        }
        if (arrayList2 != null && !arrayList2.isEmpty()) {
            int size5 = arrayList2.size();
            int i18 = 0;
            while (i18 < size5) {
                String str2 = arrayList2.get(i18);
                i18++;
                this.f23651a.addPerson(str2);
            }
        }
        if (arrayList4.size() > 0) {
            if (mVar.f23644q == null) {
                mVar.f23644q = new Bundle();
            }
            Bundle bundle2 = mVar.f23644q.getBundle("android.car.EXTENSIONS");
            bundle2 = bundle2 == null ? new Bundle() : bundle2;
            Bundle bundle3 = new Bundle(bundle2);
            Bundle bundle4 = new Bundle();
            int i19 = 0;
            while (i19 < arrayList4.size()) {
                String string = Integer.toString(i19);
                k kVar4 = arrayList4.get(i19);
                Bundle bundle5 = new Bundle();
                if (kVar4.f23614b == null && (i10 = kVar4.f23618f) != 0) {
                    kVar4.f23614b = IconCompat.b(resources, str, i10);
                }
                IconCompat iconCompat3 = kVar4.f23614b;
                Bundle bundle6 = kVar4.f23613a;
                bundle5.putInt("icon", iconCompat3 != null ? iconCompat3.c() : 0);
                bundle5.putCharSequence(w.ck, kVar4.f23619g);
                bundle5.putParcelable("actionIntent", kVar4.f23620h);
                Bundle bundle7 = bundle6 != null ? new Bundle(bundle6) : new Bundle();
                bundle7.putBoolean("android.support.allowGeneratedReplies", kVar4.f23616d);
                bundle5.putBundle("extras", bundle7);
                v[] vVarArr = kVar4.f23615c;
                if (vVarArr == null) {
                    bundleArr = null;
                } else {
                    bundleArr = new Bundle[vVarArr.length];
                    int i20 = 0;
                    while (i20 < vVarArr.length) {
                        v vVar = vVarArr[i20];
                        int i21 = i20;
                        Bundle bundle8 = new Bundle();
                        vVar.getClass();
                        bundle8.putString("resultKey", null);
                        bundle8.putCharSequence("label", null);
                        bundle8.putCharSequenceArray("choices", null);
                        bundle8.putBoolean("allowFreeFormInput", false);
                        bundle8.putBundle("extras", null);
                        bundleArr[i21] = bundle8;
                        i20 = i21 + 1;
                        vVarArr = vVarArr;
                        i19 = i19;
                    }
                }
                int i22 = i19;
                bundle5.putParcelableArray("remoteInputs", bundleArr);
                bundle5.putBoolean("showsUserInterface", kVar4.f23617e);
                bundle5.putInt("semanticAction", 0);
                bundle4.putBundle(string, bundle5);
                i19 = i22 + 1;
                arrayList4 = arrayList4;
                str = str;
                resources = null;
            }
            bundle2.putBundle("invisible_actions", bundle4);
            bundle3.putBundle("invisible_actions", bundle4);
            if (mVar.f23644q == null) {
                mVar.f23644q = new Bundle();
            }
            mVar.f23644q.putBundle("android.car.EXTENSIONS", bundle2);
            this.f23653c.putBundle("android.car.EXTENSIONS", bundle3);
        }
        int i23 = Build.VERSION.SDK_INT;
        if (i23 >= 24) {
            this.f23651a.setExtras(mVar.f23644q);
            b.b(this.f23651a);
        }
        if (i23 >= 26) {
            c.b(this.f23651a, mVar.f23647t);
            c.e(this.f23651a);
            c.f(this.f23651a);
            c.g(this.f23651a);
            c.d(this.f23651a);
            if (mVar.f23643p) {
                c.c(this.f23651a, mVar.f23642o);
            }
            if (!TextUtils.isEmpty(mVar.f23646s)) {
                this.f23651a.setSound(null).setDefaults(0).setLights(0, 0, 0).setVibrate(null);
            }
        }
        if (i23 >= 28) {
            int size6 = arrayList3.size();
            int i24 = 0;
            while (i24 < size6) {
                t tVar2 = arrayList3.get(i24);
                i24++;
                t tVar3 = tVar2;
                Notification.Builder builder3 = this.f23651a;
                tVar3.getClass();
                d.a(builder3, t.a.a(tVar3));
            }
        }
        int i25 = Build.VERSION.SDK_INT;
        if (i25 >= 29) {
            e.a(this.f23651a, mVar.u);
            e.b(this.f23651a);
        }
        if (i25 >= 36) {
            g.a(this.f23651a);
        }
    }

    public final void a(k kVar) {
        int i10;
        int i11 = Build.VERSION.SDK_INT;
        if (kVar.f23614b == null && (i10 = kVar.f23618f) != 0) {
            kVar.f23614b = IconCompat.b(null, "", i10);
        }
        IconCompat iconCompat = kVar.f23614b;
        boolean z10 = kVar.f23616d;
        Bundle bundle = kVar.f23613a;
        PendingIntent pendingIntent = kVar.f23620h;
        CharSequence charSequence = kVar.f23619g;
        Notification.Action.Builder builderA = i11 >= 23 ? a.a(iconCompat != null ? iconCompat.e(null) : null, charSequence, pendingIntent) : new Notification.Action.Builder(iconCompat != null ? iconCompat.c() : 0, charSequence, pendingIntent);
        v[] vVarArr = kVar.f23615c;
        if (vVarArr != null) {
            RemoteInput[] remoteInputArr = new RemoteInput[vVarArr.length];
            for (int i12 = 0; i12 < vVarArr.length; i12++) {
                vVarArr[i12].getClass();
                RemoteInput.Builder builderAddExtras = new RemoteInput.Builder(null).setLabel(null).setChoices(null).setAllowFreeFormInput(false).addExtras(null);
                if (Build.VERSION.SDK_INT >= 29) {
                    v.a.a(builderAddExtras);
                }
                remoteInputArr[i12] = builderAddExtras.build();
            }
            for (RemoteInput remoteInput : remoteInputArr) {
                builderA.addRemoteInput(remoteInput);
            }
        }
        Bundle bundle2 = bundle != null ? new Bundle(bundle) : new Bundle();
        bundle2.putBoolean("android.support.allowGeneratedReplies", z10);
        int i13 = Build.VERSION.SDK_INT;
        if (i13 >= 24) {
            b.a(builderA, z10);
        }
        bundle2.putInt("android.support.action.semanticAction", 0);
        if (i13 >= 28) {
            d.b(builderA);
        }
        if (i13 >= 29) {
            e.c(builderA);
        }
        if (i13 >= 31) {
            f.a(builderA);
        }
        bundle2.putBoolean("android.support.action.showsUserInterface", kVar.f23617e);
        builderA.addExtras(bundle2);
        this.f23651a.addAction(builderA.build());
    }
}
