###### Class ng.e (ng.e)
.class public final Lng/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Lng/c;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public final i:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public transient j:D

.field public k:Z

.field public l:J

.field public m:I

.field public n:Z

.field public o:I

.field public p:I

.field public transient q:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lfg/c;",
            ">;"
        }
    .end annotation
.end field

.field public transient r:Lng/c;

.field public transient s:I

.field public transient t:J

.field public transient u:Lah/m1;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lng/e;->a:Ljava/lang/String;

    iput-object v0, p0, Lng/e;->c:Ljava/lang/String;

    new-instance v0, Lag/z;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    iput-object v0, p0, Lng/e;->i:Lag/z;

    const v0, 0x7fffffff

    iput v0, p0, Lng/e;->o:I

    const/4 v0, -0x1

    iput v0, p0, Lng/e;->s:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lng/e;->i:Lag/z;

    invoke-virtual {v0, p1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lng/e;->i:Lag/z;

    if-eqz p2, :cond_f

    invoke-static {p2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_f

    :cond_b
    invoke-virtual {v0, p1, p2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_f
    :goto_f
    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 7

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->a0:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkg/g3$a;->n(Lkg/g3$a;Ljava/lang/String;)Lvh/c0$b;

    move-result-object v1

    sget-object v3, Lkg/g3;->c0:Lkg/g3;

    invoke-virtual {v3, v2}, Lkg/g3;->l(Z)Z

    move-result v3

    sget-object v4, Lkg/g3;->b0:Lkg/g3;

    invoke-virtual {v4, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkg/g3$a;->n(Lkg/g3$a;Ljava/lang/String;)Lvh/c0$b;

    move-result-object v0

    invoke-static {p0, p1, v1, v3, v0}, Lvh/c0;->a(Lng/e;Ljava/lang/Object;Lvh/c0$b;ZLvh/c0$b;)I

    move-result p1

    return p1
.end method

.method public final displayName()Ljava/lang/String;
    .registers 5

    sget-boolean v0, Ljg/d;->a:Z

    if-eqz v0, :cond_17

    const-wide v0, 0x12ac00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v0, p0, Lng/e;->p:I

    const-string v1, "Sample channel "

    invoke-static {v0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_17
    iget-object v0, p0, Lng/e;->c:Ljava/lang/String;

    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v1

    if-nez v1, :cond_22

    goto :goto_59

    :cond_22
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v1, Lah/e2;->b:Z

    if-eqz v1, :cond_2c

    goto :goto_59

    :cond_2c
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-nez v1, :cond_39

    goto :goto_59

    :cond_39
    sget-object v1, Lkg/g3;->R2:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_43

    goto :goto_59

    :cond_43
    iget v1, p0, Lng/e;->m:I

    const/4 v3, 0x0

    invoke-static {v1, v3}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v1

    if-nez v1, :cond_4d

    goto :goto_59

    :cond_4d
    sget-object v3, Lah/e2;->d:Lah/p2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v3

    array-length v3, v3

    if-ne v3, v2, :cond_5a

    :goto_59
    return-object v0

    :cond_5a
    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    const-string v2, " ("

    const-string v3, ")"

    invoke-static {v0, v2, v1, v3}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_1e

    const-class v0, Lng/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_1e

    :cond_13
    iget-object v0, p0, Lng/e;->a:Ljava/lang/String;

    check-cast p1, Lng/e;

    iget-object p1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1e
    :goto_1e
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final k()Z
    .registers 2

    iget-boolean v0, p0, Lng/e;->k:Z

    return v0
.end method

.method public final p()J
    .registers 6

    iget-boolean v0, p0, Lng/e;->k:Z

    if-nez v0, :cond_e

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    return-wide v0

    :cond_e
    iget-wide v0, p0, Lng/e;->l:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_23

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lng/e;->l:J

    sub-long/2addr v0, v2

    return-wide v0

    :cond_23
    invoke-static {p0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    if-eqz v0, :cond_40

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    invoke-virtual {v0}, Log/m;->d()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    return-wide v1

    :cond_40
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final q()Lah/m1;
    .registers 7

    iget-object v0, p0, Lng/e;->u:Lah/m1;

    if-eqz v0, :cond_14

    iget-wide v1, p0, Lng/e;->t:J

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->i:Lah/v1;

    iget-wide v3, v3, Lah/v1;->e:J

    cmp-long v5, v1, v3

    if-ltz v5, :cond_14

    return-object v0

    :cond_14
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    iget-object v1, v0, Lah/v1;->b:Lag/z;

    iget-object v2, p0, Lng/e;->a:Ljava/lang/String;

    new-instance v3, Lah/o1;

    const/4 v4, 0x0

    invoke-direct {v3, v4, p0}, Lah/o1;-><init>(ILng/e;)V

    invoke-virtual {v1, v2, v3}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/m1;

    iget-wide v2, v0, Lah/v1;->e:J

    iput-wide v2, p0, Lng/e;->t:J

    iput-object v1, p0, Lng/e;->u:Lah/m1;

    return-object v1
.end method

.method public final r()Z
    .registers 4

    const-string v0, "a"

    invoke-virtual {p0, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    return v1

    :cond_10
    iget-object v0, p0, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_17

    iget-object v0, v0, Lng/c;->a:Log/i;

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    sget-object v2, Log/i;->i:Log/i;

    if-ne v0, v2, :cond_1d

    return v1

    :cond_1d
    const-string v0, "p_k"

    invoke-virtual {p0, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    return v1

    :cond_26
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Lng/e;->a:Ljava/lang/String;

    iget-object v1, p0, Lng/e;->f:Lng/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v1, v2

    :goto_b
    iget-object v3, p0, Lng/e;->c:Ljava/lang/String;

    iget-boolean v4, p0, Lng/e;->k:Z

    const-string v5, ""

    if-eqz v4, :cond_16

    const-string v4, "A"

    goto :goto_17

    :cond_16
    move-object v4, v5

    :goto_17
    iget-boolean v6, p0, Lng/e;->n:Z

    if-eqz v6, :cond_1e

    const-string v6, "N"

    goto :goto_1f

    :cond_1e
    move-object v6, v5

    :goto_1f
    iget-object v7, p0, Lng/e;->h:Ljava/lang/String;

    if-eqz v7, :cond_29

    const-string v5, "epg#"

    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_29
    invoke-static {p0}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v7

    if-eqz v7, :cond_39

    iget-object v7, v7, Log/m;->a:Log/a0$a;

    if-eqz v7, :cond_34

    goto :goto_35

    :cond_34
    move-object v7, v2

    :goto_35
    if-eqz v7, :cond_39

    iget-object v2, v7, Log/a0$a;->d:Ljava/lang/String;

    :cond_39
    const-string v7, " ["

    const-string v8, "]/["

    const-string v9, "Channel "

    invoke-static {v9, v0, v7, v1, v8}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-static {v0, v3, v1, v4, v6}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, " of "

    invoke-static {v0, v5, v1, v2}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()Z
    .registers 4

    sget-object v0, Lah/x3;->a:Lcc/n;

    const/4 v0, 0x1

    invoke-static {v0}, Lah/x3;->c(I)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2f

    :cond_a
    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v1, v1, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_2e

    :cond_19
    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v1, v1, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    goto :goto_2f

    :cond_28
    invoke-virtual {p0}, Lng/e;->r()Z

    move-result v1

    if-eqz v1, :cond_2f

    :goto_2e
    return v0

    :cond_2f
    :goto_2f
    const/4 v0, 0x0

    return v0
.end method

.method public final v(Lng/c;)I
    .registers 5

    if-nez p1, :cond_5

    iget-object v0, p0, Lng/e;->f:Lng/c;

    goto :goto_6

    :cond_5
    move-object v0, p1

    :goto_6
    iget v1, p0, Lng/e;->s:I

    if-ltz v1, :cond_17

    iget-object v1, p0, Lng/e;->r:Lng/c;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget p1, p0, Lng/e;->s:I

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_17
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    if-nez p1, :cond_22

    iget-object p1, p0, Lng/e;->f:Lng/c;

    :cond_22
    const/4 v1, 0x0

    const/16 v2, 0x3e

    invoke-static {v0, p1, v1, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_34

    const p1, 0x7fffffff

    return p1

    :cond_34
    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final w(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    if-eqz p1, :cond_43

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_43

    :cond_9
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-gt v2, p2, :cond_37

    if-nez v3, :cond_18

    move v4, v2

    goto :goto_19

    :cond_18
    move v4, p2

    :goto_19
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v4

    if-gtz v4, :cond_27

    const/4 v4, 0x1

    goto :goto_28

    :cond_27
    const/4 v4, 0x0

    :goto_28
    if-nez v3, :cond_31

    if-nez v4, :cond_2e

    const/4 v3, 0x1

    goto :goto_12

    :cond_2e
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_31
    if-nez v4, :cond_34

    goto :goto_37

    :cond_34
    add-int/lit8 p2, p2, -0x1

    goto :goto_12

    :cond_37
    :goto_37
    add-int/2addr p2, v0

    invoke-interface {p1, v2, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lng/e;->a:Ljava/lang/String;

    return-void

    :cond_43
    :goto_43
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_4a

    goto :goto_52

    :cond_4a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_52
    iput-object p2, p0, Lng/e;->a:Ljava/lang/String;

    return-void
.end method

.method public final x(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_13

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_13

    :cond_9
    iget-object v0, p0, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    iput-object p1, p0, Lng/e;->d:Ljava/lang/String;

    :cond_13
    :goto_13
    return-void
.end method
