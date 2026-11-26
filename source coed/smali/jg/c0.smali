###### Class jg.c0 (jg.c0)
.class public final Ljg/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ldh/g;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;

.field public final synthetic c:J


# direct methods
.method public constructor <init>(Ldh/g;Lstudio/scillarium/ottnavigator/c;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/c0;->a:Ldh/g;

    iput-object p2, p0, Ljg/c0;->b:Lstudio/scillarium/ottnavigator/c;

    iput-wide p3, p0, Ljg/c0;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ljg/c0;->a:Ldh/g;

    invoke-virtual {v1}, Ldh/g;->invoke()Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_7

    goto :goto_b

    :catch_7
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_b
    iget-object v1, p0, Ljg/c0;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v1, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, v1

    :goto_13
    iget-wide v1, p0, Ljg/c0;->c:J

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
