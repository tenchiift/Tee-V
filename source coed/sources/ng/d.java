package ng;

import ah.s;
import cc.n;
import com.huawei.openalliance.ad.ppskit.am;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import vh.z;
import xc.l;

/* JADX INFO: loaded from: classes4.dex */
public enum d {
    GENERIC(og.i.Generic, "Общие", "Generic", new String[]{"Базовые"}, 16),
    FOREIGN(og.i.Foreign, "Зарубежные", "Foreign", null, 24),
    EDUCATIONAL(og.i.Information, "Познавательные", "Educational", new String[]{"Мужские", "Мода", "Познавательный", "Документальные"}, 16),
    MOVIES(og.i.Movies, "Кино", "Movies", new String[]{"Фильм"}, 16),
    SPORTS(og.i.Sports, "Спорт", "Sports", null, 24),
    CHILDREN(og.i.Children, "Детские", "Kids", new String[]{"Детский", "Муль"}, 16),
    MUSIC(og.i.Music, "Музыкальные", "Music", new String[]{"Музыка"}, 16),
    NEWS(og.i.News, "Новостные", "News", new String[]{"Новости"}, 16),
    ADULT(og.i.Adult, "Для взрослых", "Adult", null, 24),
    /* JADX INFO: Fake field, exist only in values array */
    ALL(og.i.All, "Все каналы", "All channels", null, 8),
    GAMES(og.i.Games, "Игры", "Games", null, 24),
    RADIO(og.i.Radio, "Радио", "Radio", null, 24);


    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f29025f = new a();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final n f29026g = new n(new s(13));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final og.i f29038a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f29039b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f29040c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String[] f29041d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f29042e;

    public static final class a {
        /* JADX WARN: Code duplicated, block: B:105:0x0151 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:108:0x0151 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:61:0x00f8  */
        /* JADX WARN: Code duplicated, block: B:63:0x0107  */
        /* JADX WARN: Code duplicated, block: B:64:0x0109  */
        /* JADX WARN: Code duplicated, block: B:66:0x0113  */
        /* JADX WARN: Code duplicated, block: B:70:0x0125  */
        /* JADX WARN: Code duplicated, block: B:73:0x012e  */
        public static d a(String str, d dVar) {
            Object obj;
            Object next;
            String strD0;
            Character chValueOf;
            char cCharValue;
            boolean zC = z.c();
            Iterator it = ((List) d.f29026g.getValue()).iterator();
            while (true) {
                obj = null;
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                d dVar2 = (d) next;
                String str2 = dVar2.f29040c;
                String str3 = dVar2.f29039b;
                if (l.w(str, str2, true) || ((zC && l.w(str, str3, true)) || l.q(str, dVar2.f29040c, true) || (zC && l.q(str, str3, true)))) {
                    break;
                }
            }
            d dVar3 = (d) next;
            if (dVar3 != null) {
                return dVar3;
            }
            loop1: for (Object obj2 : (List) d.f29026g.getValue()) {
                d dVar4 = (d) obj2;
                String[] strArr = dVar4.f29041d;
                int length = strArr.length;
                int i10 = 0;
                while (true) {
                    if (i10 < length) {
                        String str4 = strArr[i10];
                        if (!l.w(str, str4, true) && !l.q(str, str4, true)) {
                            i10++;
                        }
                    } else if (dVar4 == d.ADULT) {
                        a aVar = d.f29025f;
                        String lowerCase = str.length() == 0 ? str : str.toLowerCase(Locale.getDefault());
                        aVar.getClass();
                        if (!xc.n.y(lowerCase, "adult", false) && !xc.n.y(lowerCase, "xxx", false) && !xc.n.y(lowerCase, "private", false)) {
                            if (xc.n.y(lowerCase, am.f13902q, false)) {
                                uc.c cVar = new uc.c('0', '9');
                                String strI0 = xc.n.i0(lowerCase, am.f13902q);
                                Character chValueOf2 = strI0.length() == 0 ? null : Character.valueOf(strI0.charAt(strI0.length() - 1));
                                if (chValueOf2 != null) {
                                    char cCharValue2 = chValueOf2.charValue();
                                    if (kotlin.jvm.internal.l.b(48, cCharValue2) > 0 || kotlin.jvm.internal.l.b(cCharValue2, cVar.f34750b) > 0) {
                                        uc.c cVar2 = new uc.c('0', '9');
                                        strD0 = xc.n.d0(lowerCase, am.f13902q);
                                        if (strD0.length() == 0) {
                                            chValueOf = null;
                                        } else {
                                            chValueOf = Character.valueOf(strD0.charAt(0));
                                        }
                                        if (chValueOf != null) {
                                            cCharValue = chValueOf.charValue();
                                            if (kotlin.jvm.internal.l.b(48, cCharValue) > 0 && kotlin.jvm.internal.l.b(cCharValue, cVar2.f34750b) <= 0) {
                                                if (xc.n.y(lowerCase, "erotic", false) && !xc.n.y(lowerCase, "erótico", false) && !xc.n.y(lowerCase, "клубни", false) && !xc.n.y(lowerCase, "взросл", false) && !xc.n.y(lowerCase, "эроти", false)) {
                                                }
                                            }
                                        }
                                    } else if (xc.n.y(lowerCase, "erotic", false)) {
                                    }
                                } else {
                                    uc.c cVar3 = new uc.c('0', '9');
                                    strD0 = xc.n.d0(lowerCase, am.f13902q);
                                    if (strD0.length() == 0) {
                                        chValueOf = null;
                                    } else {
                                        chValueOf = Character.valueOf(strD0.charAt(0));
                                    }
                                    if (chValueOf != null) {
                                        cCharValue = chValueOf.charValue();
                                        if (kotlin.jvm.internal.l.b(48, cCharValue) > 0) {
                                        }
                                    }
                                }
                            } else if (xc.n.y(lowerCase, "erotic", false)) {
                            }
                        }
                    }
                    obj = obj2;
                    break loop1;
                }
            }
            d dVar5 = (d) obj;
            return dVar5 == null ? dVar : dVar5;
        }

        public static /* synthetic */ d b(a aVar, String str) {
            aVar.getClass();
            return a(str, null);
        }
    }

    d() {
        throw null;
    }

    d(og.i iVar, String str, String str2, String[] strArr, int i10) {
        strArr = (i10 & 8) != 0 ? new String[0] : strArr;
        boolean z10 = (i10 & 16) == 0;
        this.f29038a = iVar;
        this.f29039b = str;
        this.f29040c = str2;
        this.f29041d = strArr;
        this.f29042e = z10;
    }
}
