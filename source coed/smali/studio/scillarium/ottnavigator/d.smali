###### Class studio.scillarium.ottnavigator.d (studio.scillarium.ottnavigator.d)
.class public final Lstudio/scillarium/ottnavigator/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/c;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/c;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/d;->a:Lstudio/scillarium/ottnavigator/c;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/d;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    sget v0, Ljg/a;->b:I

    const/16 v1, 0x8

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_4f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sget-object v2, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->d()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    sub-long/2addr v0, v2

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    div-long/2addr v0, v3

    const/16 v3, 0x5a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    const/4 v5, 0x7

    int-to-long v5, v5

    div-long/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v0

    add-long/2addr v0, v3

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/d;->a:Lstudio/scillarium/ottnavigator/c;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/d;->b:Ljava/lang/String;

    new-instance v5, Lah/m3;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v3, v4}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lfh/o;

    invoke-direct {v3, v2, v0, v1, v5}, Lfh/o;-><init>(IJLpc/l;)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    return-void

    :cond_4f
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/d;->a:Lstudio/scillarium/ottnavigator/c;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c;->Z:Llh/e;

    if-nez v0, :cond_56

    const/4 v0, 0x0

    :cond_56
    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
