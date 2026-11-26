###### Class mg.k (mg.k)
.class public final Lmg/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/k;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lsh/a;

    sget-object v2, Log/a0;->c:Ljava/util/List;

    invoke-static {v2}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    const/16 v3, 0xc

    invoke-direct {v1, v2, v0, v0, v3}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v2, p0, Lmg/k;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/a;->m(Landroid/app/Activity;)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
