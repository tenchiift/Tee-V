###### Class wh.s (wh.s)
.class public final Lwh/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(Log/a0$a;Lwh/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/s;->a:Log/a0$a;

    iput-object p2, p0, Lwh/s;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lwh/s;->b:Lwh/e;

    sget-object v1, Lvh/g;->a:Ljava/lang/Object;

    iget-object v1, p0, Lwh/s;->a:Log/a0$a;

    :try_start_6
    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lag/v;->a:Lag/v;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v3, v2}, Lag/w;->m(Lk7/c;[B)[B

    move-result-object v2

    const/16 v3, 0xb

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_22} :catch_23

    goto :goto_29

    :catch_23
    move-exception v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    move-object v2, v3

    :goto_29
    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x1400

    if-le v3, v4, :cond_34

    goto :goto_5f

    :cond_34
    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    const/16 v3, 0x100

    invoke-static {v3, v1}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lwh/a;->a:Lwh/t0;

    new-instance v3, Lwh/q;

    invoke-direct {v3, v0}, Lwh/q;-><init>(Lwh/e;)V

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    const-wide v4, 0x1f700000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x1fc00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Loh/r;

    const/4 v4, 0x5

    invoke-direct {v0, v1, v2, v3, v4}, Loh/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    goto :goto_8c

    :cond_5f
    :goto_5f
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lwh/r;

    invoke-direct {v3, v0}, Lwh/r;-><init>(Lwh/e;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_81

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8c

    :cond_81
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_8c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
