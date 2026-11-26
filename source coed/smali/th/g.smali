###### Class th.g (th.g)
.class public final Lth/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lth/c;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lth/c;Ljava/util/ArrayList;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/g;->a:Lth/c;

    iput-object p2, p0, Lth/g;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Lth/g;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lth/g;->a:Lth/c;

    :try_start_2
    iget-object v1, v0, Lth/o;->b:Lpc/q;

    iget-object v2, v0, Lth/c;->g:Ljava/util/List;

    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    const-string v4, "/"

    sget-object v7, Lth/f;->a:Lth/f;

    const/16 v8, 0x1e

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_22

    invoke-virtual {v0}, Lth/c;->i()Ljava/lang/String;

    move-result-object v2

    goto :goto_22

    :catch_20
    move-exception v0

    goto :goto_31

    :cond_22
    :goto_22
    iget-object v0, p0, Lth/g;->b:Ljava/util/ArrayList;

    iget-object v3, p0, Lth/g;->c:Ljava/lang/Object;

    if-eqz v3, :cond_29

    goto :goto_2d

    :cond_29
    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    :goto_2d
    invoke-interface {v1, v2, v0, v3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_30} :catch_20

    return-void

    :goto_31
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
