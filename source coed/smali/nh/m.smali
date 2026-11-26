###### Class nh.m (nh.m)
.class public final Lnh/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lnh/m$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/m;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lnh/m;->b:Ljava/util/LinkedList;

    return-void
.end method

.method public static a(Lnh/m;Lpc/a;)V
    .registers 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lnh/m;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_18

    new-instance v0, Lcom/applovin/impl/mediation/ads/h;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p0, p1}, Lcom/applovin/impl/mediation/ads/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lnh/m;->b(Ljava/lang/Runnable;Ljava/lang/Long;)V

    :cond_18
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Runnable;Ljava/lang/Long;)V
    .registers 9

    iget-object v0, p0, Lnh/m;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3d

    if-eqz p2, :cond_34

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-gez v0, :cond_1e

    goto :goto_34

    :cond_1e
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_34
    :goto_34
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Llh/e;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3d
    return-void
.end method

.method public final run()V
    .registers 9

    iget-object v0, p0, Lnh/m;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnh/m$a;

    if-nez v1, :cond_b

    return-void

    :cond_b
    iget-wide v2, v1, Lnh/m$a;->a:J

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v6, v2, v4

    if-lez v6, :cond_2d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 v2, 0x14

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p0, v0}, Lnh/m;->b(Ljava/lang/Runnable;Ljava/lang/Long;)V

    return-void

    :cond_2d
    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    iget-object v0, v1, Lnh/m$a;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class nh.m.a (nh.m$a)
.class public final Lnh/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JLpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lnh/m$a;->a:J

    iput-object p3, p0, Lnh/m$a;->b:Lpc/a;

    return-void
.end method
