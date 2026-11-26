###### Class sh.e3 (sh.e3)
.class public final Lsh/e3;
.super Lsh/d;


# instance fields
.field public final e:I

.field public final f:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .registers 6

    const-wide v0, 0x804c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x17

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput p1, p0, Lsh/e3;->e:I

    iput-object p2, p0, Lsh/e3;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d01c7

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 8

    const-wide v0, 0x805100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    const/4 v2, 0x0

    if-eqz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object p1, v2

    :goto_1d
    const v3, 0x7f0a0be3

    invoke-virtual {p1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v3, p0, Lsh/e3;->f:Ljava/lang/String;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_30

    goto :goto_31

    :cond_30
    move-object p1, v2

    :goto_31
    const v3, 0x7f0a039e

    invoke-virtual {p1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    sget-boolean v3, Lvh/m1;->a:Z

    const/4 v3, 0x1

    new-array v4, v3, [Landroid/view/View;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Lsh/c3;

    invoke-direct {v4, v0, v1, p0}, Lsh/c3;-><init>(JLsh/e3;)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_50

    goto :goto_51

    :cond_50
    move-object p1, v2

    :goto_51
    const v4, 0x7f0a039d

    invoke-virtual {p1, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-array v3, v3, [Landroid/view/View;

    aput-object p1, v3, v5

    invoke-static {v3}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v3, Lsh/d3;

    invoke-direct {v3, v0, v1, p0}, Lsh/d3;-><init>(JLsh/e3;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_6c

    move-object v2, p1

    :cond_6c
    invoke-virtual {v2}, Lsh/w4;->show()V

    return-void
.end method

###### Class sh.c3 (sh.c3)
.class public final synthetic Lsh/c3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Lsh/e3;


# direct methods
.method public synthetic constructor <init>(JLsh/e3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lsh/c3;->a:J

    iput-object p3, p0, Lsh/c3;->b:Lsh/e3;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    iget-wide v2, p0, Lsh/c3;->a:J

    add-long/2addr v2, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    cmp-long p1, v2, v0

    if-gez p1, :cond_5f

    iget-object p1, p0, Lsh/c3;->b:Lsh/e3;

    iget v0, p1, Lsh/e3;->e:I

    sget-object v1, Lkg/f3;->N:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_38

    const-string v3, ","

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-static {v2, v3, v4, v5}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    goto :goto_3a

    :cond_38
    sget-object v2, Ldc/u;->a:Ldc/u;

    :goto_3a
    check-cast v2, Ljava/util/Collection;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5c

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, ","

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_5c
    invoke-virtual {p1}, Lsh/d;->d()V

    :cond_5f
    return-void
.end method

###### Class sh.d3 (sh.d3)
.class public final synthetic Lsh/d3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Lsh/e3;


# direct methods
.method public synthetic constructor <init>(JLsh/e3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lsh/d3;->a:J

    iput-object p3, p0, Lsh/d3;->b:Lsh/e3;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 11

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    iget-wide v2, p0, Lsh/d3;->a:J

    add-long/2addr v2, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    cmp-long p1, v2, v0

    if-gez p1, :cond_66

    iget-object p1, p0, Lsh/d3;->b:Lsh/e3;

    iget v0, p1, Lsh/e3;->e:I

    sget-object v1, Lkg/f3;->N:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_38

    const-string v3, ","

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-static {v2, v3, v4, v5}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    goto :goto_3a

    :cond_38
    sget-object v2, Ldc/u;->a:Ldc/u;

    :goto_3a
    check-cast v2, Ljava/util/Collection;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5c

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, ","

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_5c
    sget-object v0, Lkg/f3;->O:Lcg/z;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lsh/d;->d()V

    :cond_66
    return-void
.end method
