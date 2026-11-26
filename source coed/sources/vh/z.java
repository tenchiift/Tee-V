package vh;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.os.LocaleList;
import java.util.Arrays;
import java.util.Locale;
import kg.g3;
import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f36031a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static String f36032b;

    public static Context a(Context context, String str, boolean z10) {
        Locale locale = new Locale(str);
        f36032b = null;
        f36031a = null;
        Locale.setDefault(locale);
        Resources resources = context.getResources();
        Configuration configuration = resources.getConfiguration();
        if (Build.VERSION.SDK_INT >= 24) {
            LocaleList localeList = new LocaleList(locale);
            LocaleList.setDefault(localeList);
            configuration.setLocales(localeList);
            resources.updateConfiguration(configuration, resources.getDisplayMetrics());
        } else {
            configuration.locale = locale;
        }
        resources.updateConfiguration(configuration, resources.getDisplayMetrics());
        if (z10 && (context instanceof Activity)) {
            try {
                Resources resources2 = ((Activity) context).getBaseContext().getResources();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                for (Resources resources3 : Arrays.asList(resources2, studio.scillarium.ottnavigator.b.a.a().getResources(), studio.scillarium.ottnavigator.b.a.a().getBaseContext().getResources())) {
                    resources3.updateConfiguration(configuration, resources3.getDisplayMetrics());
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
        Context contextCreateConfigurationContext = Build.VERSION.SDK_INT >= 24 ? context.createConfigurationContext(configuration) : context;
        if ((context instanceof Activity) && z10) {
            ((Activity) context).finish();
            Intent intent = new Intent(contextCreateConfigurationContext, (Class<?>) MainActivity.class);
            intent.addFlags(335577088);
            contextCreateConfigurationContext.startActivity(intent);
        }
        return contextCreateConfigurationContext;
    }

    public static String b(Context context) {
        String str = f36032b;
        if (str != null) {
            return str;
        }
        if (context == null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            context = studio.scillarium.ottnavigator.b.a.a();
        }
        SharedPreferences sharedPreferencesA = s1.a.a(context);
        String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
        if (language == null) {
            language = Locale.getDefault().getLanguage();
        }
        String strE = ag.h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
        if (strE != null) {
            language = strE;
        }
        f36032b = language;
        return language;
    }

    public static boolean c() {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String strB = b(studio.scillarium.ottnavigator.b.a.a());
        return kotlin.jvm.internal.l.a(strB, "ru") || kotlin.jvm.internal.l.a(strB, "uk") || kotlin.jvm.internal.l.a(strB, "be");
    }
}
