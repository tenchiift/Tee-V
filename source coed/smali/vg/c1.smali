###### Class vg.c1 (vg.c1)
.class public final Lvg/c1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lvg/e1;

.field public final b:Lhh/o;

.field public final c:Lhh/n;


# direct methods
.method public constructor <init>(Lvg/e1;Lhh/o;Lhh/n;)V
    .registers 7

    const-wide v0, 0x3e0a00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3e0d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3e1300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/c1;->a:Lvg/e1;

    iput-object p2, p0, Lvg/c1;->b:Lhh/o;

    iput-object p3, p0, Lvg/c1;->c:Lhh/n;

    return-void
.end method

.method public static c(Lng/e;Landroid/util/JsonReader;)Lfg/c;
    .registers 6

    new-instance v0, Lfg/c;

    invoke-direct {v0}, Lfg/c;-><init>()V

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    iput-object p0, v0, Lfg/c;->i:Ljava/lang/String;

    sget-object p0, Lag/k;->a:Lcc/n;

    new-instance p0, Lhh/i;

    const/4 v1, 0x5

    invoke-direct {p0, v1, v0, p1}, Lhh/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, p0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-wide p0, v0, Lfg/c;->g:J

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_2b

    iget-wide v1, v0, Lfg/c;->h:J

    cmp-long v3, v1, p0

    if-lez v3, :cond_2b

    iget-object p0, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2b

    return-object v0

    :cond_2b
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lng/e;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    iget-object v0, p0, Lvg/c1;->a:Lvg/e1;

    invoke-virtual {v0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    sget-object v2, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-wide v2, 0x3e2b00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    const-wide v2, 0x3e3400000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-wide v1, 0x3e3d00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvh/f1;->l:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-wide v1, 0x3e4400000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v5, p1

    check-cast v5, Ljava/lang/Iterable;

    const-wide v2, 0x3e4e00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Log/p;

    const/16 p1, 0x10

    invoke-direct {v9, p1}, Log/p;-><init>(I)V

    const/16 v10, 0x1e

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lng/e;",
            ">;)V"
        }
    .end annotation

    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_11

    const/16 v1, 0x10

    :cond_11
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lng/e;

    iget-object v3, v3, Lng/e;->g:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a

    :cond_31
    invoke-virtual {p0, p1}, Lvg/c1;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_38

    goto :goto_72

    :cond_38
    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x3e5000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-static {p1, v1, v1, v0}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object p1

    if-eqz p1, :cond_72

    :try_start_4b
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v0
    :try_end_51
    .catchall {:try_start_4b .. :try_end_51} :catchall_63

    :try_start_51
    new-instance v1, Lvg/c;

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, p0, v3}, Lvg/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_5c
    .catchall {:try_start_51 .. :try_end_5c} :catchall_65

    :try_start_5c
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_63

    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    return-void

    :catchall_63
    move-exception v0

    goto :goto_6c

    :catchall_65
    move-exception v1

    :try_start_66
    throw v1
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_67

    :catchall_67
    move-exception v2

    :try_start_68
    invoke-static {v0, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_63

    :goto_6c
    :try_start_6c
    throw v0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6d

    :catchall_6d
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :cond_72
    :goto_72
    return-void
.end method

###### Class vg.c1.a (vg.c1$a)
.class public final Lvg/c1$a;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final fillInStackTrace()Ljava/lang/Throwable;
    .registers 1

    return-object p0
.end method
