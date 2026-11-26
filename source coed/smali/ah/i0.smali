###### Class ah.i0 (ah.i0)
.class public final Lah/i0;
.super Lah/p;


# instance fields
.field public b:Lah/i0$a;

.field public c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public d:Z

.field public e:J

.field public final f:Lnh/f;

.field public g:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lah/p;-><init>()V

    new-instance v0, Lah/i0$a;

    invoke-direct {v0}, Lah/i0$a;-><init>()V

    iput-object v0, p0, Lah/i0;->b:Lah/i0$a;

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Lah/i0;->c:Ljava/util/List;

    new-instance v0, Lnh/f;

    invoke-direct {v0}, Lnh/f;-><init>()V

    iput-object v0, p0, Lah/i0;->f:Lnh/f;

    return-void
.end method

.method public static final f(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    move-object v0, p1

    goto :goto_16

    :cond_e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_16
    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public static g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;
    .registers 9

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    const/4 v0, 0x2

    and-int/2addr p3, v0

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_90

    sget-object p2, Lkg/g3;->L1:Lkg/g3;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_22

    sget-object p0, Lng/b;->b:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lng/c;

    return-object p0

    :cond_22
    sget-object p2, Lng/b;->a:Lcc/n;

    const-wide v2, 0x19f100000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x5

    new-array v2, v2, [Lcc/e;

    sget-object v3, Lng/b;->a:Lcc/n;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lng/b;->b:Lcc/n;

    aput-object v3, v2, p3

    sget-object p3, Lng/b;->c:Lcc/n;

    aput-object p3, v2, v0

    sget-object p3, Lng/b;->d:Lcc/n;

    const/4 v0, 0x3

    aput-object p3, v2, v0

    sget-object p3, Lng/b;->e:Lcc/n;

    const/4 v0, 0x4

    aput-object p3, v2, v0

    invoke-static {v2}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object p3

    invoke-interface {p3}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_50
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/e;

    const-wide v2, 0x1a7e00000000L

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {v0}, Lcc/e;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    iget-object v2, v0, Lng/c;->c:Ljava/lang/String;

    invoke-static {v2, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    move-object v1, v0

    :cond_73
    if-nez v1, :cond_8f

    iget-object p0, p0, Lah/i0;->b:Lah/i0$a;

    iget-object p0, p0, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_80

    goto :goto_88

    :cond_80
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_88
    invoke-virtual {p0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lng/c;

    return-object p0

    :cond_8f
    return-object v1

    :cond_90
    if-eqz p2, :cond_d3

    iget-object p1, p0, Lah/i0;->b:Lah/i0$a;

    iget-object p1, p1, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_9e

    move-object p3, p2

    goto :goto_a6

    :cond_9e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    :goto_a6
    invoke-virtual {p1, p3}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lng/c;

    if-nez p1, :cond_d2

    const/4 p1, 0x7

    invoke-static {p0, p1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_cf

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object p3, p1

    check-cast p3, Lng/c;

    iget-object p3, p3, Lng/c;->b:Ljava/lang/String;

    invoke-static {p3, p2}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_b9

    move-object v1, p1

    :cond_cf
    check-cast v1, Lng/c;

    return-object v1

    :cond_d2
    return-object p1

    :cond_d3
    return-object v1
.end method

.method public static h(Lah/i0;Ljava/lang/String;)Lng/e;
    .registers 2

    if-eqz p1, :cond_d

    iget-object p0, p0, Lah/i0;->b:Lah/i0$a;

    iget-object p0, p0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lng/e;

    return-object p0

    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    return-object p0
.end method

.method public static j(Lah/i0;I)Ljava/util/List;
    .registers 16

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 v3, p1, 0x2

    if-eqz v3, :cond_f

    const/4 v3, 0x0

    goto :goto_10

    :cond_f
    const/4 v3, 0x1

    :goto_10
    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_16

    const/4 p1, 0x0

    goto :goto_17

    :cond_16
    const/4 p1, 0x1

    :goto_17
    if-eqz v3, :cond_2d

    iget-object p0, p0, Lah/i0;->b:Lah/i0$a;

    iget-object p0, p0, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance p1, Lah/j0;

    invoke-direct {p1, v2}, Lah/j0;-><init>(I)V

    invoke-static {p0, p1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_2d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v0, :cond_64

    sget-object v3, Lkg/g3;->L1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-nez v3, :cond_59

    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_43

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_4f

    :cond_43
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sput-object v4, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_4f
    if-eqz v3, :cond_64

    sget-object v3, Lkg/g3;->f0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-nez v3, :cond_64

    :cond_59
    sget-object p0, Lng/b;->b:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_64
    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v3

    if-eqz v3, :cond_88

    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_78

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_84

    :cond_78
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    sput-object v4, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_84
    if-nez v3, :cond_88

    const/4 v3, 0x1

    goto :goto_89

    :cond_88
    const/4 v3, 0x0

    :goto_89
    sget-object v4, Lkg/g3;->S0:Lkg/g3;

    invoke-virtual {v4, v1}, Lkg/g3;->l(Z)Z

    move-result v4

    new-instance v5, Ljava/util/TreeSet;

    const/4 v6, 0x0

    invoke-static {v6}, Lvh/c0;->e(Ljava/lang/Object;)Lvh/c0$a;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_a2

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_ae

    :cond_a2
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_ae
    if-nez v6, :cond_c4

    if-nez v0, :cond_c4

    sget-object v6, Lkg/g3;->T:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v7, v6

    if-ltz v7, :cond_c4

    sget-object v6, Lng/b;->b:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_c4
    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_cd

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_d9

    :cond_cd
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_d9
    if-nez v6, :cond_14b

    sget-object v6, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v7, v6

    if-ltz v7, :cond_14b

    if-eqz v0, :cond_12e

    sget-object v6, Lng/b;->a:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/c;

    const/16 v7, 0x34

    invoke-static {p0, v6, v1, v7}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_104

    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_104

    goto :goto_14b

    :cond_104
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_108
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->i:Lah/v1;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7}, Lah/v1;->h(Lng/e;)Z

    move-result v7

    if-eqz v7, :cond_108

    sget-object v6, Lng/b;->a:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_14b

    :cond_12e
    sget-object v6, Lng/b;->a:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/c;

    const/16 v8, 0x2e

    invoke-static {p0, v7, v2, v8}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_14b

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_14b
    :goto_14b
    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_154

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_160

    :cond_154
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_160
    if-nez v6, :cond_190

    if-nez v0, :cond_190

    sget-object v6, Lkg/g3;->f3:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v7, v6

    if-eqz v7, :cond_17b

    if-eq v7, v1, :cond_171

    :cond_16f
    const/4 v6, 0x0

    goto :goto_185

    :cond_171
    iget-object v6, p0, Lah/i0;->c:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    xor-int/2addr v6, v1

    goto :goto_185

    :cond_17b
    iget-object v6, p0, Lah/i0;->c:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x3

    if-lt v6, v7, :cond_16f

    const/4 v6, 0x1

    :goto_185
    if-eqz v6, :cond_190

    sget-object v6, Lng/b;->c:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_190
    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_199

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_1a5

    :cond_199
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_1a5
    if-nez v6, :cond_1bf

    iget-boolean v6, p0, Lah/i0;->d:Z

    if-eqz v6, :cond_1bf

    if-nez v0, :cond_1bf

    sget-object v6, Lkg/g3;->V:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v7, v6

    if-ltz v7, :cond_1bf

    sget-object v6, Lng/b;->d:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_1bf
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-eqz v6, :cond_20f

    iget-object v6, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v6, v6, Lah/i0$a;->e:Ljava/lang/Object;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_20f

    iget-object v6, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v6, v6, Lah/i0$a;->e:Ljava/lang/Object;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1dd
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_20f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    new-instance v8, Lng/c;

    sget-object v9, Log/i;->v:Log/i;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_1f5

    const/4 v10, 0x1

    goto :goto_1f6

    :cond_1f5
    const/4 v10, 0x0

    :goto_1f6
    if-eqz v10, :cond_1fa

    move-object v10, v7

    goto :goto_202

    :cond_1fa
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    :goto_202
    const-string v11, "__tag_"

    invoke-static {v11, v10}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10, v7}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_1dd

    :cond_20f
    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->d:Lah/p2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v6

    array-length v6, v6

    if-nez v6, :cond_222

    const/4 v6, 0x1

    goto :goto_223

    :cond_222
    const/4 v6, 0x0

    :goto_223
    if-nez v6, :cond_269

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_22e
    :goto_22e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_256

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lng/c;

    iget-object v10, v9, Lng/c;->a:Log/i;

    sget-object v11, Log/i;->o:Log/i;

    if-eq v10, v11, :cond_24f

    const/16 v10, 0x2c

    invoke-static {p0, v9, v0, v10}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_24f

    const/4 v9, 0x1

    goto :goto_250

    :cond_24f
    const/4 v9, 0x0

    :goto_250
    if-eqz v9, :cond_22e

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_22e

    :cond_256
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_25b
    if-ge v8, v7, :cond_269

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lng/c;

    invoke-virtual {v5, v9}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    goto :goto_25b

    :cond_269
    sget-object v6, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v6

    if-eqz v6, :cond_2a8

    if-nez v0, :cond_2a8

    sget-boolean v6, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v6, :cond_2a8

    sget-object v6, Lkg/g3;->S2:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v6

    if-eqz v6, :cond_2a8

    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_288

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_294

    :cond_288
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_294
    if-nez v6, :cond_2a8

    sget-object v6, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v7, v6

    if-ltz v7, :cond_2a8

    sget-object v6, Lng/b;->e:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_2a8
    iget-object v6, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v6, v6, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2bb
    :goto_2bb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3b7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lng/c;

    new-instance v10, Lah/v;

    invoke-direct {v10, v2, p0, v9}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v11, Lcc/n;

    invoke-direct {v11, v10}, Lcc/n;-><init>(Lpc/a;)V

    new-instance v10, Lah/x;

    invoke-direct {v10, p0, v9, v0}, Lah/x;-><init>(Lah/i0;Lng/c;Z)V

    new-instance v12, Lcc/n;

    invoke-direct {v12, v10}, Lcc/n;-><init>(Lpc/a;)V

    iget-object v10, v9, Lng/c;->a:Log/i;

    sget-object v13, Log/i;->p:Log/i;

    if-ne v10, v13, :cond_2e5

    :goto_2e2
    const/4 v9, 0x0

    goto/16 :goto_3b0

    :cond_2e5
    invoke-virtual {v9}, Lng/c;->p()Lah/r;

    move-result-object v10

    iget-object v10, v10, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v10, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2f4

    goto :goto_2e2

    :cond_2f4
    if-nez v3, :cond_302

    iget-object v10, v9, Lng/c;->a:Log/i;

    sget-object v13, Log/i;->i:Log/i;

    if-ne v10, v13, :cond_2fe

    const/4 v10, 0x1

    goto :goto_2ff

    :cond_2fe
    const/4 v10, 0x0

    :goto_2ff
    if-eqz v10, :cond_302

    goto :goto_2e2

    :cond_302
    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Set;

    if-eqz v10, :cond_313

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_311

    goto :goto_313

    :cond_311
    const/4 v10, 0x0

    goto :goto_314

    :cond_313
    :goto_313
    const/4 v10, 0x1

    :goto_314
    if-eqz v10, :cond_317

    goto :goto_2e2

    :cond_317
    iget-object v10, v9, Lng/c;->a:Log/i;

    invoke-virtual {v10}, Log/i;->k()Z

    move-result v10

    if-eqz v10, :cond_322

    :cond_31f
    const/4 v9, 0x1

    goto/16 :goto_3b0

    :cond_322
    if-eqz v0, :cond_351

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Set;

    if-eqz v10, :cond_34d

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_334

    :cond_332
    const/4 v10, 0x0

    goto :goto_349

    :cond_334
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_338
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_332

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lng/e;

    iget-boolean v11, v11, Lng/e;->k:Z

    if-eqz v11, :cond_338

    const/4 v10, 0x1

    :goto_349
    if-ne v10, v1, :cond_34d

    const/4 v10, 0x1

    goto :goto_34e

    :cond_34d
    const/4 v10, 0x0

    :goto_34e
    if-nez v10, :cond_351

    goto :goto_2e2

    :cond_351
    sget-object v10, Lah/e2;->a:Lah/e2;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lah/e2;->d:Lah/p2;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v10

    array-length v10, v10

    if-nez v10, :cond_364

    const/4 v10, 0x1

    goto :goto_365

    :cond_364
    const/4 v10, 0x0

    :goto_365
    if-nez v10, :cond_375

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_375

    goto/16 :goto_2e2

    :cond_375
    if-eqz v4, :cond_385

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_385

    goto/16 :goto_2e2

    :cond_385
    sget-object v10, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v10, :cond_38e

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    goto :goto_39a

    :cond_38e
    sget-object v10, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v10, v1}, Lkg/g3;->l(Z)Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    sput-object v11, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_39a
    if-eqz v10, :cond_31f

    iget-object v9, v9, Lng/c;->a:Log/i;

    sget-object v10, Log/i;->g:Log/i;

    if-eq v9, v10, :cond_31f

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_31f

    goto/16 :goto_2e2

    :goto_3b0
    if-eqz v9, :cond_2bb

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2bb

    :cond_3b7
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v3, 0x0

    :goto_3bc
    if-ge v3, p0, :cond_3ca

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lng/c;

    invoke-virtual {v5, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_3bc

    :cond_3ca
    if-nez v0, :cond_4b8

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p0

    if-eqz p0, :cond_4b8

    if-nez p1, :cond_4b8

    new-instance p0, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3e7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_400

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    invoke-virtual {v0}, Lng/c;->p()Lah/r;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e7

    :cond_400
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :cond_40a
    :goto_40a
    if-ge v3, v0, :cond_426

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v6, v4

    check-cast v6, Lcc/j;

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    check-cast v6, Lah/r;

    iget-object v6, v6, Lah/r;->g:Ljava/lang/String;

    if-eqz v6, :cond_41f

    const/4 v6, 0x1

    goto :goto_420

    :cond_41f
    const/4 v6, 0x0

    :goto_420
    if-eqz v6, :cond_40a

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_40a

    :cond_426
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_42f
    if-ge v2, v0, :cond_454

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    move-object v3, v1

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Lah/r;

    iget-object v3, v3, Lah/r;->g:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_44e

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_44e
    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_42f

    :cond_454
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_45c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4b8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_483
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_497

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lng/c;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_483

    :cond_497
    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    new-instance v1, Lng/c;

    sget-object v2, Log/i;->u:Log/i;

    const-string v3, "__fold_"

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, v1, Lng/c;->e:Ljava/util/List;

    invoke-virtual {v5, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_45c

    :cond_4b8
    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static k()Ljava/util/List;
    .registers 5

    sget-object v0, Lkg/g3;->L1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object v0, Lng/b;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_14
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/c;

    iget-object v4, v3, Lng/c;->a:Log/i;

    invoke-virtual {v4}, Log/i;->k()Z

    move-result v4

    if-eqz v4, :cond_46

    iget-object v3, v3, Lng/c;->a:Log/i;

    sget-object v4, Log/i;->q:Log/i;

    if-ne v3, v4, :cond_2b

    :cond_46
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_4a
    return-object v1
.end method

.method public static l(Lah/i0;Lng/c;ZI)Ljava/util/List;
    .registers 25

    move-object/from16 v0, p0

    sget-object v1, Ldc/u;->a:Ldc/u;

    and-int/lit8 v2, p3, 0x1

    if-eqz v2, :cond_a

    const/4 v2, 0x0

    goto :goto_c

    :cond_a
    move-object/from16 v2, p1

    :goto_c
    and-int/lit8 v4, p3, 0x2

    const/4 v5, 0x0

    if-eqz v4, :cond_13

    const/4 v8, 0x0

    goto :goto_15

    :cond_13
    move/from16 v8, p2

    :goto_15
    and-int/lit8 v4, p3, 0x4

    const/4 v6, 0x1

    if-eqz v4, :cond_1c

    const/4 v4, 0x0

    goto :goto_1d

    :cond_1c
    const/4 v4, 0x1

    :goto_1d
    and-int/lit8 v7, p3, 0x8

    if-eqz v7, :cond_23

    const/4 v7, 0x1

    goto :goto_24

    :cond_23
    const/4 v7, 0x0

    :goto_24
    and-int/lit8 v9, p3, 0x10

    if-eqz v9, :cond_2a

    const/4 v12, 0x0

    goto :goto_2b

    :cond_2a
    const/4 v12, 0x1

    :goto_2b
    and-int/lit8 v9, p3, 0x20

    if-eqz v9, :cond_31

    const/4 v11, 0x0

    goto :goto_32

    :cond_31
    const/4 v11, 0x1

    :goto_32
    if-eqz v4, :cond_7d

    if-nez v2, :cond_45

    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_45
    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v2, v2, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_52

    goto :goto_5a

    :cond_52
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_5a
    invoke-virtual {v0, v2}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_63

    move-object v1, v0

    :cond_63
    check-cast v1, Ljava/lang/Iterable;

    if-eqz v7, :cond_78

    new-instance v0, Lah/k0;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lah/k0;-><init>(I)V

    invoke-static {v1, v0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_78
    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_7d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/util/ArrayList;

    const/16 v9, 0xc8

    invoke-direct {v4, v9}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v9, Lkotlin/jvm/internal/w;

    invoke-direct {v9}, Lkotlin/jvm/internal/w;-><init>()V

    iput-boolean v6, v9, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v2, :cond_93

    iget-object v10, v2, Lng/c;->a:Log/i;

    goto :goto_94

    :cond_93
    const/4 v10, 0x0

    :goto_94
    const/4 v13, -0x1

    if-nez v10, :cond_99

    const/4 v10, -0x1

    goto :goto_a1

    :cond_99
    sget-object v14, Lah/i0$b;->a:[I

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v14, v10

    :goto_a1
    if-eq v10, v13, :cond_251

    const/4 v13, 0x3

    if-eq v10, v6, :cond_170

    const/4 v14, 0x2

    if-eq v10, v14, :cond_141

    if-eq v10, v13, :cond_251

    const/4 v13, 0x4

    if-eq v10, v13, :cond_114

    const/4 v13, 0x5

    if-eq v10, v13, :cond_db

    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v10, v2, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_be

    goto :goto_c6

    :cond_be
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    :goto_c6
    invoke-virtual {v0, v10}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_d5

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    goto :goto_d6

    :cond_d5
    move-object v0, v1

    :goto_d6
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_298

    :cond_db
    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_ee
    :goto_ee
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_10f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lng/e;

    invoke-virtual {v14}, Lng/e;->q()Lah/m1;

    move-result-object v14

    invoke-virtual {v14}, Lah/m1;->b()Ljava/util/List;

    move-result-object v14

    iget-object v15, v2, Lng/c;->b:Ljava/lang/String;

    invoke-interface {v14, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ee

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ee

    :cond_10f
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_298

    :cond_114
    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_127
    :goto_127
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_13c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lng/e;

    iget-boolean v14, v14, Lng/e;->n:Z

    if-eqz v14, :cond_127

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_127

    :cond_13c
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_298

    :cond_141
    iget-object v7, v0, Lah/i0;->c:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_14e
    :goto_14e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_16a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    iget-object v14, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v14, v14, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v14, v13}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lng/e;

    if-eqz v13, :cond_14e

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14e

    :cond_16a
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v0, 0x0

    goto/16 :goto_299

    :cond_170
    sget-object v10, Lkg/f3;->d:Lcg/z;

    invoke-virtual {v10}, Lcg/z;->a()Z

    move-result v10

    xor-int/2addr v10, v6

    iput-boolean v10, v9, Lkotlin/jvm/internal/w;->a:Z

    iget-object v10, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v10, v10, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v10}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const-wide v16, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :cond_18a
    :goto_18a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_1c5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v3, v18

    check-cast v3, Lng/e;

    sget-object v18, Lah/e2;->a:Lah/e2;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v18, Lah/e2;->i:Lah/v1;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lah/v1;->h(Lng/e;)Z

    move-result v18

    if-eqz v18, :cond_1bf

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide p1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    iget-wide v14, v3, Lng/e;->j:D

    const-wide/16 v19, 0x0

    cmpl-double v3, v14, v19

    if-lez v3, :cond_18a

    cmpg-double v3, v14, v16

    if-gez v3, :cond_18a

    move-wide/from16 v16, v14

    goto :goto_18a

    :cond_1bf
    const-wide p1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    goto :goto_18a

    :cond_1c5
    const-wide p1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    if-eqz v12, :cond_1ce

    goto/16 :goto_298

    :cond_1ce
    sget-object v3, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v3, v6}, Lkg/g3;->t(Z)J

    move-result-wide v14

    long-to-int v3, v14

    if-ne v3, v6, :cond_1d9

    goto/16 :goto_298

    :cond_1d9
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v10, 0xa

    if-lt v3, v10, :cond_1e3

    goto/16 :goto_298

    :cond_1e3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v10, Ldc/r;

    invoke-direct {v10, v0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v0, Lah/y;

    const/4 v14, 0x0

    invoke-direct {v0, v14, v4}, Lah/y;-><init>(ILjava/util/ArrayList;)V

    invoke-static {v10, v0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v0

    new-instance v10, Lwc/f$a;

    invoke-direct {v10, v0}, Lwc/f$a;-><init>(Lwc/f;)V

    :cond_206
    :goto_206
    invoke-virtual {v10}, Lwc/f$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_239

    invoke-virtual {v10}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->r()Z

    move-result v14

    if-eqz v14, :cond_219

    goto :goto_206

    :cond_219
    sget-object v14, Lah/e2;->a:Lah/e2;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->i:Lah/v1;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lah/v1;->o(Lng/e;)I

    move-result v14

    if-ge v14, v13, :cond_22a

    goto :goto_206

    :cond_22a
    cmpg-double v14, v16, p1

    if-nez v14, :cond_22f

    goto :goto_235

    :cond_22f
    iget-wide v14, v0, Lng/e;->j:D

    cmpl-double v18, v14, v16

    if-lez v18, :cond_206

    :goto_235
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_206

    :cond_239
    new-instance v0, Lah/l0;

    const/4 v10, 0x0

    invoke-direct {v0, v10}, Lah/l0;-><init>(I)V

    invoke-static {v3, v0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/16 v3, 0x14

    invoke-static {v0, v3}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_298

    :cond_251
    iget-object v3, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v3, v3, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_25d
    :goto_25d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_298

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    iget-object v13, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v13, v13, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v13, v14}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lng/c;

    if-nez v13, :cond_27a

    goto :goto_25d

    :cond_27a
    invoke-virtual {v13}, Lng/c;->p()Lah/r;

    move-result-object v13

    iget-object v13, v13, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_25d

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    invoke-static {v10}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/util/Collection;

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_25d

    :cond_298
    :goto_298
    move v0, v7

    :goto_299
    new-instance v3, Lah/z;

    const/4 v7, 0x0

    invoke-direct {v3, v7}, Lah/z;-><init>(I)V

    new-instance v10, Lcc/n;

    invoke-direct {v10, v3}, Lcc/n;-><init>(Lpc/a;)V

    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->j()Z

    move-result v3

    if-eqz v3, :cond_2c8

    sget-object v3, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v3, :cond_2b8

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_2c4

    :cond_2b8
    sget-object v3, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v3, v6}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_2c4
    if-nez v3, :cond_2c8

    const/4 v7, 0x1

    goto :goto_2c9

    :cond_2c8
    const/4 v7, 0x0

    :goto_2c9
    new-instance v6, Lah/a0;

    invoke-direct/range {v6 .. v11}, Lah/a0;-><init>(ZZLkotlin/jvm/internal/w;Lcc/n;Z)V

    if-eqz v12, :cond_2f2

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_2d4
    if-ge v5, v0, :cond_2ea

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v2}, Lah/a0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2d4

    move-object v3, v2

    goto :goto_2eb

    :cond_2ea
    const/4 v3, 0x0

    :goto_2eb
    if-eqz v3, :cond_2f1

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    :cond_2f1
    return-object v1

    :cond_2f2
    new-instance v1, Ldc/r;

    invoke-direct {v1, v4}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    invoke-static {v1, v6}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v1

    invoke-static {v1}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v1

    if-eqz v0, :cond_308

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1, v2}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    goto :goto_30a

    :cond_308
    check-cast v1, Ljava/util/Collection;

    :goto_30a
    if-eqz v0, :cond_335

    sget-boolean v0, Lvh/c0;->a:Z

    if-nez v0, :cond_314

    sget-boolean v0, Lvh/c0;->b:Z

    if-eqz v0, :cond_335

    :cond_314
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_335

    add-int/lit8 v3, v5, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    if-nez v2, :cond_32e

    iget-object v6, v4, Lng/e;->f:Lng/c;

    goto :goto_32f

    :cond_32e
    move-object v6, v2

    :goto_32f
    iput-object v6, v4, Lng/e;->r:Lng/c;

    iput v5, v4, Lng/e;->s:I

    move v5, v3

    goto :goto_31b

    :cond_335
    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static m(Lah/i0;Lhh/a0;Log/a0$a;I)Z
    .registers 7

    const/4 v0, 0x2

    and-int/2addr p3, v0

    if-eqz p3, :cond_5

    const/4 p1, 0x0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p3, Ljg/a;->b:I

    or-int/lit8 p3, p3, 0x10

    sget v1, Ljg/a;->b:I

    if-eq p3, v1, :cond_1c

    sput p3, Ljg/a;->b:I

    sget-object p3, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p3, Lbg/d;

    invoke-direct {p3, v0}, Lbg/d;-><init>(I)V

    invoke-static {p3}, Lah/d1;->b(Lpc/l;)V

    :cond_1c
    const/4 p3, 0x0

    :try_start_1d
    new-instance v0, Lgh/l;

    const/16 v1, 0xc

    invoke-direct {v0, p1, p3, p2, v1}, Lgh/l;-><init>(Lpc/l;ZLog/a0$a;I)V

    invoke-virtual {v0}, Lgh/l;->run()V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_27} :catch_28

    goto :goto_43

    :catch_28
    move-exception p2

    if-eqz p1, :cond_40

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ERROR\u2026"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lhh/a0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    invoke-static {p2}, Log/b0;->b(Ljava/lang/Exception;)V

    :goto_43
    sget p1, Ljg/a;->b:I

    const/16 p2, 0x100

    and-int/2addr p1, p2

    if-ne p1, p2, :cond_4b

    goto :goto_56

    :cond_4b
    iget-object p0, p0, Lah/i0;->b:Lah/i0$a;

    iget-object p0, p0, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_56

    const/4 p3, 0x1

    :cond_56
    :goto_56
    return p3
.end method

.method public static p(Lah/i0$a;)V
    .registers 4

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iget-object v1, p0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    invoke-virtual {v2}, Lah/m1;->b()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    :cond_2f
    iput-object v0, p0, Lah/i0$a;->e:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic q(Lah/i0;)V
    .registers 2

    iget-object v0, p0, Lah/i0;->b:Lah/i0$a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lah/i0;->p(Lah/i0$a;)V

    return-void
.end method

.method public static t(Lah/i0$a;Ljava/lang/String;Lng/e;Log/i;Lpc/l;)V
    .registers 8

    invoke-interface {p4, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    iget-object v0, p0, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p4}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_62

    new-instance v0, Lng/c;

    sget-object v1, Lng/d;->f:Lng/d$a;

    sget-object v2, Lng/d;->h:Lng/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v2}, Lng/d$a;->a(Ljava/lang/String;Lng/d;)Lng/d;

    move-result-object v1

    iget-object v1, v1, Lng/d;->a:Log/i;

    invoke-direct {v0, v1, p4, p1}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    iget p1, v0, Lng/c;->f:I

    const/4 p4, 0x1

    if-gt p4, p1, :cond_2b

    const v1, 0x7fffffff

    if-ge p1, v1, :cond_2b

    goto :goto_34

    :cond_2b
    iget-object p0, p0, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Lj$/util/concurrent/ConcurrentHashMap;->size()I

    move-result p0

    add-int/2addr p0, p4

    iput p0, v0, Lng/c;->f:I

    :goto_34
    if-eqz p3, :cond_39

    iput-object p3, v0, Lng/c;->a:Log/i;

    goto :goto_62

    :cond_39
    invoke-virtual {v0}, Lng/c;->p()Lah/r;

    move-result-object p0

    iget-object p0, p0, Lah/r;->b:Ljava/lang/String;

    if-eqz p0, :cond_62

    sget-object p1, Log/i;->d:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Log/i;

    array-length p3, p1

    const/4 p4, 0x0

    :goto_4b
    if-ge p4, p3, :cond_5d

    aget-object v1, p1, p4

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5a

    goto :goto_5e

    :cond_5a
    add-int/lit8 p4, p4, 0x1

    goto :goto_4b

    :cond_5d
    const/4 v1, 0x0

    :goto_5e
    if-eqz v1, :cond_62

    iput-object v1, v0, Lng/c;->a:Log/i;

    :cond_62
    :goto_62
    check-cast v0, Lng/c;

    iput-object v0, p2, Lng/e;->f:Lng/c;

    return-void
.end method

.method public static u(Lah/i0;Lng/e;ZJI)Lng/h;
    .registers 12

    and-int/lit8 v0, p5, 0x2

    if-eqz v0, :cond_5

    const/4 p2, 0x0

    :cond_5
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_b

    const-wide/16 p3, 0x0

    :cond_b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sub-long/2addr v0, p3

    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->f:Lah/v0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0, v1, p2}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object p0

    if-eqz p0, :cond_2e

    new-instance p1, Lng/h;

    invoke-direct {p1, p0}, Lng/h;-><init>(Lfg/c;)V

    return-object p1

    :cond_2e
    iget-object p0, p1, Lng/e;->a:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide p3

    const/16 p5, 0x3e8

    int-to-long v0, p5

    div-long v0, p3, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    div-long/2addr v2, p3

    sget-object p3, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {p3}, Lcg/z;->a()Z

    move-result p3

    if-eqz p3, :cond_64

    sget-object p3, Lkg/g3;->v3:Lkg/g3;

    invoke-virtual {p3, p1}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_64

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p3, 0x7f1303a2

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_66

    :cond_64
    const-string p1, " "

    :goto_66
    new-instance p3, Lng/h;

    int-to-long p4, p2

    add-long/2addr v2, p4

    mul-long p4, v2, v0

    long-to-int p2, p4

    const-wide/16 p4, 0x1

    add-long/2addr v2, p4

    mul-long v2, v2, v0

    long-to-int p4, v2

    invoke-direct {p3, p2, p1, p4, p0}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    const/4 p0, 0x6

    iput p0, p3, Lng/h;->g:I

    return-object p3
.end method

.method public static w(Lah/i0;Lng/c;Lng/e;ZI)V
    .registers 7

    and-int/lit8 v0, p4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_b

    move-object p2, v1

    :cond_b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lng/c;->p()Lah/r;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p3, :cond_1b

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_1b
    iput-object v1, p0, Lah/r;->c:Ljava/lang/Boolean;

    sget-object p0, Lcc/r;->a:Lcc/r;

    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->i:Lah/v1;

    invoke-virtual {p0}, Lah/v1;->m()V

    return-void

    :cond_2a
    if-eqz p2, :cond_4c

    invoke-virtual {p2}, Lng/e;->q()Lah/m1;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p3, :cond_37

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_37
    iput-object v1, p0, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object p0, Lcc/r;->a:Lcc/r;

    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->i:Lah/v1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p0, p0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p0}, Lah/v1$a;->a()V

    :cond_4c
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    invoke-virtual {p0}, Lah/i0;->r()V

    sget-object v0, Lkg/g3;->f3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    if-lt v0, v1, :cond_31

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-string v2, "119"

    invoke-static {v0, v2}, Lah/p2;->j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_31

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_23

    goto :goto_31

    :cond_23
    new-array v1, v1, [C

    const/16 v2, 0x2c

    const/4 v3, 0x0

    aput-char v2, v1, v3

    const/4 v2, 0x6

    invoke-static {v0, v1, v2}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lah/i0;->c:Ljava/util/List;

    :cond_31
    :goto_31
    return-void
.end method

.method public final c()V
    .registers 3

    sget v0, Ljg/a;->b:I

    or-int/lit8 v0, v0, 0x10

    sget v1, Ljg/a;->b:I

    if-eq v0, v1, :cond_15

    sput v0, Ljg/a;->b:I

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/d;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lbg/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_15
    invoke-virtual {p0}, Lah/i0;->r()V

    return-void
.end method

.method public final e(Ljava/util/List;Z)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lng/e;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    sget-object v1, Lkg/g3;->Q2:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-string v3, "prepend"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_14

    const/4 v1, -0x1

    goto :goto_1f

    :cond_14
    const-string v3, "append"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    new-instance v3, Lah/i0$a;

    invoke-direct {v3}, Lah/i0$a;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    const/16 v7, 0x100

    invoke-direct {v6, v7}, Ljava/util/HashMap;-><init>(I)V

    sget-object v7, Lah/n0;->a:Lcc/n;

    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    move-object/from16 v8, p1

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_3a
    :goto_3a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/e;

    iget-object v10, v10, Lng/e;->f:Lng/c;

    if-eqz v10, :cond_3a

    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_4e
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_52
    :goto_52
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_73

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/c;

    iget-object v10, v9, Lng/c;->a:Log/i;

    sget-object v11, Log/i;->e:Log/i;

    if-ne v10, v11, :cond_52

    sget-object v10, Lng/d;->f:Lng/d$a;

    iget-object v11, v9, Lng/c;->b:Ljava/lang/String;

    invoke-static {v10, v11}, Lng/d$a;->b(Lng/d$a;Ljava/lang/String;)Lng/d;

    move-result-object v10

    if-eqz v10, :cond_52

    iget-object v10, v10, Lng/d;->a:Log/i;

    iput-object v10, v9, Lng/c;->a:Log/i;

    goto :goto_52

    :cond_73
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_77
    :goto_77
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    iget-object v11, v3, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v12, v3, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    if-eqz v9, :cond_184

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/e;

    iget-object v13, v9, Lng/e;->f:Lng/c;

    if-eqz v13, :cond_11a

    iget-object v14, v13, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_95

    move-object v15, v14

    goto :goto_9d

    :cond_95
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    :goto_9d
    invoke-virtual {v11, v15}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    if-eqz v15, :cond_ba

    iget-object v15, v13, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v16

    if-nez v16, :cond_ac

    goto :goto_b4

    :cond_ac
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v15, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    :goto_b4
    invoke-virtual {v12, v15}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_11a

    :cond_ba
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_c1

    goto :goto_c9

    :cond_c1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    :goto_c9
    invoke-virtual {v11, v14, v13}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v10, v13, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_d5

    goto :goto_dd

    :cond_d5
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    :goto_dd
    invoke-virtual {v12, v10, v13}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v10, v13, Lng/c;->f:I

    if-gt v2, v10, :cond_ea

    const v12, 0x7fffffff

    if-ge v10, v12, :cond_ea

    goto :goto_f0

    :cond_ea
    invoke-virtual {v11}, Lj$/util/concurrent/ConcurrentHashMap;->size()I

    move-result v10

    iput v10, v13, Lng/c;->f:I

    :goto_f0
    invoke-virtual {v13}, Lng/c;->p()Lah/r;

    move-result-object v10

    iget-object v10, v10, Lah/r;->b:Ljava/lang/String;

    if-eqz v10, :cond_11a

    sget-object v11, Log/i;->d:Lcc/n;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Log/i;

    array-length v12, v11

    const/4 v14, 0x0

    :goto_102
    if-ge v14, v12, :cond_115

    aget-object v15, v11, v14

    invoke-virtual {v15}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_112

    move-object v10, v15

    goto :goto_116

    :cond_112
    add-int/lit8 v14, v14, 0x1

    goto :goto_102

    :cond_115
    const/4 v10, 0x0

    :goto_116
    if-eqz v10, :cond_11a

    iput-object v10, v13, Lng/c;->a:Log/i;

    :cond_11a
    iget-object v4, v9, Lng/e;->f:Lng/c;

    if-eqz v4, :cond_15e

    iget-object v4, v4, Lng/c;->a:Log/i;

    sget-object v10, Log/i;->i:Log/i;

    if-ne v4, v10, :cond_15e

    sget-object v4, Lah/n0;->a:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_130
    :goto_130
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iget-object v11, v9, Lng/e;->c:Ljava/lang/String;

    invoke-static {v11, v10, v5}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_130

    iget-object v11, v9, Lng/e;->d:Ljava/lang/String;

    if-nez v11, :cond_14a

    iget-object v11, v9, Lng/e;->c:Ljava/lang/String;

    :cond_14a
    invoke-virtual {v9, v11}, Lng/e;->x(Ljava/lang/String;)V

    iget-object v11, v9, Lng/e;->c:Ljava/lang/String;

    invoke-static {v11, v10}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lng/e;->c:Ljava/lang/String;

    goto :goto_130

    :cond_15e
    iget-object v4, v9, Lng/e;->c:Ljava/lang/String;

    const/16 v10, 0x3c

    invoke-static {v4, v10}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-eqz v4, :cond_77

    iget-object v4, v9, Lng/e;->c:Ljava/lang/String;

    const/16 v10, 0x3e

    invoke-static {v4, v10}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-eqz v4, :cond_77

    iget-object v4, v9, Lng/e;->c:Ljava/lang/String;

    invoke-static {v4}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_180

    iget-object v4, v9, Lng/e;->c:Ljava/lang/String;

    :cond_180
    iput-object v4, v9, Lng/e;->c:Ljava/lang/String;

    goto/16 :goto_77

    :cond_184
    sget-object v4, Lkg/g3;->W2:Lkg/g3;

    invoke-virtual {v4, v2}, Lkg/g3;->l(Z)Z

    move-result v4

    if-eqz v4, :cond_1b7

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_19a
    :goto_19a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1b9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lng/e;

    iget-object v10, v10, Lng/e;->c:Ljava/lang/String;

    invoke-static {v6, v10}, Lah/i0;->f(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_19a

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19a

    :cond_1b7
    move-object/from16 v7, p1

    :cond_1b9
    new-instance v4, Ljava/util/HashSet;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v4, v8}, Ljava/util/HashSet;-><init>(I)V

    move-object v8, v7

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1c9
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    iget-object v13, v3, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    if-eqz v10, :cond_362

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/e;

    iget-object v14, v10, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_21e

    new-instance v14, Luc/f;

    const/16 v15, 0x63

    const/4 v5, 0x2

    invoke-direct {v14, v5, v15, v2}, Luc/d;-><init>(III)V

    new-instance v5, Ldc/r;

    invoke-direct {v5, v14}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v14, Lah/b0;

    const/4 v15, 0x0

    invoke-direct {v14, v10, v15}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lwc/t;

    invoke-direct {v2, v5, v14}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    new-instance v5, Lah/c0;

    invoke-direct {v5, v4, v15}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v5}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    new-instance v5, Lwc/f$a;

    invoke-direct {v5, v2}, Lwc/f$a;-><init>(Lwc/f;)V

    invoke-virtual {v5}, Lwc/f$a;->hasNext()Z

    move-result v2

    if-nez v2, :cond_20d

    const/4 v2, 0x0

    goto :goto_211

    :cond_20d
    invoke-virtual {v5}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v2

    :goto_211
    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_219

    move-object/from16 p1, v9

    goto/16 :goto_35c

    :cond_219
    iget-object v5, v10, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v10, v2, v5}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21e
    iget-object v2, v3, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Lj$/util/concurrent/ConcurrentHashMap;->size()I

    move-result v5

    iput v5, v10, Lng/e;->o:I

    invoke-virtual {v10}, Lng/e;->q()Lah/m1;

    move-result-object v5

    iget-object v14, v5, Lah/m1;->b:Ljava/lang/String;

    if-eqz v14, :cond_230

    iput-object v14, v10, Lng/e;->c:Ljava/lang/String;

    :cond_230
    sget-object v14, Lah/e2;->a:Lah/e2;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->i:Lah/v1;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Lah/v1;->o(Lng/e;)I

    move-result v14

    int-to-double v14, v14

    iput-wide v14, v10, Lng/e;->j:D

    iget-object v5, v5, Lah/m1;->e:Ljava/lang/String;

    if-nez v5, :cond_26a

    iget-object v14, v10, Lng/e;->f:Lng/c;

    if-eqz v14, :cond_24c

    iget-object v14, v14, Lng/c;->b:Ljava/lang/String;

    goto :goto_24d

    :cond_24c
    const/4 v14, 0x0

    :goto_24d
    const-string v15, "Unsorted"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_26a

    sget-object v5, Log/a0;->a:Log/a0;

    iget v5, v10, Lng/e;->m:I

    const/4 v14, 0x1

    invoke-static {v5, v14}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v5

    if-eqz v5, :cond_264

    iget-object v5, v5, Log/a0$a;->d:Ljava/lang/String;

    if-nez v5, :cond_265

    :cond_264
    move-object v5, v15

    :cond_265
    move-object/from16 p1, v9

    :goto_267
    const/4 v14, -0x1

    goto/16 :goto_2d0

    :cond_26a
    if-nez v5, :cond_265

    sget-object v14, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v14

    if-eqz v14, :cond_265

    iget-object v14, v10, Lng/e;->f:Lng/c;

    if-eqz v14, :cond_265

    if-eqz v1, :cond_265

    iget v5, v10, Lng/e;->m:I

    const/4 v15, 0x0

    invoke-static {v5, v15}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v5

    if-eqz v5, :cond_287

    iget-object v5, v5, Log/a0$a;->d:Ljava/lang/String;

    if-nez v5, :cond_289

    :cond_287
    const-string v5, "---"

    :cond_289
    iget-object v14, v10, Lng/e;->f:Lng/c;

    if-eqz v14, :cond_29c

    iget-object v14, v14, Lng/c;->b:Ljava/lang/String;

    if-eqz v14, :cond_29c

    const/4 v15, 0x0

    invoke-static {v14, v5, v15}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_29d

    move-object/from16 p1, v9

    goto :goto_2ae

    :cond_29c
    const/4 v15, 0x1

    :cond_29d
    iget-object v14, v10, Lng/e;->f:Lng/c;

    if-eqz v14, :cond_2b0

    iget-object v14, v14, Lng/c;->b:Ljava/lang/String;

    if-eqz v14, :cond_2b0

    move-object/from16 p1, v9

    const/4 v9, 0x0

    invoke-static {v14, v5, v9}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    if-ne v14, v15, :cond_2b2

    :goto_2ae
    const/4 v5, 0x0

    goto :goto_267

    :cond_2b0
    move-object/from16 p1, v9

    :cond_2b2
    const-string v9, " - "

    const/4 v14, -0x1

    if-ne v1, v14, :cond_2c4

    iget-object v15, v10, Lng/e;->f:Lng/c;

    if-eqz v15, :cond_2be

    iget-object v15, v15, Lng/c;->b:Ljava/lang/String;

    goto :goto_2bf

    :cond_2be
    const/4 v15, 0x0

    :goto_2bf
    invoke-static {v5, v9, v15}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2d0

    :cond_2c4
    iget-object v15, v10, Lng/e;->f:Lng/c;

    if-eqz v15, :cond_2cb

    iget-object v15, v15, Lng/c;->b:Ljava/lang/String;

    goto :goto_2cc

    :cond_2cb
    const/4 v15, 0x0

    :goto_2cc
    invoke-static {v15, v9, v5}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_2d0
    if-eqz p2, :cond_2f0

    if-nez v5, :cond_2d8

    iget-object v9, v10, Lng/e;->f:Lng/c;

    if-eqz v9, :cond_2f0

    :cond_2d8
    if-nez v5, :cond_2de

    iget-object v5, v10, Lng/e;->f:Lng/c;

    iget-object v5, v5, Lng/c;->b:Ljava/lang/String;

    :cond_2de
    iget-object v9, v10, Lng/e;->f:Lng/c;

    if-eqz v9, :cond_2e5

    iget-object v9, v9, Lng/c;->a:Log/i;

    goto :goto_2e6

    :cond_2e5
    const/4 v9, 0x0

    :goto_2e6
    new-instance v15, Lah/i0$c;

    invoke-direct {v15, v6}, Lah/i0$c;-><init>(Ljava/util/HashMap;)V

    invoke-static {v3, v5, v10, v9, v15}, Lah/i0;->t(Lah/i0$a;Ljava/lang/String;Lng/e;Log/i;Lpc/l;)V

    :cond_2ee
    const/4 v15, 0x0

    goto :goto_309

    :cond_2f0
    if-eqz v5, :cond_2ee

    iget-object v9, v10, Lng/e;->f:Lng/c;

    if-eqz v9, :cond_2f9

    iget-object v9, v9, Lng/c;->b:Ljava/lang/String;

    goto :goto_2fa

    :cond_2f9
    const/4 v9, 0x0

    :goto_2fa
    invoke-virtual {v5, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2ee

    new-instance v9, Lah/i0$d;

    invoke-direct {v9, v6}, Lah/i0$d;-><init>(Ljava/util/HashMap;)V

    const/4 v15, 0x0

    invoke-static {v3, v5, v10, v15, v9}, Lah/i0;->t(Lah/i0$a;Ljava/lang/String;Lng/e;Log/i;Lpc/l;)V

    :goto_309
    iget-object v5, v10, Lng/e;->f:Lng/c;

    if-nez v5, :cond_30e

    goto :goto_35c

    :cond_30e
    iget-object v9, v5, Lng/c;->c:Ljava/lang/String;

    invoke-static {v6, v9}, Lah/i0;->f(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v14, v5, Lng/c;->b:Ljava/lang/String;

    invoke-static {v6, v14}, Lah/i0;->f(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v9}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v15, v16

    check-cast v15, Lng/c;

    invoke-static {v15, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_32b

    invoke-virtual {v11, v9, v5}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_32b
    invoke-virtual {v12, v14}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/c;

    invoke-static {v9, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_33a

    invoke-virtual {v12, v14, v5}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_33a
    invoke-virtual {v13, v14}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_34d

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v13, v14, v5}, Lj$/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_34c

    goto :goto_34d

    :cond_34c
    move-object v5, v9

    :cond_34d
    :goto_34d
    check-cast v5, Ljava/util/Set;

    invoke-interface {v5, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v5, v10, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v2, v5, v10}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v10, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_35c
    move-object/from16 v9, p1

    const/4 v2, 0x1

    const/4 v5, 0x0

    goto/16 :goto_1c9

    :cond_362
    invoke-static {v3}, Lah/i0;->p(Lah/i0$a;)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    new-instance v2, Ldc/r;

    invoke-direct {v2, v8}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v4, Lah/s1;

    const/4 v15, 0x0

    invoke-direct {v4, v15}, Lah/s1;-><init>(I)V

    invoke-static {v2, v4}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    new-instance v4, Lwc/f$a;

    invoke-direct {v4, v2}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_388
    invoke-virtual {v4}, Lwc/f$a;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39e

    invoke-virtual {v4}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    iget v2, v2, Lng/e;->p:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_388

    :cond_39e
    new-instance v2, Ldc/r;

    invoke-direct {v2, v8}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v4, Lah/t1;

    const/4 v15, 0x0

    invoke-direct {v4, v15}, Lah/t1;-><init>(I)V

    invoke-static {v2, v4}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    new-instance v4, Lwc/f$a;

    invoke-direct {v4, v2}, Lwc/f$a;-><init>(Lwc/f;)V

    const/4 v2, 0x0

    :cond_3b3
    :goto_3b3
    invoke-virtual {v4}, Lwc/f$a;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d6

    invoke-virtual {v4}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    :cond_3bf
    const/16 v6, 0x2710

    if-ge v2, v6, :cond_3cf

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3bf

    :cond_3cf
    const/16 v6, 0x270f

    if-gt v2, v6, :cond_3b3

    iput v2, v5, Lng/e;->p:I

    goto :goto_3b3

    :cond_3d6
    new-instance v1, Lah/f0;

    const/4 v15, 0x0

    invoke-direct {v1, v7, v15}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v12}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3ec
    :goto_3ec
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_416

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v13, v5}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    if-eqz v5, :cond_40a

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3ec

    :cond_40a
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3ec

    :cond_416
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_41e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_440

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v11, v4}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v12, v4}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v13, v2}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_41e

    :cond_440
    new-instance v1, Lah/g0;

    const/4 v15, 0x0

    invoke-direct {v1, v15}, Lah/g0;-><init>(I)V

    new-instance v2, Lah/h0;

    invoke-direct {v2, v1}, Lah/h0;-><init>(Lah/g0;)V

    invoke-static {v13, v2}, Lj$/util/concurrent/ConcurrentMap$-EL;->replaceAll(Ljava/util/concurrent/ConcurrentMap;Ljava/util/function/BiFunction;)V

    iput-object v3, v0, Lah/i0;->b:Lah/i0$a;

    if-nez p2, :cond_49a

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->f:Lah/v0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lah/v0;->n(Z)Lhh/o;

    invoke-virtual {v0, v15}, Lah/i0;->v(Z)V

    iget-boolean v1, v0, Lah/i0;->d:Z

    if-eqz v1, :cond_488

    iget-wide v1, v0, Lah/i0;->e:J

    sget-object v3, Lkg/g3;->L0:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v3, v14}, Lkg/g3;->l(Z)Z

    move-result v3

    if-nez v3, :cond_472

    goto :goto_488

    :cond_472
    invoke-static {}, Lah/v0;->i()Lah/v0$a;

    move-result-object v3

    if-eqz v3, :cond_47b

    iget-wide v3, v3, Lah/v0$a;->c:J

    goto :goto_47d

    :cond_47b
    const-wide/16 v3, 0x0

    :goto_47d
    cmp-long v5, v3, v1

    if-gez v5, :cond_488

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v14, 0x1

    invoke-static {v14}, Lah/v0;->n(Z)Lhh/o;

    goto :goto_489

    :cond_488
    :goto_488
    const/4 v14, 0x1

    :goto_489
    sget-object v1, Lkg/g3;->F1:Lkg/g3;

    invoke-virtual {v1, v14}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_49a

    new-instance v1, Lah/d0;

    const/4 v15, 0x0

    invoke-direct {v1, v0, v15}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_49a
    return-void
.end method

.method public final i(Ljava/lang/Integer;Lpc/l;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            "Lpc/l<",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_41

    iget-object v0, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/e;

    iget v3, v3, Lng/e;->m:I

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v3, v4, :cond_15

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_33
    if-ge v0, p1, :cond_5f

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    check-cast v2, Lng/e;

    invoke-interface {p2, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_33

    :cond_41
    iget-object p1, p0, Lah/i0;->b:Lah/i0$a;

    iget-object p1, p1, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-interface {p2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4f

    :cond_5f
    return-void
.end method

.method public final n(Ljava/lang/String;Lng/e;)V
    .registers 8

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto/16 :goto_81

    :cond_8
    iget-object v0, p2, Lng/e;->f:Lng/c;

    if-nez v0, :cond_e

    goto/16 :goto_81

    :cond_e
    iget-object v1, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v1, v1, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1a

    move-object v2, p1

    goto :goto_22

    :cond_1a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_22
    invoke-virtual {v1, v2}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_7b

    new-instance v1, Lng/c;

    sget-object v2, Lng/d;->f:Lng/d$a;

    sget-object v3, Lng/d;->h:Lng/d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v3}, Lng/d$a;->a(Ljava/lang/String;Lng/d;)Lng/d;

    move-result-object v2

    iget-object v2, v2, Lng/d;->a:Log/i;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3f

    move-object v3, p1

    goto :goto_47

    :cond_3f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_47
    invoke-direct {v1, v2, v3, p1}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v2, v2, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v3, v1, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_57

    goto :goto_5f

    :cond_57
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_5f
    invoke-virtual {v2, v3, v1}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v2, v2, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v3, v1, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6f

    goto :goto_77

    :cond_6f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_77
    invoke-virtual {v2, v3, v1}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_82

    :cond_7b
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_82

    :goto_81
    return-void

    :cond_82
    :goto_82
    iget-object v2, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v2, v2, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    check-cast v1, Lng/c;

    iget-object v3, v1, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_91

    goto :goto_99

    :cond_91
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_99
    invoke-virtual {v2, v3}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_ac

    new-instance v4, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v4}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    invoke-virtual {v2, v3, v4}, Lj$/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_ab

    goto :goto_ac

    :cond_ab
    move-object v4, v2

    :cond_ac
    :goto_ac
    check-cast v4, Ljava/util/Set;

    invoke-interface {v4, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v2, v2, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v0, v0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_be

    goto :goto_c6

    :cond_be
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_c6
    invoke-virtual {v2, v0}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_d1

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_d1
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    sget-object v2, Lah/r0;->a:Lah/r0$b;

    invoke-static {p2}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_e0

    goto :goto_e2

    :cond_e0
    sget-object p2, Ldc/u;->a:Ldc/u;

    :goto_e2
    invoke-static {v0}, Ldc/s;->z0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p2, v0}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_ed
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_118

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    iput-object v1, v0, Lng/e;->f:Lng/c;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, v0, Lah/m1;->e:Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    goto :goto_ed

    :cond_118
    return-void
.end method

.method public final o(Log/a0$a;)V
    .registers 9

    iget-object v0, p0, Lah/i0;->b:Lah/i0$a;

    iget-object v1, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v2, v0, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    iget v5, v5, Lng/e;->m:I

    iget v6, p1, Log/a0$a;->a:I

    if-ne v5, v6, :cond_15

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2c
    invoke-static {v3}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object p1, v3

    :goto_3c
    if-eqz p1, :cond_11b

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_46
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_63

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    move-object v5, p1

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    goto :goto_46

    :cond_63
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_69
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    iget-object v4, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v1, v1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_69

    :cond_7d
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8a
    :goto_8a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ae

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8a

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8a

    :cond_ae
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_bf
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_bf

    :cond_d5
    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e3

    move-object v3, p1

    :cond_e3
    if-eqz v3, :cond_11b

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_eb
    :goto_eb
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, v0, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/c;

    if-eqz v3, :cond_eb

    iget-object v4, v0, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v3, v3, Lng/c;->c:Ljava/lang/String;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_10c

    goto :goto_114

    :cond_10c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_114
    invoke-virtual {v4, v3}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_eb

    :cond_11b
    return-void
.end method

.method public final r()V
    .registers 5

    new-instance v0, Lgh/l;

    const/4 v1, 0x0

    const/16 v2, 0x3f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v3, v2}, Lgh/l;-><init>(Lpc/l;ZLog/a0$a;I)V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    invoke-static {p0, v2, v3, v0, v1}, Lah/p;->d(Lah/p;JLjava/lang/Runnable;I)V

    return-void
.end method

.method public final s(Lng/e;)V
    .registers 9

    iget-object v0, p0, Lah/i0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    iget-object v4, p1, Lng/e;->a:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_26
    iput-object v1, p0, Lah/i0;->c:Ljava/util/List;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->d:Lah/p2;

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const-string v2, ","

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "119"

    invoke-static {p1, v0}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final v(Z)V
    .registers 8

    sget-object v0, Lkg/g3;->V:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    if-ltz v0, :cond_3e

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "100"

    invoke-static {v0}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide/16 v2, 0x0

    if-nez v0, :cond_21

    goto :goto_27

    :cond_21
    :try_start_21
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_25
    .catch Ljava/lang/NumberFormatException; {:try_start_21 .. :try_end_25} :catch_26

    goto :goto_27

    :catch_26
    nop

    :goto_27
    invoke-static {v1, v2, v3}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_3e

    new-instance v0, Lah/e0;

    invoke-direct {v0, p0, p1}, Lah/e0;-><init>(Lah/i0;Z)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    :cond_3e
    return-void
.end method

###### Class ah.i0.a (ah.i0$a)
.class public final Lah/i0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj$/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lng/c;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj$/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lng/c;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj$/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lng/e;",
            ">;>;"
        }
    .end annotation
.end field

.field public final d:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj$/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public volatile e:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lah/i0$a;->a:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    sget-object v0, Ldc/w;->a:Ldc/w;

    iput-object v0, p0, Lah/i0$a;->e:Ljava/lang/Object;

    return-void
.end method

###### Class ah.i0.b (ah.i0$b)
.class public final synthetic Lah/i0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "b"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Log/i;->values()[Log/i;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Log/i;->d:Lcc/n;

    const/16 v1, 0xc

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_e} :catch_e

    :catch_e
    :try_start_e
    sget-object v1, Log/i;->d:Lcc/n;

    const/16 v1, 0xd

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Log/i;->d:Lcc/n;

    const/16 v1, 0xa

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1c
    sget-object v1, Log/i;->d:Lcc/n;

    const/16 v1, 0xe

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_23} :catch_23

    :catch_23
    :try_start_23
    sget-object v1, Log/i;->d:Lcc/n;

    const/16 v1, 0x11

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_2a} :catch_2a

    :catch_2a
    sput-object v0, Lah/i0$b;->a:[I

    return-void
.end method

###### Class ah.i0.c (ah.i0$c)
.class public final synthetic Lah/i0$c;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/l<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/HashMap;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lah/i0$c;->a:Ljava/util/HashMap;

    const-string v4, "apply$cachedLower(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;"

    const/4 v5, 0x0

    const/4 v1, 0x1

    const-class v2, Lkotlin/jvm/internal/l$a;

    const-string v3, "cachedLower"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lah/i0$c;->a:Ljava/util/HashMap;

    invoke-static {v0, p1}, Lah/i0;->f(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class ah.i0.d (ah.i0$d)
.class public final synthetic Lah/i0$d;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/l<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/HashMap;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lah/i0$d;->a:Ljava/util/HashMap;

    const-string v4, "apply$cachedLower(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;"

    const/4 v5, 0x0

    const/4 v1, 0x1

    const-class v2, Lkotlin/jvm/internal/l$a;

    const-string v3, "cachedLower"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lah/i0$d;->a:Ljava/util/HashMap;

    invoke-static {v0, p1}, Lah/i0;->f(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class ah.a0 (ah.a0)
.class public final synthetic Lah/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Z

.field public final synthetic c:Lkotlin/jvm/internal/w;

.field public final synthetic d:Lcc/n;

.field public final synthetic e:Z


# direct methods
.method public synthetic constructor <init>(ZZLkotlin/jvm/internal/w;Lcc/n;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/a0;->a:Z

    iput-boolean p2, p0, Lah/a0;->b:Z

    iput-object p3, p0, Lah/a0;->c:Lkotlin/jvm/internal/w;

    iput-object p4, p0, Lah/a0;->d:Lcc/n;

    iput-boolean p5, p0, Lah/a0;->e:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lng/e;

    iget-boolean v0, p0, Lah/a0;->a:Z

    if-nez v0, :cond_e

    invoke-virtual {p1}, Lng/e;->r()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_a6

    :cond_e
    iget-boolean v0, p0, Lah/a0;->b:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p1, Lng/e;->k:Z

    if-nez v0, :cond_18

    goto/16 :goto_a6

    :cond_18
    iget-object v0, p0, Lah/a0;->c:Lkotlin/jvm/internal/w;

    iget-boolean v0, v0, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lah/a0;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v1, v1

    if-nez v1, :cond_2a

    goto :goto_3a

    :cond_2a
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iget v1, p1, Lng/e;->m:I

    invoke-static {v1, v0}, Ldc/k;->s(I[I)Z

    move-result v0

    if-nez v0, :cond_3a

    goto/16 :goto_a6

    :cond_3a
    :goto_3a
    iget-boolean v0, p0, Lah/a0;->e:Z

    if-nez v0, :cond_4d

    invoke-virtual {p1}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    goto :goto_a6

    :cond_4d
    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 v1, 0x1

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_63

    :cond_57
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_63
    const/4 v2, 0x0

    if-eqz v0, :cond_81

    iget-object v0, p1, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_6d

    iget-object v0, v0, Lng/c;->a:Log/i;

    goto :goto_6e

    :cond_6d
    move-object v0, v2

    :goto_6e
    sget-object v3, Log/i;->g:Log/i;

    if-eq v0, v3, :cond_81

    invoke-virtual {p1}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_81

    goto :goto_a6

    :cond_81
    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p1}, Lah/r0;->a(Lng/e;)Lng/e;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8e

    goto :goto_a6

    :cond_8e
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "radio"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a6

    iget-object p1, p1, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_a2

    iget-object v2, p1, Lng/c;->a:Log/i;

    :cond_a2
    sget-object p1, Log/i;->p:Log/i;

    if-ne v2, p1, :cond_a7

    :cond_a6
    :goto_a6
    const/4 v1, 0x0

    :cond_a7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class ah.h0 (ah.h0)
.class public final synthetic Lah/h0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic a:Lah/g0;


# direct methods
.method public synthetic constructor <init>(Lah/g0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/h0;->a:Lah/g0;

    return-void
.end method


# virtual methods
.method public synthetic andThen(Ljava/util/function/Function;)Ljava/util/function/BiFunction;
    .registers 2

    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Ljava/util/function/BiFunction;Ljava/util/function/Function;)Ljava/util/function/BiFunction;

    move-result-object p1

    return-object p1
.end method

.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lah/h0;->a:Lah/g0;

    invoke-virtual {v0, p1, p2}, Lah/g0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

###### Class ah.x (ah.x)
.class public final synthetic Lah/x;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lah/i0;

.field public final synthetic b:Lng/c;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(Lah/i0;Lng/c;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/x;->a:Lah/i0;

    iput-object p2, p0, Lah/x;->b:Lng/c;

    iput-boolean p3, p0, Lah/x;->c:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-boolean v0, p0, Lah/x;->c:Z

    const/16 v1, 0x2c

    iget-object v2, p0, Lah/x;->a:Lah/i0;

    iget-object v3, p0, Lah/x;->b:Lng/c;

    invoke-static {v2, v3, v0, v1}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
