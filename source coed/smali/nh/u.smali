###### Class nh.u (nh.u)
.class public final Lnh/u;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public b:Lng/e;

.field public c:I

.field public d:Lng/h;

.field public e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public f:J

.field public g:I

.field public h:J

.field public i:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Lng/e;",
            "Lstudio/scillarium/ottnavigator/ui/Bread;",
            ">;"
        }
    .end annotation
.end field

.field public j:I

.field public k:Lng/h;

.field public l:Lnh/h;

.field public m:Lnh/e$a;

.field public n:D

.field public o:Z

.field public p:Ljava/lang/Integer;

.field public q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

.field public r:Z

.field public s:Z

.field public t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lng/h;",
            ">;"
        }
    .end annotation
.end field

.field public u:I

.field public v:I

.field public w:I

.field public x:Lxg/b;

.field public y:Log/i0$b;

.field public final z:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p2, p0, Lnh/u;->b:Lng/e;

    new-instance p1, Lnh/h;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lnh/h;-><init>(Lfg/c;)V

    iput-object p1, p0, Lnh/u;->l:Lnh/h;

    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    iput-wide p1, p0, Lnh/u;->n:D

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lnh/u;->t:Ljava/util/List;

    new-instance p1, Lah/r2;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lnh/u;->z:Lcc/n;

    return-void
.end method


# virtual methods
.method public final a()Lstudio/scillarium/ottnavigator/PlayerActivity;
    .registers 2

    iget-object v0, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    return-object v0
.end method

.method public final b()Lng/e;
    .registers 2

    iget-object v0, p0, Lnh/u;->b:Lng/e;

    return-object v0
.end method

.method public final c()J
    .registers 5

    iget v0, p0, Lnh/u;->c:I

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lnh/u;->d:Lng/h;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lng/h;->p()J

    move-result-wide v0

    return-wide v0

    :cond_10
    return-wide v2

    :cond_11
    iget-object v0, p0, Lnh/u;->y:Log/i0$b;

    if-eqz v0, :cond_18

    iget-wide v0, v0, Log/i0$b;->a:J

    return-wide v0

    :cond_18
    return-wide v2
.end method

.method public final d(J)Ljava/lang/String;
    .registers 8

    iget v0, p0, Lnh/u;->c:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1c

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p0, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v1, p0, Lnh/u;->b:Lng/e;

    iget-object v2, p0, Lnh/u;->d:Lng/h;

    const-wide/16 v3, 0x3e8

    div-long/2addr p1, v3

    long-to-int p2, p1

    invoke-virtual {v0, v1, v2, p2}, Log/m;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1c
    sget-object p1, Log/a0;->a:Log/a0;

    iget-object p1, p0, Lnh/u;->b:Lng/e;

    invoke-static {p1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object p1

    if-eqz p1, :cond_2d

    iget-object p2, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {p1, p2}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2d
    const/4 p1, 0x0

    return-object p1
.end method

.method public final e()Z
    .registers 3

    iget v0, p0, Lnh/u;->c:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final f()Z
    .registers 9

    iget-object v0, p0, Lnh/u;->y:Log/i0$b;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v2, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_d

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    invoke-virtual {v2}, Log/i0;->h()J

    move-result-wide v2

    iget-wide v4, v0, Log/i0$b;->a:J

    const/16 v0, 0x3a98

    int-to-long v6, v0

    sub-long/2addr v4, v6

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1d

    return v1

    :cond_1d
    const/4 v0, 0x0

    return v0
.end method

.method public final g()Z
    .registers 2

    iget v0, p0, Lnh/u;->c:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final h()Z
    .registers 3

    iget v0, p0, Lnh/u;->c:I

    if-nez v0, :cond_18

    iget-object v0, p0, Lnh/u;->b:Lng/e;

    iget-boolean v0, v0, Lng/e;->k:Z

    if-nez v0, :cond_18

    iget-object v0, p0, Lnh/u;->y:Log/i0$b;

    if-eqz v0, :cond_18

    sget-object v0, Lkg/g3;->C1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_18

    return v1

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method public final i(J)Z
    .registers 11

    invoke-virtual {p0}, Lnh/u;->g()Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lnh/u;->d:Lng/h;

    const/4 v1, 0x1

    if-eqz v0, :cond_4d

    iget-object v2, p0, Lnh/u;->k:Lng/h;

    if-nez v2, :cond_10

    goto :goto_4d

    :cond_10
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v2

    invoke-virtual {v0}, Lng/h;->p()J

    move-result-wide v4

    add-long/2addr v4, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v2, v6

    cmp-long v6, v4, v2

    if-gez v6, :cond_27

    goto :goto_4d

    :cond_27
    invoke-virtual {v0}, Lng/h;->x()Z

    move-result v0

    if-eqz v0, :cond_39

    const/16 v0, 0xa

    int-to-long v2, v0

    rem-long v2, p1, v2

    const-wide/16 v4, 0x9

    cmp-long v0, v2, v4

    if-nez v0, :cond_39

    goto :goto_4d

    :cond_39
    iget-object v0, p0, Lnh/u;->k:Lng/h;

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Lng/h;->x()Z

    move-result v0

    if-ne v0, v1, :cond_4e

    const/16 v0, 0x64

    int-to-long v2, v0

    rem-long/2addr p1, v2

    const-wide/16 v2, 0x1d

    cmp-long v0, p1, v2

    if-nez v0, :cond_4e

    :cond_4d
    :goto_4d
    return v1

    :cond_4e
    const/4 p1, 0x0

    return p1
.end method

.method public final j(Lkg/e3;)Z
    .registers 4

    iget-object v0, p0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    goto :goto_9

    :cond_8
    move-object v0, v1

    :goto_9
    invoke-virtual {v0, p1, v1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    move-result p1

    return p1
.end method

.method public final k(ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;IJ)Z
    .registers 16

    invoke-virtual {p0}, Lnh/u;->g()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, p2}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    and-int/lit8 v0, p5, 0x4

    const/4 v1, 0x4

    if-ne v0, v1, :cond_14

    goto :goto_1f

    :cond_14
    iget-object v0, p0, Lnh/u;->b:Lng/e;

    iget-object v1, p0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, p0, Lnh/u;->i:Lcc/j;

    :cond_1f
    :goto_1f
    iget v0, p0, Lnh/u;->j:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_55

    iget v0, p0, Lnh/u;->c:I

    if-ne p1, v0, :cond_55

    if-ne p1, v3, :cond_4c

    iget-object v0, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {p2, v0}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    if-eqz p3, :cond_55

    iget-object v0, p0, Lnh/u;->d:Lng/h;

    invoke-virtual {p3, v0}, Lng/h;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    iget v0, p3, Lng/h;->c:I

    int-to-long v4, v0

    iget-object v0, p0, Lnh/u;->d:Lng/h;

    iget v0, v0, Lng/h;->c:I

    int-to-long v6, v0

    cmp-long v0, v4, v6

    if-nez v0, :cond_55

    :goto_4a
    const/4 v0, 0x0

    goto :goto_56

    :cond_4c
    iget-object v0, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {p2, v0}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    goto :goto_4a

    :cond_55
    const/4 v0, 0x1

    :goto_56
    iget v4, p0, Lnh/u;->j:I

    if-eq v4, v3, :cond_66

    if-eq v4, v1, :cond_63

    const/4 v5, 0x3

    if-eq v4, v5, :cond_60

    goto :goto_68

    :cond_60
    iput v1, p0, Lnh/u;->j:I

    goto :goto_68

    :cond_63
    iput v3, p0, Lnh/u;->j:I

    goto :goto_68

    :cond_66
    iput v2, p0, Lnh/u;->j:I

    :goto_68
    if-ne p1, v3, :cond_a1

    iget v1, p0, Lnh/u;->c:I

    if-ne v1, v3, :cond_a1

    iget-object v1, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {p2, v1}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a1

    if-eqz p3, :cond_a1

    iget-object v1, p0, Lnh/u;->d:Lng/h;

    invoke-virtual {p3, v1}, Lng/h;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a1

    iget v1, p3, Lng/h;->c:I

    int-to-long v4, v1

    iget-object v1, p0, Lnh/u;->d:Lng/h;

    iget v1, v1, Lng/h;->c:I

    int-to-long v6, v1

    cmp-long v1, v4, v6

    if-nez v1, :cond_a1

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    iget-wide v4, p0, Lnh/u;->h:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x3e8

    cmp-long v6, v0, v4

    if-gez v6, :cond_9f

    goto :goto_a0

    :cond_9f
    const/4 v3, 0x0

    :goto_a0
    move v0, v3

    :cond_a1
    if-nez p4, :cond_ad

    iget-object v1, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {p2, v1}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ad

    iget-object p4, p0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    :cond_ad
    iput p1, p0, Lnh/u;->c:I

    iput-object p2, p0, Lnh/u;->b:Lng/e;

    iput-object p3, p0, Lnh/u;->d:Lng/h;

    const/4 p1, 0x0

    iput-object p1, p0, Lnh/u;->k:Lng/h;

    iput-wide p6, p0, Lnh/u;->f:J

    iput-object p4, p0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput p5, p0, Lnh/u;->g:I

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    sget-wide p6, Lag/g0;->a:J

    add-long/2addr p4, p6

    iput-wide p4, p0, Lnh/u;->h:J

    iput-boolean v2, p0, Lnh/u;->o:Z

    iput-object p1, p0, Lnh/u;->q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    sget-object p2, Ldc/u;->a:Ldc/u;

    iput-object p2, p0, Lnh/u;->t:Ljava/util/List;

    iput v2, p0, Lnh/u;->u:I

    iput v2, p0, Lnh/u;->v:I

    iput v2, p0, Lnh/u;->w:I

    iput-object p1, p0, Lnh/u;->y:Log/i0$b;

    if-eqz v0, :cond_f9

    new-instance p2, Lnh/h;

    if-eqz p3, :cond_e2

    invoke-virtual {p3}, Lng/h;->A()Lfg/c;

    move-result-object p3

    goto :goto_e3

    :cond_e2
    move-object p3, p1

    :goto_e3
    invoke-direct {p2, p3}, Lnh/h;-><init>(Lfg/c;)V

    iput-object p2, p0, Lnh/u;->l:Lnh/h;

    iput-object p1, p0, Lnh/u;->x:Lxg/b;

    iget-object p1, p0, Lnh/u;->z:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    invoke-virtual {p1}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V

    :cond_f9
    return v0
.end method

.method public final l(Landroid/content/Intent;Lng/e;)Z
    .registers 12

    const/4 v2, 0x3

    iput v2, p0, Lnh/u;->j:I

    const/4 v2, 0x0

    if-nez p2, :cond_1a

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    const-string v4, "channel"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-nez v3, :cond_1b

    return v2

    :cond_1a
    move-object v3, p2

    :cond_1b
    iput-object v3, p0, Lnh/u;->b:Lng/e;

    const-string v3, "show"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, Lng/h;

    iput-object v3, p0, Lnh/u;->d:Lng/h;

    const/4 v3, 0x0

    iput-object v3, p0, Lnh/u;->k:Lng/h;

    const-string v3, "bread"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/Bread;

    iput-object v3, p0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const-string v3, "mode"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    const/4 v8, 0x1

    if-nez v3, :cond_47

    iget-object v3, p0, Lnh/u;->d:Lng/h;

    if-nez v3, :cond_45

    :goto_43
    const/4 v3, 0x0

    goto :goto_4e

    :cond_45
    const/4 v3, 0x1

    goto :goto_4e

    :cond_47
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_45

    goto :goto_43

    :goto_4e
    iput v3, p0, Lnh/u;->c:I

    const-string v3, "shift"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long v6, v3, v5

    const-string v3, "flags"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    iget v1, p0, Lnh/u;->c:I

    iget-object v2, p0, Lnh/u;->b:Lng/e;

    iget-object v3, p0, Lnh/u;->d:Lng/h;

    iget-object v4, p0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lnh/u;->k(ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;IJ)Z

    return v8
.end method

.method public final m(Z)Lfg/c;
    .registers 10

    iget-object v0, p0, Lnh/u;->d:Lng/h;

    iget-object v1, p0, Lnh/u;->b:Lng/e;

    invoke-virtual {p0}, Lnh/u;->g()Z

    move-result v2

    if-eqz v2, :cond_1d

    if-nez v0, :cond_1d

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    iget-object v3, p0, Lnh/u;->b:Lng/e;

    const-wide/16 v5, 0x0

    const/4 v7, 0x4

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v0

    :cond_1d
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Lng/h;->x()Z

    move-result v2

    if-nez v2, :cond_3e

    iget-object p1, v0, Lng/h;->k:Lfg/c;

    if-nez p1, :cond_3d

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->f:Lah/v0;

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v1}, Lah/v0;->f(JLng/e;)Lfg/c;

    move-result-object p1

    iput-object p1, v0, Lng/h;->k:Lfg/c;

    :cond_3d
    return-object p1

    :cond_3e
    if-eqz p1, :cond_47

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object p1

    return-object p1

    :cond_47
    const/4 p1, 0x0

    return-object p1
.end method

###### Class nh.u.a (nh.u$a)
.class public final Lnh/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V
    .registers 48

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x8

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    move-object v4, v2

    goto :goto_b

    :cond_9
    move-object/from16 v4, p3

    :goto_b
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_12

    const-wide/16 v6, 0x0

    goto :goto_14

    :cond_12
    move-wide/from16 v6, p5

    :goto_14
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1a

    move-object v8, v2

    goto :goto_1c

    :cond_1a
    move-object/from16 v8, p7

    :goto_1c
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_22

    const/4 v9, 0x0

    goto :goto_24

    :cond_22
    move/from16 v9, p8

    :goto_24
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_2a

    const/4 v10, 0x0

    goto :goto_2c

    :cond_2a
    move/from16 v10, p9

    :goto_2c
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_32

    const/4 v0, 0x0

    goto :goto_34

    :cond_32
    move/from16 v0, p10

    :goto_34
    if-eqz p0, :cond_1d8

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_3e

    goto/16 :goto_1d8

    :cond_3e
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual/range {p2 .. p2}, Lng/e;->u()Z

    move-result v1

    const/4 v13, 0x1

    if-eqz v1, :cond_58

    new-instance v0, Lnh/p;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v10}, Lnh/p;-><init>(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZ)V

    invoke-static {v1, v13, v13, v0}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_58
    move-object/from16 v1, p0

    if-nez v10, :cond_12a

    invoke-static/range {p2 .. p2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v10

    if-eqz v10, :cond_12a

    invoke-virtual {v10}, Log/m;->a()Log/m$a;

    move-result-object v5

    iget-object v5, v5, Log/m$a;->b:Ljava/lang/Integer;

    if-eqz v5, :cond_12a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v16, Lag/g0;->a:J

    add-long v14, v14, v16

    const/16 v3, 0x3e8

    const-wide/16 v16, 0x0

    int-to-long v11, v3

    div-long/2addr v14, v11

    long-to-int v3, v14

    const/4 v14, 0x2

    div-int/2addr v3, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sget-wide v20, Lag/g0;->a:J

    add-long v18, v18, v20

    div-long v11, v18, v11

    long-to-int v12, v11

    invoke-static {v3, v12}, Luc/j;->w(II)Luc/f;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3, v5}, Luc/f;->a(I)Z

    move-result v3

    if-eqz v3, :cond_127

    new-instance v11, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f130450

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-direct {v11, v0, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v0, 0x7f13019a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0, v2, v14}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const v0, 0x7f130064

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v12, 0x3e8

    long-to-double v12, v12

    mul-double v2, v2, v12

    double-to-long v2, v2

    new-instance v12, Lag/a0;

    invoke-direct {v12, v2, v3}, Lag/a0;-><init>(J)V

    new-instance v0, Lnh/q;

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v9}, Lnh/q;-><init>(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;Z)V

    const v35, 0xbffe

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    move-object/from16 v34, v0

    move-object/from16 v18, v11

    move-object/from16 v32, v12

    invoke-static/range {v18 .. v35}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v0, 0x7f13045b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    new-instance v0, Ljg/y0;

    const/4 v2, 0x3

    invoke-direct {v0, v2, v10, v1}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v35, 0xfffe

    const/16 v32, 0x0

    move-object/from16 v34, v0

    invoke-static/range {v18 .. v35}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_127
    move-object/from16 v3, p2

    goto :goto_12e

    :cond_12a
    move-object/from16 v3, p2

    const-wide/16 v16, 0x0

    :goto_12e
    sget-object v5, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual/range {p4 .. p4}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v5

    if-nez v5, :cond_138

    iget-object v5, v3, Lng/e;->f:Lng/c;

    :cond_138
    invoke-static {v3, v5, v4}, Lah/d1;->d(Lng/e;Lng/c;Lng/h;)V

    const-string v5, "ext"

    invoke-virtual {v3, v5}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_144

    goto :goto_194

    :cond_144
    sget-object v5, Lkg/g3;->j1:Lkg/g3;

    invoke-virtual {v5, v13}, Lkg/g3;->l(Z)Z

    move-result v5

    const/4 v10, 0x4

    if-nez v5, :cond_15e

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->d:Lah/p2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lah/p2;->e(Lng/e;)I

    move-result v5

    if-ne v5, v10, :cond_15e

    goto :goto_194

    :cond_15e
    sget-object v5, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v5

    invoke-static {v3}, Log/a0;->l(Lng/e;)Log/a0$a;

    move-result-object v11

    if-eqz v11, :cond_179

    iget-object v11, v11, Log/a0$a;->m:Lag/z;

    if-eqz v11, :cond_179

    const-string v2, "cdc"

    invoke-virtual {v11, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :cond_179
    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    if-eqz v2, :cond_18c

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ne v2, v10, :cond_18c

    goto :goto_194

    :cond_18c
    sget-object v2, Lkg/g3;->k0:Lkg/g3;

    invoke-virtual {v2}, Lkg/g3;->p()I

    move-result v2

    if-ne v2, v10, :cond_1a8

    :goto_194
    if-nez p1, :cond_197

    goto :goto_198

    :cond_197
    const/4 v13, 0x0

    :goto_198
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Lnh/r;

    invoke-direct {v2, v4, v3, v13, v1}, Lnh/r;-><init>(Lng/h;Lng/e;ZLandroid/app/Activity;)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    if-eqz v9, :cond_1d8

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1a8
    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    move v10, v9

    move-object v9, v8

    move v8, v0

    new-instance v0, Lnh/s;

    move/from16 v2, p1

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v10}, Lnh/s;-><init>(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JILjava/util/Map;Z)V

    cmp-long v1, v11, v16

    if-gtz v1, :cond_1cd

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1cd
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1d8
    :goto_1d8
    return-void
.end method

###### Class nh.p (nh.p)
.class public final synthetic Lnh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lng/h;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:J

.field public final synthetic g:Ljava/util/Map;

.field public final synthetic h:Z

.field public final synthetic i:Z


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZ)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/p;->a:Landroid/app/Activity;

    iput p2, p0, Lnh/p;->b:I

    iput-object p3, p0, Lnh/p;->c:Lng/e;

    iput-object p4, p0, Lnh/p;->d:Lng/h;

    iput-object p5, p0, Lnh/p;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput-wide p6, p0, Lnh/p;->f:J

    iput-object p8, p0, Lnh/p;->g:Ljava/util/Map;

    iput-boolean p9, p0, Lnh/p;->h:Z

    iput-boolean p10, p0, Lnh/p;->i:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    const/4 v10, 0x0

    const/16 v11, 0x200

    iget-object v0, p0, Lnh/p;->a:Landroid/app/Activity;

    iget v1, p0, Lnh/p;->b:I

    iget-object v2, p0, Lnh/p;->c:Lng/e;

    iget-object v3, p0, Lnh/p;->d:Lng/h;

    iget-object v4, p0, Lnh/p;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-wide v5, p0, Lnh/p;->f:J

    iget-object v7, p0, Lnh/p;->g:Ljava/util/Map;

    iget-boolean v8, p0, Lnh/p;->h:Z

    iget-boolean v9, p0, Lnh/p;->i:Z

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class nh.q (nh.q)
.class public final synthetic Lnh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lng/h;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:J

.field public final synthetic g:Ljava/util/Map;

.field public final synthetic h:Z


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;Z)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/q;->a:Landroid/app/Activity;

    iput p2, p0, Lnh/q;->b:I

    iput-object p3, p0, Lnh/q;->c:Lng/e;

    iput-object p4, p0, Lnh/q;->d:Lng/h;

    iput-object p5, p0, Lnh/q;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput-wide p6, p0, Lnh/q;->f:J

    iput-object p8, p0, Lnh/q;->g:Ljava/util/Map;

    iput-boolean p9, p0, Lnh/q;->h:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    const/4 v10, 0x0

    const/16 v11, 0x200

    iget-object v0, p0, Lnh/q;->a:Landroid/app/Activity;

    iget v1, p0, Lnh/q;->b:I

    iget-object v2, p0, Lnh/q;->c:Lng/e;

    iget-object v3, p0, Lnh/q;->d:Lng/h;

    iget-object v4, p0, Lnh/q;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-wide v5, p0, Lnh/q;->f:J

    iget-object v7, p0, Lnh/q;->g:Ljava/util/Map;

    iget-boolean v8, p0, Lnh/q;->h:Z

    const/4 v9, 0x1

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class nh.u.b (nh.u$b)
.class public final Lnh/u$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Landroid/widget/FrameLayout;

.field public c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/SurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field public d:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/SurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lcom/google/android/exoplayer2/ui/SubtitleView;

.field public f:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/SurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field public g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

.field public h:Lcom/google/android/exoplayer/text/SubtitleLayout;

.field public final i:Lcc/n;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/u$b;->a:Landroid/app/Activity;

    const v0, 0x7f0a0e84

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    const v0, 0x7f0a12f7

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/ui/SubtitleView;

    iput-object p1, p0, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    new-instance p1, Lah/u3;

    const/4 v0, 0x6

    invoke-direct {p1, p0, v0}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lnh/u$b;->i:Lcc/n;

    return-void
.end method


# virtual methods
.method public final a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;
    .registers 2

    iget-object v0, p0, Lnh/u$b;->i:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    return-object v0
.end method

.method public final b()Landroid/view/SurfaceView;
    .registers 4

    iget-object v0, p0, Lnh/u$b;->c:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_d

    return-object v0

    :cond_d
    new-instance v0, Landroid/view/SurfaceView;

    iget-object v1, p0, Lnh/u$b;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object v2, Lcc/r;->a:Lcc/r;

    iget-object v2, p0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lnh/u$b;->c:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lnh/u$b;->d:Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_11

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lnh/u$b;->d:Ljava/lang/ref/WeakReference;

    iget-object v2, p0, Lnh/u$b;->f:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_23

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/SurfaceView;

    if-eqz v2, :cond_23

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_23
    iput-object v0, p0, Lnh/u$b;->f:Ljava/lang/ref/WeakReference;

    return-void
.end method
