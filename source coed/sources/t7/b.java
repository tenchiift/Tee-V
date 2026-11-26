package t7;

import android.accounts.Account;
import com.google.android.gms.common.api.Scope;
import j$.util.DesugarCollections;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import javax.annotation.Nullable;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Nullable
    public final Account f34317a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Set<Scope> f34318b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Set<Scope> f34319c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f34320d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f34321e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final l8.a f34322f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Integer f34323g;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        @Nullable
        public Account f34324a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public v.b<Scope> f34325b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f34326c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public String f34327d;
    }

    public b(@Nullable Account account, Set set, String str, String str2) {
        this.f34317a = account;
        Set<Scope> setUnmodifiableSet = set == null ? Collections.EMPTY_SET : DesugarCollections.unmodifiableSet(set);
        this.f34318b = setUnmodifiableSet;
        Map map = Collections.EMPTY_MAP;
        this.f34320d = str;
        this.f34321e = str2;
        this.f34322f = l8.a.f27523b;
        HashSet hashSet = new HashSet(setUnmodifiableSet);
        Iterator it = map.values().iterator();
        while (it.hasNext()) {
            ((k) it.next()).getClass();
            hashSet.addAll(null);
        }
        this.f34319c = DesugarCollections.unmodifiableSet(hashSet);
    }
}
