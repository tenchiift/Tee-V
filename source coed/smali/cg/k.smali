###### Class cg.k (cg.k)
.class public final Lcg/k;
.super Ljava/lang/Object;


# static fields
.field public static a:Landroid/content/Context;

.field public static final b:Lcg/k$a;

.field public static final c:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static d:Ljava/lang/String;

.field public static volatile e:Leg/d;

.field public static final f:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcg/k$a;

    const/high16 v1, 0x400000

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lcg/k;->b:Lcg/k$a;

    new-instance v0, Lag/z;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    sput-object v0, Lcg/k;->c:Lag/z;

    new-instance v0, Lah/q2;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lah/q2;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lcg/k;->f:Lcc/n;

    return-void
.end method

.method public static a()Leg/d;
    .registers 2

    sget-object v0, Lcg/k;->e:Leg/d;

    if-nez v0, :cond_b

    sget-object v1, Lag/g0;->c:Lcc/n;

    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    :cond_b
    return-object v0
.end method

.method public static b(Lcg/l;Ljava/lang/String;)Lcg/w;
    .registers 7

    invoke-static {p0, p1}, Lcg/k;->e(Lcg/l;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_71

    iget-boolean p0, p0, Lcg/l;->c:Z

    const/4 v1, 0x0

    if-eqz p0, :cond_5c

    sget-object p0, Lcg/k;->f:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lwb/m;

    monitor-enter p0

    :try_start_1c
    iget-object v2, p0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwb/b;

    if-eqz v2, :cond_56

    invoke-virtual {v2}, Lwb/b;->a()B

    move-result v3

    const/4 v4, 0x7

    if-eq v3, v4, :cond_2e

    goto :goto_56

    :cond_2e
    check-cast v2, Lwb/a;

    iget-boolean v3, v2, Lwb/j;->e:Z

    if-eqz v3, :cond_4f

    iget-object v3, p0, Lwb/m;->d:Lxb/a;

    invoke-static {p0, v2, v3}, Lwb/o;->d(Lwb/m;Lwb/a;Lxb/a;)[B

    move-result-object v3

    if-eqz v3, :cond_49

    array-length v4, v3

    if-nez v4, :cond_40

    goto :goto_49

    :cond_40
    iput-object v3, v2, Lwb/j;->b:Ljava/lang/Object;

    const/4 v4, 0x0

    iput-boolean v4, v2, Lwb/j;->e:Z
    :try_end_45
    .catchall {:try_start_1c .. :try_end_45} :catchall_47

    monitor-exit p0

    goto :goto_58

    :catchall_47
    move-exception p1

    goto :goto_5a

    :cond_49
    :goto_49
    :try_start_49
    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_47

    monitor-exit p0

    :goto_4d
    move-object v3, v1

    goto :goto_58

    :cond_4f
    :try_start_4f
    iget-object v2, v2, Lwb/j;->b:Ljava/lang/Object;

    move-object v3, v2

    check-cast v3, [B
    :try_end_54
    .catchall {:try_start_4f .. :try_end_54} :catchall_47

    monitor-exit p0

    goto :goto_58

    :cond_56
    :goto_56
    monitor-exit p0

    goto :goto_4d

    :goto_58
    move-object p0, v3

    goto :goto_6d

    :goto_5a
    :try_start_5a
    monitor-exit p0
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_47

    throw p1

    :cond_5c
    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object p0

    if-eqz p0, :cond_6c

    invoke-static {p1}, Leg/d;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p0, v3, v2}, Leg/d;->g(ILjava/lang/String;)[B

    move-result-object p0

    goto :goto_6d

    :cond_6c
    move-object p0, v1

    :goto_6d
    if-nez p0, :cond_70

    return-object v1

    :cond_70
    move-object v1, p0

    :cond_71
    array-length p0, v1

    const v2, 0x66666

    if-ge p0, v2, :cond_7a

    invoke-virtual {v0, p1, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7a
    invoke-static {v1}, Lcg/w$a;->a([B)Lcg/w;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)[B
    .registers 5

    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_b

    return-object v1

    :cond_b
    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-static {p0}, Leg/d;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Leg/d;->g(ILjava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_26

    array-length v2, v1

    const v3, 0x66666

    if-ge v2, v3, :cond_25

    invoke-virtual {v0, p0, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-object v1

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method public static d(Lcg/z;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p0, p1}, Lcg/k;->f(Lcg/z;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcg/k;->c:Lag/z;

    invoke-virtual {p1, p0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_f

    return-object p1

    :cond_f
    sget-object p1, Lcg/k;->f:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/m;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "p/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lwb/m;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Lcg/l;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-boolean v0, p0, Lcg/l;->d:Z

    iget-object p0, p0, Lcg/l;->a:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_18

    :cond_7
    const-string v0, "<none>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_18

    :cond_10
    if-nez p1, :cond_15

    sget-object v0, Lcg/k;->d:Ljava/lang/String;

    goto :goto_16

    :cond_15
    move-object v0, p1

    :goto_16
    if-nez v0, :cond_19

    :goto_18
    return-object p0

    :cond_19
    if-nez p1, :cond_1d

    sget-object p1, Lcg/k;->d:Ljava/lang/String;

    :cond_1d
    const-string v0, "PS/"

    const-string v1, "/"

    invoke-static {v0, p1, v1, p0}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(Lcg/z;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-boolean v0, p0, Lcg/z;->j:Z

    iget-object p0, p0, Lcg/z;->a:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_18

    :cond_7
    const-string v0, "<none>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_18

    :cond_10
    if-nez p1, :cond_15

    sget-object v0, Lcg/k;->d:Ljava/lang/String;

    goto :goto_16

    :cond_15
    move-object v0, p1

    :goto_16
    if-nez v0, :cond_19

    :goto_18
    return-object p0

    :cond_19
    if-nez p1, :cond_1d

    sget-object p1, Lcg/k;->d:Ljava/lang/String;

    :cond_1d
    const-string v0, "PS/"

    const-string v1, "/"

    invoke-static {v0, p1, v1, p0}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    sget-object v0, Lcg/k;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/m;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "*/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lwb/m;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h(Lcg/l;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1}, Lcg/k;->e(Lcg/l;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean p0, p0, Lcg/l;->c:Z

    if-eqz p0, :cond_19

    sget-object p0, Lcg/k;->f:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lwb/m;

    invoke-virtual {p0, p1}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_19
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object p0

    if-eqz p0, :cond_31

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_31
    return-void

    :cond_32
    new-instance p0, Lah/u3;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static i(Lcg/l;Lcg/w;Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p1}, Lcg/w;->a()[B

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_36

    :cond_7
    invoke-static {p0, p2}, Lcg/k;->e(Lcg/l;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcg/k;->m(Ljava/lang/String;[B)V

    iget-boolean p0, p0, Lcg/l;->c:Z

    if-eqz p0, :cond_1e

    sget-object p0, Lcg/k;->f:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lwb/m;

    invoke-virtual {p0, p2, p1}, Lwb/m;->h(Ljava/lang/String;[B)V

    return-void

    :cond_1e
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object p0

    if-eqz p0, :cond_36

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_36
    :goto_36
    return-void

    :cond_37
    new-instance p0, Lah/m4;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p2, p1}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static j(Ljava/lang/String;[BLjava/lang/Long;)V
    .registers 5

    invoke-static {p0, p1}, Lcg/k;->m(Ljava/lang/String;[B)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0, p0, p1, p2}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_1a
    return-void

    :cond_1b
    new-instance v0, Lcg/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static k(Lcg/z;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-static {p0, p2}, Lcg/k;->f(Lcg/z;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p2, Lcg/k;->c:Lag/z;

    invoke-virtual {p2, p0, p1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string p2, "p/"

    sget-object v0, Lcg/k;->f:Lcc/n;

    if-eqz p1, :cond_25

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwb/m;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lwb/m;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_25
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/m;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public static l(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "*/"

    sget-object v1, Lcg/k;->f:Lcc/n;

    if-eqz p1, :cond_1c

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lwb/m;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, p1}, Lwb/m;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_1c
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwb/m;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lwb/m;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public static m(Ljava/lang/String;[B)V
    .registers 5

    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_b

    sget-object p0, Lcc/r;->a:Lcc/r;

    return-void

    :cond_b
    if-eqz p1, :cond_17

    array-length v1, p1

    const v2, 0x66666

    if-ge v1, v2, :cond_17

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_17
    invoke-virtual {v0, p0}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class cg.k.a (cg.k$a)
.class public final Lcg/k$a;
.super Landroid/util/LruCache;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "[B>;"
    }
.end annotation


# virtual methods
.method public final sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/lang/String;

    check-cast p2, [B

    array-length p1, p2

    return p1
.end method

###### Class cg.k.b (cg.k$b)
.class public final Lcg/k$b;
.super Ljava/lang/Object;

# interfaces
.implements Lxb/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final a([B)[B
    .registers 2

    invoke-static {p1}, Lcg/x;->a([B)[B

    move-result-object p1

    return-object p1
.end method

.method public final b(I)I
    .registers 2

    return p1
.end method

.method public final c(J)J
    .registers 3

    return-wide p1
.end method

.method public final d([B)[B
    .registers 2

    invoke-static {p1}, Lcg/x;->a([B)[B

    move-result-object p1

    return-object p1
.end method

.method public final e(I)I
    .registers 2

    return p1
.end method

.method public final f(J)J
    .registers 3

    return-wide p1
.end method
