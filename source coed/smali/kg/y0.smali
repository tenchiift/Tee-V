###### Class kg.y0 (kg.y0)
.class public final Lkg/y0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lkg/k;


# direct methods
.method public constructor <init>(Lkg/k;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/y0;->a:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lkg/y0;->a:Lkg/k;

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    check-cast v0, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    goto :goto_13

    :cond_12
    return-void

    :goto_13
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
