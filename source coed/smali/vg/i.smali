###### Class vg.i (vg.i)
.class public final Lvg/i;
.super Lvg/x;


# instance fields
.field public final u:Ljava/lang/String;

.field public final v:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 6

    const-wide v0, 0x471100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p0, v0, v0, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    iput-object p1, p0, Lvg/i;->u:Ljava/lang/String;

    iput-boolean p2, p0, Lvg/i;->v:Z

    return-void
.end method


# virtual methods
.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x473600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, p0, Lvg/i;->v:Z

    if-nez v0, :cond_11

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_11
    sget-object v0, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lvg/i;->u:Ljava/lang/String;

    const/4 v1, 0x6

    const/4 v3, 0x0

    invoke-static {v1, v0, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_20

    goto :goto_21

    :cond_20
    move-object v1, v3

    :goto_21
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_2b

    move-object v3, v1

    :cond_2b
    iget-object v1, v3, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x473a00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-nez p1, :cond_58

    new-instance v1, Ljh/b;

    const/4 v6, 0x0

    const/16 v5, 0xc

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Ljh/b;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v1, p2}, Ljh/b;->d(Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_58
    invoke-static {p1, p2, v0}, Ljh/b$a;->b(Ljh/j;Lah/d5$a;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final R()Landroid/net/Uri;
    .registers 7

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_5b

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-nez v0, :cond_15

    goto :goto_5b

    :cond_15
    iget-object v0, p0, Lvg/i;->u:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-static {v2, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_21

    goto :goto_22

    :cond_21
    move-object v2, v1

    :goto_22
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v0, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_2c

    move-object v1, v2

    :cond_2c
    iget-object v1, v1, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v1, 0x472400000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v1, 0x472b00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x473000000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_5b
    :goto_5b
    return-object v1
.end method
