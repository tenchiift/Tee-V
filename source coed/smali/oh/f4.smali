###### Class oh.f4 (oh.f4)
.class public final Loh/f4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/d4;


# direct methods
.method public constructor <init>(Loh/d4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/f4;->a:Loh/d4;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Loh/f4;->a:Loh/d4;

    iget-object v1, v0, Loh/d4;->l0:Ljh/j;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    move-object v1, v2

    :cond_8
    iget-object v1, v1, Ljh/j;->d:Lag/y;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_14

    move-object v1, v2

    :cond_14
    iget-object v4, v0, Loh/d4;->o0:Ljh/c0;

    iget-object v0, v0, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v2, v0

    :goto_1c
    invoke-virtual {v4, v2, v3}, Ljh/c0;->a(Ljh/j;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lmh/p;->i(Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
