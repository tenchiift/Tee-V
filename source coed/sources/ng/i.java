package ng;

import ah.m2;
import cc.n;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import gh.k;
import java.util.Collection;
import java.util.HashSet;
import kotlin.jvm.internal.l;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class i extends c {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ah.c f29074i;
    public final Object j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public transient HashSet f29075k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final n f29076l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final n f29077m;

    public /* synthetic */ i(ah.c cVar, String str, int i10) {
        this(cVar, (i10 & 2) != 0 ? null : str, (Integer) null);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public i(ah.c cVar, String str, Integer num) {
        String strB = a0.a.b("vt-", cVar.name(), str == null ? "" : aw.ky.concat(str));
        switch (cVar.ordinal()) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_movies);
                break;
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_tv_series);
                break;
            case 2:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_tv_shows);
                break;
            case 3:
                break;
            case 4:
            case 5:
            case 6:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_categories);
                break;
            case 7:
            case 8:
            case 9:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_years);
                break;
            case 10:
            case 11:
            case 12:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_age);
                break;
            case 13:
            case 14:
            case 15:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_country);
                break;
            case 16:
            case 17:
            case 18:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted);
                break;
            case 19:
            case 20:
            case 21:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_favorite);
                break;
            case 22:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue);
                break;
            case 23:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                str = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels);
                break;
            default:
                throw new cc.h();
        }
        super(strB, str);
        this.f29074i = cVar;
        this.j = num;
        this.f29076l = new n(new k(this, 4));
        this.f29077m = new n(new m2(this, 6));
    }

    @Override // ng.c
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !i.class.equals(obj.getClass()) || !super.equals(obj)) {
            return false;
        }
        i iVar = (i) obj;
        return l.a(this.f29018b, iVar.f29018b) && this.f29074i == iVar.f29074i;
    }

    @Override // ng.c
    public final int hashCode() {
        return this.f29018b.hashCode() + (this.f29019c.hashCode() * 31);
    }

    @Override // ng.c
    public final int k() {
        int iOrdinal = this.f29074i.ordinal();
        if (iOrdinal == 0) {
            return 97;
        }
        if (iOrdinal == 1) {
            return 98;
        }
        if (iOrdinal == 2) {
            return 96;
        }
        if (iOrdinal != 22) {
            return iOrdinal != 23 ? 0 : 99;
        }
        return 100;
    }

    public final void q(Collection collection) {
        if (collection == null) {
            return;
        }
        if (this.f29075k == null) {
            this.f29075k = new HashSet();
        }
        this.f29075k.addAll(collection);
    }
}
