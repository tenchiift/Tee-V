###### Class og.a0 (og.a0)
.class public final Log/a0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Log/a0;

.field public static volatile b:Ljava/lang/Object;

.field public static c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Log/a0$a;",
            ">;"
        }
    .end annotation
.end field

.field public static final d:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Log/a0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Log/a0;->a:Log/a0;

    sget-object v0, Ldc/u;->a:Ldc/u;

    sput-object v0, Log/a0;->b:Ljava/lang/Object;

    sput-object v0, Log/a0;->c:Ljava/util/List;

    new-instance v0, Lah/m0;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/a0;->d:Lcc/n;

    return-void
.end method

.method public static a(Lng/e;)Log/m;
    .registers 2

    if-eqz p0, :cond_10

    iget p0, p0, Lng/e;->m:I

    const/4 v0, 0x1

    invoke-static {p0, v0}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object p0

    if-eqz p0, :cond_10

    iget-object p0, p0, Log/a0$a;->j:Log/m;

    if-eqz p0, :cond_10

    return-object p0

    :cond_10
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(Ljh/j;)Log/m;
    .registers 2

    if-nez p0, :cond_3

    goto :goto_11

    :cond_3
    iget p0, p0, Ljh/j;->e:I

    const/4 v0, 0x1

    invoke-static {p0, v0}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object p0

    if-eqz p0, :cond_11

    iget-object p0, p0, Log/a0$a;->j:Log/m;

    if-eqz p0, :cond_11

    return-object p0

    :cond_11
    :goto_11
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p0

    :try_start_b
    new-instance v1, Leg/a;

    const/4 v2, 0x6

    invoke-direct {v1, p0, v2}, Leg/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, v1}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_1e

    invoke-virtual {p0}, Landroid/util/JsonReader;->close()V

    return-object v0

    :catchall_1e
    move-exception v0

    :try_start_1f
    throw v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_20

    :catchall_20
    move-exception v1

    invoke-static {p0, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static d(IZ)Log/a0$a;
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_21

    sget-object p1, Log/a0;->c:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Log/a0$a;

    iget v2, v2, Log/a0$a;->a:I

    if-ne p0, v2, :cond_c

    move-object v1, v0

    :cond_1e
    check-cast v1, Log/a0$a;

    return-object v1

    :cond_21
    sget-object p1, Log/a0;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Log/a0$a;

    iget v2, v2, Log/a0$a;->a:I

    if-ne p0, v2, :cond_29

    move-object v1, v0

    :cond_3b
    check-cast v1, Log/a0$a;

    return-object v1
.end method

.method public static e()Z
    .registers 1

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static f()Z
    .registers 2

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_12

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_30

    :cond_12
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Log/a0$a;

    iget-object v1, v1, Log/a0$a;->j:Log/m;

    if-eqz v1, :cond_27

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    invoke-virtual {v1}, Log/m;->s()Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_30
    :goto_30
    const/4 v0, 0x0

    return v0
.end method

.method public static g()Z
    .registers 3

    sget-object v0, Log/a0;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_3a

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_1b

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_38

    :cond_1b
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget-object v2, v2, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_30

    goto :goto_31

    :cond_30
    const/4 v2, 0x0

    :goto_31
    invoke-virtual {v2}, Log/m;->w()I

    move-result v2

    if-le v2, v1, :cond_1f

    goto :goto_3a

    :cond_38
    :goto_38
    const/4 v0, 0x0

    return v0

    :cond_3a
    :goto_3a
    return v1
.end method

.method public static h()Z
    .registers 2

    sget-object v0, Log/a0;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public static j(Log/a0$a;)V
    .registers 6

    iget-object v0, p0, Log/a0$a;->l:Log/v;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iget-object v0, v0, Log/v;->l:Lah/a3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Log/v;->p:Log/v$a;

    sget-object v0, Ldc/w;->a:Ldc/w;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, p0, Log/a0$a;->m:Lag/z;

    iget v4, v3, Lag/z;->a:I

    if-nez v4, :cond_32

    goto :goto_39

    :cond_32
    invoke-virtual {v3, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_39

    goto :goto_13

    :cond_39
    :goto_39
    iget-object v3, p0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v3, v2, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_13

    :cond_3f
    return-void
.end method

.method public static k(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    sget-object v0, Lag/q;->a:Lag/q;

    invoke-static {v0, p1}, Lag/w;->m(Lk7/c;[B)[B

    move-result-object p1

    sget-object v0, Lag/r;->a:Lag/r;

    invoke-static {v0, p1}, Lag/w;->m(Lk7/c;[B)[B

    move-result-object p1

    const/16 v0, 0xb

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v0, Lvh/f1;->E:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static l(Lng/e;)Log/a0$a;
    .registers 2

    if-eqz p0, :cond_a

    iget p0, p0, Lng/e;->m:I

    const/4 v0, 0x1

    invoke-static {p0, v0}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object p0

    return-object p0

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static m(Log/a0$a;)V
    .registers 7

    iget-object v0, p0, Log/a0$a;->c:Ljava/lang/String;

    invoke-static {v0}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v0

    if-nez v0, :cond_a

    goto/16 :goto_94

    :cond_a
    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    instance-of v2, v1, Ljava/util/Collection;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1f

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    :cond_1d
    const/4 v1, 0x1

    goto :goto_36

    :cond_1f
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget v2, v2, Log/a0$a;->a:I

    iget v5, p0, Log/a0$a;->a:I

    if-ne v2, v5, :cond_23

    const/4 v1, 0x0

    :goto_36
    iget-object v2, p0, Log/a0$a;->c:Ljava/lang/String;

    const-string v5, "_playlist"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    iget-object v2, p0, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v2, :cond_6b

    const-string v5, "portal::"

    invoke-static {v2, v5, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-ne v2, v4, :cond_6b

    const-string v2, "vportal"

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    if-eqz v2, :cond_6b

    iget-object v1, v2, Log/v;->a:Ljava/lang/String;

    iput-object v1, p0, Log/a0$a;->c:Ljava/lang/String;

    iput-object v2, p0, Log/a0$a;->l:Log/v;

    iget-object v1, p0, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v0}, Log/v;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Log/v;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Log/a0$a;->d:Ljava/lang/String;

    return-void

    :cond_6b
    iget v2, v0, Log/v;->d:I

    const/16 v3, 0x40

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_94

    if-eqz v1, :cond_94

    iput-object v0, p0, Log/a0$a;->l:Log/v;

    invoke-static {p0}, Log/a0;->j(Log/a0$a;)V

    iget-object v0, v0, Log/v;->e:Lpc/l;

    invoke-interface {v0, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/m;

    iput-object v0, p0, Log/a0$a;->j:Log/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_88

    move-object v2, v0

    goto :goto_89

    :cond_88
    move-object v2, v1

    :goto_89
    iput-object p0, v2, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_8e

    goto :goto_8f

    :cond_8e
    move-object v0, v1

    :goto_8f
    invoke-virtual {v0, v1}, Log/m;->E(Ljava/lang/String;)Z

    sget-object p0, Lag/g0;->c:Lcc/n;

    :cond_94
    :goto_94
    return-void
.end method

.method public static p(Ljava/lang/String;)Log/v;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    sget-object v0, Llg/a;->a:Lag/x;

    sget-object v0, Lnl;->a:Lnl;

    invoke-virtual {v0, p0}, Lnl;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Log/a0;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/v;

    if-nez v0, :cond_29

    sget-object v0, Log/v;->p:Log/v$a;

    invoke-virtual {v0}, Log/v$a;->c()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Log/v;

    return-object p0

    :cond_29
    return-object v0
.end method

.method public static q(Ljava/util/List;)Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Landroid/util/JsonWriter;

    invoke-direct {v1, v0}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V

    :try_start_a
    invoke-virtual {v1}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    invoke-virtual {v1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    const-string v3, "id"

    invoke-virtual {v1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v3

    iget v4, v2, Log/a0$a;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    const-string v3, "type"

    invoke-virtual {v1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v3

    iget-object v4, v2, Log/a0$a;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    const-string v3, "added"

    invoke-virtual {v1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v3

    iget-wide v4, v2, Log/a0$a;->b:J

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    long-to-int v5, v4

    const v4, 0x5d27882a

    sub-int/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    const-string v3, "name"

    invoke-virtual {v1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v3

    iget-object v4, v2, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    iget-object v3, v2, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v3, :cond_6e

    const-string v4, "url"

    invoke-virtual {v1, v4}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    goto :goto_6e

    :catchall_6c
    move-exception p0

    goto :goto_dd

    :cond_6e
    :goto_6e
    iget-object v3, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v3, :cond_7b

    const-string v4, "login"

    invoke-virtual {v1, v4}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_7b
    iget-object v3, v2, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v3, :cond_88

    const-string v4, "pass"

    invoke-virtual {v1, v4}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_88
    iget-object v3, v2, Log/a0$a;->h:Ljava/lang/String;

    if-eqz v3, :cond_95

    const-string v4, "token"

    invoke-virtual {v1, v4}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_95
    iget-object v3, v2, Log/a0$a;->i:Ljava/lang/String;

    if-eqz v3, :cond_a2

    const-string v4, "server"

    invoke-virtual {v1, v4}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_a2
    iget-boolean v3, v2, Log/a0$a;->k:Z

    if-eqz v3, :cond_b1

    const-string v3, "active"

    invoke-virtual {v1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v3

    iget-boolean v4, v2, Log/a0$a;->k:Z

    invoke-virtual {v3, v4}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_b1
    iget-object v3, v2, Log/a0$a;->m:Lag/z;

    iget v3, v3, Lag/z;->a:I

    if-eqz v3, :cond_cd

    const-string v3, "attrs"

    invoke-virtual {v1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    invoke-virtual {v1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    new-instance v3, La3/b;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v4}, La3/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Lag/z;->c(Lpc/l;)V

    invoke-virtual {v1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    :cond_cd
    invoke-virtual {v1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    goto/16 :goto_13

    :cond_d2
    invoke-virtual {v1}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;
    :try_end_d5
    .catchall {:try_start_a .. :try_end_d5} :catchall_6c

    invoke-virtual {v1}, Landroid/util/JsonWriter;->close()V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_dd
    :try_start_dd
    throw p0
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_de

    :catchall_de
    move-exception v0

    invoke-static {v1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public final i(Landroid/content/SharedPreferences;)V
    .registers 10

    sget-object v0, Lvh/f1;->E:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_11

    :goto_f
    move-object p1, v1

    goto :goto_3a

    :cond_11
    const/16 v0, 0x5b

    invoke-static {p1, v0}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_3a

    :cond_1a
    const/16 v0, 0xb

    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    sget-object v0, Lag/r;->a:Lag/r;

    invoke-static {v0, p1}, Lag/w;->v(Lk7/c;[B)[B

    move-result-object p1

    if-nez p1, :cond_29

    goto :goto_f

    :cond_29
    sget-object v0, Lag/q;->a:Lag/q;

    invoke-static {v0, p1}, Lag/w;->v(Lk7/c;[B)[B

    move-result-object p1

    if-nez p1, :cond_32

    goto :goto_f

    :cond_32
    new-instance v0, Ljava/lang/String;

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object p1, v0

    :goto_3a
    monitor-enter p0

    if-eqz p1, :cond_ae

    :try_start_3d
    invoke-static {p1}, Log/a0;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lah/z;

    const/16 v3, 0xc

    invoke-direct {v2, v3}, Lah/z;-><init>(I)V

    new-instance v3, Lcc/n;

    invoke-direct {v3, v2}, Lcc/n;-><init>(Lpc/a;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_57
    if-ge v4, v2, :cond_aa

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Log/a0$a;

    iget-object v6, v5, Log/a0$a;->c:Ljava/lang/String;

    if-nez v6, :cond_67

    move-object v7, v1

    goto :goto_8c

    :cond_67
    sget-object v7, Llg/a;->a:Lag/x;

    sget-object v7, Lnl;->a:Lnl;

    invoke-virtual {v7, v6}, Lnl;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Log/a0;->d:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/v;

    if-nez v7, :cond_8c

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Log/v;

    :cond_8c
    :goto_8c
    if-nez v7, :cond_8f

    goto :goto_57

    :cond_8f
    iput-object v7, v5, Log/a0$a;->l:Log/v;

    invoke-static {v5}, Log/a0;->j(Log/a0$a;)V

    iget-object v6, v7, Log/v;->e:Lpc/l;

    invoke-interface {v6, v5}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Log/m;

    iput-object v6, v5, Log/a0$a;->j:Log/m;

    if-eqz v6, :cond_a1

    goto :goto_a2

    :cond_a1
    move-object v6, v1

    :goto_a2
    iput-object v5, v6, Log/m;->a:Log/a0$a;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_57

    :catchall_a8
    move-exception p1

    goto :goto_b8

    :cond_aa
    invoke-virtual {p0, v0, v1}, Log/a0;->r(Ljava/util/ArrayList;Landroid/content/SharedPreferences;)V

    goto :goto_b6

    :cond_ae
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v1}, Log/a0;->r(Ljava/util/ArrayList;Landroid/content/SharedPreferences;)V
    :try_end_b6
    .catchall {:try_start_3d .. :try_end_b6} :catchall_a8

    :goto_b6
    monitor-exit p0

    return-void

    :goto_b8
    :try_start_b8
    monitor-exit p0
    :try_end_b9
    .catchall {:try_start_b8 .. :try_end_b9} :catchall_a8

    throw p1
.end method

.method public final declared-synchronized n(Log/a0$a;Landroid/content/SharedPreferences;)Z
    .registers 8

    monitor-enter p0

    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_94

    iget v1, p1, Log/a0$a;->a:I

    sget-object v3, Lcg/k;->a:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "fs/knch/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v3, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_44

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v2

    if-eqz v2, :cond_4c

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v3}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    goto :goto_4c

    :cond_44
    new-instance v3, Lcg/h;

    invoke-direct {v3, v1, v2}, Lcg/h;-><init>(Ljava/lang/String;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    :cond_4c
    :goto_4c
    new-instance v1, Lmg/t$c;

    iget v2, p1, Log/a0$a;->a:I

    invoke-direct {v1, v2}, Lmg/t$c;-><init>(I)V

    new-instance v2, Ljava/io/File;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    iget-object v1, v1, Lmg/t$a;->a:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    iget p1, p1, Log/a0$a;->a:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "plml"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lmg/t$d$a;

    invoke-direct {v1, p1}, Lmg/t$d$a;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    invoke-virtual {p0, v0, p2}, Log/a0;->r(Ljava/util/ArrayList;Landroid/content/SharedPreferences;)V
    :try_end_8f
    .catchall {:try_start_1 .. :try_end_8f} :catchall_92

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_92
    move-exception p1

    goto :goto_96

    :cond_94
    monitor-exit p0

    return v2

    :goto_96
    :try_start_96
    monitor-exit p0
    :try_end_97
    .catchall {:try_start_96 .. :try_end_97} :catchall_92

    throw p1
.end method

.method public final declared-synchronized o(Log/a0$a;Landroid/content/SharedPreferences;)V
    .registers 7

    monitor-enter p0

    :try_start_1
    iget-object v0, p1, Log/a0$a;->c:Ljava/lang/String;

    invoke-static {v0}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_41

    if-nez v0, :cond_b

    monitor-exit p0

    return-void

    :cond_b
    :try_start_b
    iput-object v0, p1, Log/a0$a;->l:Log/v;

    invoke-static {p1}, Log/a0;->j(Log/a0$a;)V

    iget-object v0, v0, Log/v;->e:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/m;

    iput-object v0, p1, Log/a0$a;->j:Log/m;

    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x0

    :goto_1e
    iput-object p1, v0, Log/m;->a:Log/a0$a;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    invoke-static {v2, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :catchall_41
    move-exception p1

    goto :goto_55

    :cond_43
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_47
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_50

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_50
    invoke-virtual {p0, v0, p2}, Log/a0;->r(Ljava/util/ArrayList;Landroid/content/SharedPreferences;)V
    :try_end_53
    .catchall {:try_start_b .. :try_end_53} :catchall_41

    monitor-exit p0

    return-void

    :goto_55
    :try_start_55
    monitor-exit p0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_41

    throw p1
.end method

.method public final declared-synchronized r(Ljava/util/ArrayList;Landroid/content/SharedPreferences;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Log/a0$a;",
            ">;",
            "Landroid/content/SharedPreferences;",
            ")V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    new-instance v0, Lfh/b0;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lfh/b0;-><init>(I)V

    new-instance v1, Log/x;

    invoke-direct {v1, v0}, Log/x;-><init>(Lfh/b0;)V

    invoke-static {p1, v1}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    sput-object p1, Log/a0;->b:Ljava/lang/Object;

    if-eqz p2, :cond_1d

    invoke-static {p1}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto :goto_1d

    :catchall_1b
    move-exception p1

    goto :goto_42

    :cond_1d
    :goto_1d
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_27
    :goto_27
    if-ge v1, v0, :cond_3a

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    move-object v3, v2

    check-cast v3, Log/a0$a;

    iget-boolean v3, v3, Log/a0$a;->k:Z

    if-eqz v3, :cond_27

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_3a
    invoke-static {p2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    sput-object p1, Log/a0;->c:Ljava/util/List;
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_1b

    monitor-exit p0

    return-void

    :goto_42
    :try_start_42
    monitor-exit p0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_1b

    throw p1
.end method

###### Class og.a0.a (og.a0$a)
.class public final Log/a0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:J

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public transient j:Log/m;

.field public k:Z

.field public transient l:Log/v;

.field public final m:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public n:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Log/a0$a;->b:J

    const-string v0, ""

    iput-object v0, p0, Log/a0$a;->c:Ljava/lang/String;

    const-string v0, "?"

    iput-object v0, p0, Log/a0$a;->d:Ljava/lang/String;

    new-instance v0, Lag/z;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    iput-object v0, p0, Log/a0$a;->m:Lag/z;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V
    .registers 8

    invoke-direct {p0}, Log/a0$a;-><init>()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v1, v0

    const v0, 0x5d27882a

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Log/a0$a;->a:I

    iput-object p1, p0, Log/a0$a;->c:Ljava/lang/String;

    iput-object p2, p0, Log/a0$a;->d:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Log/a0$a;->e:Ljava/lang/String;

    iput-object p1, p0, Log/a0$a;->f:Ljava/lang/String;

    iput-object p1, p0, Log/a0$a;->g:Ljava/lang/String;

    iput-object p1, p0, Log/a0$a;->h:Ljava/lang/String;

    iput-object p1, p0, Log/a0$a;->i:Ljava/lang/String;

    if-eqz p3, :cond_2e

    iput-object p3, p0, Log/a0$a;->l:Log/v;

    :cond_2e
    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    iget-object v0, p0, Log/a0$a;->m:Lag/z;

    const-string v1, "noed"

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v0, Log/a0;->b:Ljava/lang/Object;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x0

    return v0

    :cond_1c
    const/4 v0, 0x1

    return v0
.end method

.method public final b()Z
    .registers 3

    iget-object v0, p0, Log/a0$a;->c:Ljava/lang/String;

    const-string v1, "_file"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final c()Z
    .registers 3

    iget-object v0, p0, Log/a0$a;->m:Lag/z;

    const-string v1, "womlv"

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Log/a0$a;->l:Log/v;

    if-eqz v0, :cond_15

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    invoke-virtual {v0}, Log/v;->a()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 v0, 0x0

    return v0

    :cond_1f
    :goto_1f
    const/4 v0, 0x1

    return v0
.end method

.method public final d(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "pp:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, p1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final e(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "pp:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Log/a0$a;->m:Lag/z;

    if-nez p2, :cond_f

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_f
    invoke-virtual {v0, p1, p2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    const-class v2, Log/a0$a;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_16

    return v2

    :cond_16
    iget v1, p0, Log/a0$a;->a:I

    check-cast p1, Log/a0$a;

    iget p1, p1, Log/a0$a;->a:I

    if-ne v1, p1, :cond_1f

    return v0

    :cond_1f
    return v2
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Log/a0$a;->a:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Log/a0$a;->d:Ljava/lang/String;

    iget-object v1, p0, Log/a0$a;->c:Ljava/lang/String;

    iget v2, p0, Log/a0$a;->a:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " {"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ";"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class og.x (og.x)
.class public final synthetic Log/x;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lfh/b0;


# direct methods
.method public synthetic constructor <init>(Lfh/b0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/x;->a:Lfh/b0;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Log/x;->a:Lfh/b0;

    invoke-virtual {v0, p1, p2}, Lfh/b0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method
