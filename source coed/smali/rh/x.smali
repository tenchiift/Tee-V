###### Class rh.x (rh.x)
.class public final Lrh/x;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lfg/c;

.field public final synthetic b:Lng/e;


# direct methods
.method public constructor <init>(Lfg/c;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/x;->a:Lfg/c;

    iput-object p2, p0, Lrh/x;->b:Lng/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lrh/x;->b:Lng/e;

    const/4 v1, 0x0

    iget-object v2, p0, Lrh/x;->a:Lfg/c;

    if-eqz v2, :cond_22

    invoke-static {v0}, Log/a0;->l(Lng/e;)Log/a0$a;

    move-result-object v3

    if-eqz v3, :cond_20

    iget-object v3, v3, Log/a0$a;->j:Log/m;

    if-eqz v3, :cond_12

    goto :goto_13

    :cond_12
    move-object v3, v1

    :goto_13
    if-eqz v3, :cond_20

    new-instance v4, Lng/h;

    invoke-direct {v4, v2}, Lng/h;-><init>(Lfg/c;)V

    const/4 v5, 0x0

    invoke-virtual {v3, v0, v4, v5}, Log/m;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_34

    :cond_20
    move-object v3, v1

    goto :goto_34

    :cond_22
    invoke-static {v0}, Log/a0;->l(Lng/e;)Log/a0$a;

    move-result-object v3

    if-eqz v3, :cond_20

    iget-object v3, v3, Log/a0$a;->j:Log/m;

    if-eqz v3, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v3, v1

    :goto_2e
    if-eqz v3, :cond_20

    invoke-virtual {v3, v0}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object v3

    :goto_34
    if-nez v3, :cond_37

    return-object v1

    :cond_37
    new-instance v1, Lcc/o;

    invoke-direct {v1, v3, v0, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method
