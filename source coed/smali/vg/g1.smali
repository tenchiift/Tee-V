###### Class vg.g1 (vg.g1)
.class public final Lvg/g1;
.super Lvg/x;


# instance fields
.field public final u:Ljava/lang/String;

.field public final v:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 3

    const/4 p1, 0x0

    const/16 v0, 0xd

    invoke-direct {p0, p1, p1, p1, v0}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    const-string p1, "get.php"

    iput-object p1, p0, Lvg/g1;->u:Ljava/lang/String;

    const-string p1, "xmltv.php"

    iput-object p1, p0, Lvg/g1;->v:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final R()Landroid/net/Uri;
    .registers 6

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->e:Ljava/lang/String;

    if-nez v2, :cond_d

    goto :goto_1f

    :cond_d
    if-eqz v0, :cond_11

    move-object v3, v0

    goto :goto_12

    :cond_11
    move-object v3, v1

    :goto_12
    iget-object v3, v3, Log/a0$a;->f:Ljava/lang/String;

    if-nez v3, :cond_17

    goto :goto_1f

    :cond_17
    if-eqz v0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v0, v1

    :goto_1b
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-nez v0, :cond_20

    :goto_1f
    return-object v1

    :cond_20
    const/4 v4, 0x6

    invoke-static {v4, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    iget-object v2, p0, Lvg/g1;->u:Ljava/lang/String;

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v2, "username"

    invoke-virtual {v1, v3, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "password"

    invoke-virtual {v1, v0, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "type"

    const-string v2, "m3u_plus"

    invoke-virtual {v1, v2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "output"

    const-string v2, "ts"

    invoke-virtual {v1, v2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final h(Lhh/o;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    goto :goto_7

    :cond_6
    move-object p1, v0

    :goto_7
    iget-object p1, p1, Log/a0$a;->e:Ljava/lang/String;

    if-nez p1, :cond_e

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_e
    const/4 v1, 0x6

    invoke-static {v1, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    iget-object v1, p0, Lvg/g1;->v:Ljava/lang/String;

    invoke-static {p1, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v1, v0

    :goto_1e
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    const-string v2, "username"

    invoke-virtual {p1, v1, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_2a

    move-object v0, v1

    :cond_2a
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    const-string v1, "password"

    invoke-virtual {p1, v0, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
