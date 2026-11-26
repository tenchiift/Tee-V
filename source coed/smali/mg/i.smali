###### Class mg.i (mg.i)
.class public final Lmg/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lmg/h;


# direct methods
.method public constructor <init>(Lmg/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/i;->a:Lmg/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lmg/i;->a:Lmg/h;

    iget-object v0, v0, Lmg/h;->e:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    goto :goto_d

    :cond_c
    return-void

    :goto_d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
