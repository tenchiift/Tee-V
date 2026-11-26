###### Class vh.e1 (vh.e1)
.class public final Lvh/e1;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static final b:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static final c:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static final d:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lvh/e1;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lvh/e1;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lvh/e1;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v0, 0x20

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    const/16 v2, 0x2c

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    const/16 v3, 0x3f

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    const/16 v4, 0x21

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    const/16 v5, 0x2f

    invoke-static {v5}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    const/16 v6, 0x2d

    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    const/4 v7, 0x7

    new-array v7, v7, [Ljava/lang/Character;

    const/4 v8, 0x0

    aput-object v0, v7, v8

    const/4 v0, 0x1

    aput-object v1, v7, v0

    const/4 v0, 0x2

    aput-object v2, v7, v0

    const/4 v0, 0x3

    aput-object v3, v7, v0

    const/4 v0, 0x4

    aput-object v4, v7, v0

    const/4 v0, 0x5

    aput-object v5, v7, v0

    const/4 v0, 0x6

    aput-object v6, v7, v0

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lvh/e1;->e:Ljava/util/List;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/List;)I
    .registers 11

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :cond_b
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x2

    invoke-static {p0, v2, v0, v3, v4}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, -0x1

    if-eq v5, v7, :cond_25

    goto :goto_26

    :cond_25
    const/4 v6, 0x0

    :goto_26
    if-eqz v6, :cond_b

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget-object v5, Lvh/e1;->e:Ljava/util/List;

    if-eqz v1, :cond_43

    add-int/lit8 v6, v1, -0x1

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_41

    goto :goto_43

    :cond_41
    const/4 v6, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 v6, 0x1

    :goto_44
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_65

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    goto :goto_65

    :cond_63
    const/4 v1, 0x0

    goto :goto_66

    :cond_65
    :goto_65
    const/4 v1, 0x1

    :goto_66
    if-eqz v6, :cond_6b

    if-eqz v1, :cond_6b

    return v3

    :cond_6b
    const/4 v1, 0x2

    goto :goto_b

    :cond_6d
    return v1
.end method

.method public static b(Ljava/lang/String;Ljava/util/List;)Z
    .registers 4

    if-eqz p0, :cond_2a

    check-cast p1, Ljava/lang/Iterable;

    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_12

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_2a

    :cond_12
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_16

    return v1

    :cond_2a
    :goto_2a
    const/4 p0, 0x0

    return p0
.end method

.method public static c(Ljava/util/List;Lfg/c;)Z
    .registers 4

    if-nez p1, :cond_4

    goto/16 :goto_ba

    :cond_4
    invoke-virtual {p1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_32

    check-cast v0, Ljava/lang/Iterable;

    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_1a

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_32

    :cond_1a
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p0}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto/16 :goto_b8

    :cond_32
    :goto_32
    invoke-virtual {p1}, Lfg/c;->f()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5f

    check-cast v0, Ljava/lang/Iterable;

    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_48

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_48

    goto :goto_5f

    :cond_48
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p0}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_4c

    goto :goto_b8

    :cond_5f
    :goto_5f
    invoke-virtual {p1}, Lfg/c;->j()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_8c

    check-cast v0, Ljava/lang/Iterable;

    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_75

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_75

    goto :goto_8c

    :cond_75
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_79
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p0}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_79

    goto :goto_b8

    :cond_8c
    :goto_8c
    invoke-virtual {p1}, Lfg/c;->h()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_ba

    check-cast p1, Ljava/lang/Iterable;

    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_a2

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a2

    goto :goto_ba

    :cond_a2
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ba

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p0}, Lvh/e1;->b(Ljava/lang/String;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_a6

    :goto_b8
    const/4 p0, 0x1

    return p0

    :cond_ba
    :goto_ba
    const/4 p0, 0x0

    return p0
.end method

.method public static d(Ljava/lang/String;Z)Ljava/util/Collection;
    .registers 15

    sget-object v0, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v4, 0x3e8

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v3, v2

    new-instance v2, Lag/y;

    invoke-direct {v2}, Lag/y;-><init>()V

    sget-object v6, Lah/k;->a:Lah/k;

    new-instance v8, Lsh/h1;

    const/4 v12, 0x5

    invoke-direct {v8, v12}, Lsh/h1;-><init>(I)V

    new-instance v10, Lvh/z0;

    invoke-direct {v10, v1, v2, p0}, Lvh/z0;-><init>(ILag/y;Ljava/lang/String;)V

    const/16 v11, 0xd

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lah/k;->d(Lah/k;Ljava/util/List;Lpc/l;ZLpc/l;I)V

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    if-eq v1, p0, :cond_36

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_36
    if-eqz p1, :cond_165

    iget p0, v2, Lag/y;->b:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v0, v6

    div-long/2addr v0, v4

    long-to-int p1, v0

    sub-int/2addr p1, v3

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x3

    if-gt p0, v3, :cond_74

    const-wide v3, 0xbbbf00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v5, 0xbbc700000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_125

    :cond_74
    if-gt p0, v12, :cond_8d

    const-wide v3, 0xbbc800000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbbd000000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_125

    :cond_8d
    const/16 v3, 0xa

    if-gt p0, v3, :cond_a8

    const-wide v3, 0xbbd400000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbbdc00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_125

    :cond_a8
    const/16 v3, 0x14

    if-gt p0, v3, :cond_c2

    const-wide v3, 0xbbe100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbbe900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_125

    :cond_c2
    const/16 v3, 0x1e

    if-gt p0, v3, :cond_dc

    const-wide v3, 0xbbef00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbbf700000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_125

    :cond_dc
    const/16 v3, 0x28

    if-gt p0, v3, :cond_f6

    const-wide v3, 0xbbfd00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbc0500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_125

    :cond_f6
    const/16 v3, 0x32

    if-gt p0, v3, :cond_110

    const-wide v3, 0xbc0b00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbc1300000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_125

    :cond_110
    const-wide v3, 0xbc1900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide v3, 0xbc2100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_125
    const-wide v3, 0xbc2500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v4, 0xbc2d00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide p0, 0xbc2e00000000L

    invoke-static {p0, p1, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ArchiveByName"

    invoke-virtual {v1, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-wide p0, 0xbc3300000000L

    invoke-static {p0, p1, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lxh/b;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_165
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_172
    move-object v0, p1

    check-cast v0, Lag/y$a;

    invoke-virtual {v0}, Lag/y$a;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18a

    invoke-virtual {v0}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfg/c;

    new-instance v1, Lng/h;

    invoke-direct {v1, v0}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_172

    :cond_18a
    invoke-static {p0}, Ldc/s;->q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    return-object p0
.end method

###### Class vh.z0 (vh.z0)
.class public final synthetic Lvh/z0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lag/y;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILag/y;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lvh/z0;->a:I

    iput-object p2, p0, Lvh/z0;->b:Lag/y;

    iput-object p3, p0, Lvh/z0;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lfg/c;

    sget-object v0, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Lvh/z0;->a:I

    if-eq v1, v0, :cond_d

    goto :goto_17

    :cond_d
    iget-object v0, p0, Lvh/z0;->b:Lag/y;

    invoke-virtual {v0}, Lag/y;->v()I

    move-result v1

    const/16 v2, 0x64

    if-lt v1, v2, :cond_19

    :goto_17
    const/4 p1, 0x2

    goto :goto_28

    :cond_19
    iget-object v1, p1, Lfg/c;->a:Ljava/lang/String;

    iget-object v2, p0, Lvh/z0;->c:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-virtual {v0, p1}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_27
    const/4 p1, 0x1

    :goto_28
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
