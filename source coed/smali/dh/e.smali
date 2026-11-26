###### Class dh.e (dh.e)
.class public final Ldh/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Z

.field public final d:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lah/d0;)V
    .registers 12

    const-wide v0, 0x17aa00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x17ae00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->d:Lah/p2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v4, 0x16d

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v2

    const-string v2, "108"

    invoke-static {p1, v2}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v2

    const/4 v7, 0x1

    const/4 v8, 0x0

    cmp-long v9, v0, v2

    if-gtz v9, :cond_4c

    cmp-long v0, v2, v5

    if-gtz v0, :cond_4c

    const/4 v0, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v0, 0x0

    :goto_4d
    iput-boolean v0, p0, Ldh/e;->a:Z

    const-string v0, "122"

    invoke-static {p1, v0}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v2, v5

    cmp-long v5, v0, v2

    if-ltz v5, :cond_62

    const/4 v0, 0x1

    goto :goto_63

    :cond_62
    const/4 v0, 0x0

    :goto_63
    iput-boolean v0, p0, Ldh/e;->b:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v2, v5

    invoke-static {v4}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v4

    add-long/2addr v4, v2

    const-string v2, "109"

    invoke-static {p1, v2}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-gtz p1, :cond_87

    cmp-long p1, v2, v4

    if-gtz p1, :cond_87

    goto :goto_88

    :cond_87
    const/4 v7, 0x0

    :goto_88
    iput-boolean v7, p0, Ldh/e;->c:Z

    new-instance p1, Lag/z;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lag/z;-><init>(I)V

    iput-object p1, p0, Ldh/e;->d:Lag/z;

    return-void
.end method
