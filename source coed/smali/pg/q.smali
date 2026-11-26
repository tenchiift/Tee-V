###### Class pg.q (pg.q)
.class public final Lpg/q;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/c0;


# instance fields
.field public final synthetic a:Lpg/a;


# direct methods
.method public constructor <init>(Lpg/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/q;->a:Lpg/a;

    return-void
.end method


# virtual methods
.method public final b(Lc7/e;Lc7/l;Z)V
    .registers 4

    instance-of p2, p1, Lc7/u;

    if-eqz p2, :cond_24

    check-cast p1, Lc7/u;

    invoke-interface {p1}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lpg/p;->a:Lcc/n;

    sget-object p3, Lpg/p;->e:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_24

    invoke-interface {p1}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lpg/p;->e:Ljava/lang/String;

    sget-object p1, Lag/g0;->c:Lcc/n;

    :cond_24
    return-void
.end method

.method public final d(Lc7/l;Z)V
    .registers 3

    return-void
.end method

.method public final e(Lc7/l;ZI)V
    .registers 18

    iget-object v0, p0, Lpg/q;->a:Lpg/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lpg/a;->b:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-nez v7, :cond_19

    iput-wide v1, v0, Lpg/a;->b:J

    iput-wide v1, v0, Lpg/a;->c:J

    iput-wide v1, v0, Lpg/a;->g:J

    const/4 v3, 0x0

    sput-object v3, Lpg/p;->d:Ljava/lang/Integer;

    sget-object v3, Lcc/r;->a:Lcc/r;

    :cond_19
    iget-wide v3, v0, Lpg/a;->a:J

    move/from16 v7, p3

    int-to-long v7, v7

    add-long/2addr v3, v7

    iput-wide v3, v0, Lpg/a;->a:J

    iget-wide v3, v0, Lpg/a;->f:J

    add-long/2addr v3, v7

    iput-wide v3, v0, Lpg/a;->f:J

    iget-boolean v3, v0, Lpg/a;->e:Z

    if-nez v3, :cond_3f

    iget-wide v3, v0, Lpg/a;->b:J

    sub-long v3, v1, v3

    const-wide/16 v7, 0x2710

    cmp-long v9, v3, v7

    if-lez v9, :cond_3f

    const/4 v3, 0x1

    iput-boolean v3, v0, Lpg/a;->e:Z

    iput-wide v1, v0, Lpg/a;->b:J

    iput-wide v5, v0, Lpg/a;->a:J

    iput-wide v5, v0, Lpg/a;->f:J

    iput-wide v1, v0, Lpg/a;->g:J

    :cond_3f
    iget-wide v3, v0, Lpg/a;->c:J

    sub-long v3, v1, v3

    const-wide/16 v7, 0x1388

    cmp-long v9, v3, v7

    if-ltz v9, :cond_aa

    iget-wide v3, v0, Lpg/a;->g:J

    sub-long v3, v1, v3

    long-to-double v3, v3

    const-wide v7, 0x408f400000000000L    # 1000.0

    div-double/2addr v3, v7

    const/16 v9, 0x8

    const-wide/16 v10, 0x0

    cmpl-double v12, v3, v10

    if-lez v12, :cond_66

    iget-wide v12, v0, Lpg/a;->f:J

    move-wide p1, v7

    int-to-long v7, v9

    mul-long v12, v12, v7

    long-to-double v7, v12

    div-double/2addr v7, v3

    double-to-long v3, v7

    goto :goto_68

    :cond_66
    move-wide p1, v7

    move-wide v3, v5

    :goto_68
    iget-boolean v7, v0, Lpg/a;->e:Z

    if-eqz v7, :cond_a4

    iget-wide v7, v0, Lpg/a;->b:J

    sub-long v7, v1, v7

    long-to-double v7, v7

    div-double/2addr v7, p1

    cmpl-double v12, v7, v10

    if-lez v12, :cond_7f

    iget-wide v10, v0, Lpg/a;->a:J

    int-to-long v12, v9

    mul-long v10, v10, v12

    long-to-double v9, v10

    div-double/2addr v9, v7

    double-to-long v7, v9

    goto :goto_80

    :cond_7f
    move-wide v7, v5

    :goto_80
    iget-wide v9, v0, Lpg/a;->d:J

    cmp-long v11, v9, v5

    if-nez v11, :cond_87

    goto :goto_99

    :cond_87
    long-to-double v3, v3

    const-wide v9, 0x3fd999999999999aL    # 0.4

    mul-double v3, v3, v9

    long-to-double v7, v7

    const-wide v9, 0x3fe3333333333333L    # 0.6

    mul-double v7, v7, v9

    add-double/2addr v7, v3

    double-to-long v3, v7

    :goto_99
    iput-wide v3, v0, Lpg/a;->d:J

    long-to-int v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sput-object v3, Lpg/p;->d:Ljava/lang/Integer;

    sget-object v3, Lcc/r;->a:Lcc/r;

    :cond_a4
    iput-wide v5, v0, Lpg/a;->f:J

    iput-wide v1, v0, Lpg/a;->g:J

    iput-wide v1, v0, Lpg/a;->c:J

    :cond_aa
    return-void
.end method
