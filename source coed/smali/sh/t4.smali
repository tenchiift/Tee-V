###### Class sh.t4 (sh.t4)
.class public final Lsh/t4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/d;


# direct methods
.method public constructor <init>(Lsh/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/t4;->a:Lsh/d;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lsh/t4;->a:Lsh/d;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_8

    goto :goto_9

    :cond_8
    move-object v2, v1

    :goto_9
    invoke-virtual {v2}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_1d

    iget-object v0, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    move-object v0, v1

    :goto_15
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_18} :catch_1d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18} :catch_19

    goto :goto_1d

    :catch_19
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_1d
    :cond_1d
    :goto_1d
    return-void
.end method
