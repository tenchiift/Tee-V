###### Class vg.x0 (vg.x0)
.class public final Lvg/x0;
.super Lvg/x;


# instance fields
.field public final u:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    const-wide v0, 0x527800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-direct {p0, v0, v1, v1, v2}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    iput-object p1, p0, Lvg/x0;->u:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final O()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final R()Landroid/net/Uri;
    .registers 10

    const/4 v0, 0x6

    iget-object v1, p0, Lvg/x0;->u:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v3

    const-wide v4, 0x529400000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v4, v2

    :goto_1c
    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v3, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_26

    goto :goto_27

    :cond_26
    move-object v4, v2

    :goto_27
    iget-object v4, v4, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v3, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v3, v3, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x3e

    invoke-static {v3, v2, v2, v4}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3b

    goto :goto_4f

    :cond_3b
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v7, 0x529b00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_50

    :goto_4f
    return-object v2

    :cond_50
    invoke-static {v0, v1, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v1, 0x52a100000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-static {v0, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v1, 0x52a500000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v1, 0x52aa00000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final t()Z
    .registers 4

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_16

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method
