###### Class ch.o (ch.o)
.class public final Lch/o;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lzf/a;Lpc/p;Lpc/l;)V
    .registers 6

    sget-object v0, Lzf/h;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lzf/h$a;

    new-instance v1, Lch/l;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lch/l;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lch/m;

    invoke-direct {p1, p2, v2}, Lch/m;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, p0, v1, p1}, Lzf/h$a;->a(Lzf/a;Lpc/p;Lpc/l;)V

    return-void
.end method

.method public static synthetic b(Lzf/a;Lpc/l;I)V
    .registers 4

    and-int/lit8 p2, p2, 0x4

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    move-object p1, v0

    :cond_6
    invoke-static {p0, v0, p1}, Lch/o;->a(Lzf/a;Lpc/p;Lpc/l;)V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/String;Ljava/util/Map;Lpc/l;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lpc/l<",
            "-",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x839500000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-static {}, Loe/g;->a()Loe/a;

    move-result-object v0

    :try_start_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    const/16 v3, 0x3e8

    int-to-long v3, v3

    div-long/2addr v1, v3

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Loe/i;->m(I)V

    invoke-virtual {v0, p1}, Loe/i;->u(Ljava/lang/String;)V

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Loe/i;->u(Ljava/lang/String;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Loe/i;->u(Ljava/lang/String;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->k()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Loe/i;->u(Ljava/lang/String;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const p1, 0x18d3b70

    invoke-virtual {v0, p1}, Loe/i;->m(I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-eqz p1, :cond_59

    const/16 p1, -0x3d

    goto :goto_5b

    :cond_59
    const/16 p1, -0x3e

    :goto_5b
    invoke-virtual {v0, p1}, Loe/i;->v(B)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    const/4 v1, 0x0

    if-eqz p1, :cond_6f

    invoke-virtual {p1}, Ldh/j;->b()I

    move-result p1

    int-to-byte p1, p1

    goto :goto_70

    :catchall_6d
    move-exception p1

    goto :goto_d4

    :cond_6f
    const/4 p1, 0x0

    :goto_70
    invoke-virtual {v0, p1}, Loe/i;->k(B)V

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Loe/i;->p(I)V

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_82
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Loe/i;->u(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Loe/i;->u(Ljava/lang/String;)V

    goto :goto_82

    :cond_a1
    invoke-virtual {v0}, Loe/a;->F()[B

    move-result-object p1

    invoke-static {p1}, Lch/c;->a([B)Ljava/lang/String;

    move-result-object p1
    :try_end_a9
    .catchall {:try_start_e .. :try_end_a9} :catchall_6d

    invoke-virtual {v0}, Loe/i;->close()V

    const-wide v2, 0x839900000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x839e00000000L

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    new-instance p2, Lzf/a;

    const/4 v2, 0x0

    invoke-direct {p2, v2, v0, p1, v1}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance p1, Lch/e;

    invoke-direct {p1, v1, p3, p0}, Lch/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 p3, 0x2

    invoke-static {p2, p1, p3}, Lch/o;->b(Lzf/a;Lpc/l;I)V

    return-void

    :goto_d4
    :try_start_d4
    throw p1
    :try_end_d5
    .catchall {:try_start_d4 .. :try_end_d5} :catchall_d5

    :catchall_d5
    move-exception p2

    invoke-static {v0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class ch.o.a (ch.o$a)
.class public final Lch/o$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(ZLjava/lang/String;)V
    .registers 6

    const-wide v0, 0x82a100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lch/o$a;->a:Z

    iput-object p2, p0, Lch/o$a;->b:Ljava/lang/String;

    return-void
.end method
