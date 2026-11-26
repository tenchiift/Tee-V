package p0;

import android.os.LocaleList;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class i implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LocaleList f30763a;

    public i(Object obj) {
        this.f30763a = (LocaleList) obj;
    }

    @Override // p0.h
    public final String a() {
        return this.f30763a.toLanguageTags();
    }

    public final boolean equals(Object obj) {
        return this.f30763a.equals(((h) obj).getLocaleList());
    }

    @Override // p0.h
    public final Locale get(int i10) {
        return this.f30763a.get(i10);
    }

    @Override // p0.h
    public final Object getLocaleList() {
        return this.f30763a;
    }

    public final int hashCode() {
        return this.f30763a.hashCode();
    }

    @Override // p0.h
    public final boolean isEmpty() {
        return this.f30763a.isEmpty();
    }

    @Override // p0.h
    public final int size() {
        return this.f30763a.size();
    }

    public final String toString() {
        return this.f30763a.toString();
    }
}
