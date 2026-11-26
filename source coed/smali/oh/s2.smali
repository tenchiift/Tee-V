###### Class oh.s2 (oh.s2)
.class public final Loh/s2;
.super Llh/b;


# static fields
.field public static final synthetic Z:I


# instance fields
.field public V:Loh/s2$a;

.field public W:Log/v;

.field public X:Ljava/lang/String;

.field public Y:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Llh/b;-><init>()V

    return-void
.end method

.method public static final T(Loh/s2;Ljava/lang/String;)Z
    .registers 14

    const-wide v2, 0x6c3b00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    const/4 v6, 0x1

    if-eqz v2, :cond_32

    const-wide v2, 0x6c7100000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Log/u;

    const/4 v0, 0x1

    invoke-direct {v3, v0}, Log/u;-><init>(I)V

    const/4 v4, 0x0

    const/16 v5, 0x8

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_32
    const-wide v3, 0x6c7a00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    const/16 v5, 0x3a

    if-eqz v3, :cond_75

    const/4 v3, 0x0

    const/4 v7, 0x0

    :goto_46
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v3, v8, :cond_57

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v8, v5, :cond_54

    add-int/lit8 v7, v7, 0x1

    :cond_54
    add-int/lit8 v3, v3, 0x1

    goto :goto_46

    :cond_57
    const/4 v3, 0x2

    if-gt v3, v7, :cond_75

    const/4 v3, 0x4

    if-ge v7, v3, :cond_75

    const-wide v3, 0x6c8f00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lag/e;

    const/4 v3, 0x2

    invoke-direct {v4, v3, p0, p1}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x4

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_75
    const/16 v3, 0x2f

    invoke-static {p1, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_ce

    const/16 v3, 0x2e

    invoke-static {p1, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_ce

    sget-object v3, Log/v;->p:Log/v$a;

    invoke-virtual {v3}, Log/v$a;->c()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_93
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ce

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/v;

    iget-object v8, v7, Log/v;->a:Ljava/lang/String;

    const-wide v9, 0x6c9500000000L

    invoke-static {v9, v10, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x6c9700000000L

    invoke-static {v10, v11, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v9, v10, v4}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, p1}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_93

    iget-object v0, v7, Log/v;->a:Ljava/lang/String;

    new-instance v4, Lch/g;

    const/4 v3, 0x4

    invoke-direct {v4, p0, v3}, Lch/g;-><init>(Ljava/lang/Object;I)V

    const/4 v5, 0x4

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_ce
    const-wide v7, 0x6c9800000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_10f

    const/4 v3, 0x0

    const/4 v7, 0x0

    :goto_df
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v3, v8, :cond_f4

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v8

    if-ltz v8, :cond_f1

    add-int/lit8 v7, v7, 0x1

    :cond_f1
    add-int/lit8 v3, v3, 0x1

    goto :goto_df

    :cond_f4
    const/4 v3, 0x5

    if-ne v7, v3, :cond_10f

    const-wide v3, 0x6c9c00000000L    # 5.89999709719984E-310

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lag/g;

    const/4 v3, 0x1

    invoke-direct {v4, v3, p0, p1}, Lag/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x4

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_10f
    const-wide v7, 0x6ca800000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_163

    const-wide v7, 0x6cb000000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_163

    const-wide v7, 0x6cb900000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_163

    const-wide v7, 0x6cc200000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_163

    const-wide v3, 0x6ccb00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lah/q;

    const/4 v3, 0x3

    invoke-direct {v4, v3, p1, p0}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x4

    const/4 v3, 0x0

    move-object v1, p1

    move-object v2, v0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_163
    sget-object v2, Log/v;->p:Log/v$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v7, 0x55d400000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v3, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v5, 0x0

    if-eqz v3, :cond_178

    :cond_175
    move-object v2, v5

    goto/16 :goto_1eb

    :cond_178
    invoke-virtual {v2}, Log/v$a;->c()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_184

    move-object v3, p1

    goto :goto_19c

    :cond_184
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-wide v7, 0x55d900000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x55e900000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_19c
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1a6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1bc

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Log/v;

    iget-object v9, v9, Log/v;->a:Ljava/lang/String;

    invoke-static {v9, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1a6

    goto :goto_1bd

    :cond_1bc
    move-object v8, v5

    :goto_1bd
    check-cast v8, Log/v;

    if-eqz v8, :cond_1c4

    iget-object v2, v8, Log/v;->a:Ljava/lang/String;

    goto :goto_1eb

    :cond_1c4
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1ce
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1e4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Log/v;

    iget-object v8, v8, Log/v;->j:Ljava/util/List;

    invoke-interface {v8, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1ce

    goto :goto_1e5

    :cond_1e4
    move-object v7, v5

    :goto_1e5
    check-cast v7, Log/v;

    if-eqz v7, :cond_175

    iget-object v2, v7, Log/v;->a:Ljava/lang/String;

    :goto_1eb
    if-eqz v2, :cond_1ff

    const-wide v3, 0x6ccf00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_1ff
    sget-object v2, Log/v;->p:Log/v$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v7, 0x55fa00000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v3, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v3, :cond_212

    :cond_210
    :goto_210
    move-object v2, v5

    goto :goto_23e

    :cond_212
    invoke-virtual {v2}, Log/v$a;->c()Ljava/util/Map;

    move-result-object v2

    const-wide v7, 0x55fe00000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_210

    const-wide v2, 0x560600000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_210

    const-wide v2, 0x560d00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_210

    :goto_23e
    if-eqz v2, :cond_24a

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Loh/s2;->b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V

    return v6

    :cond_24a
    return v4
.end method

.method public static final U(Loh/s2;Ljava/lang/String;)V
    .registers 8

    const-wide v0, 0x6bf600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_be

    const-wide v3, 0x6bfe00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_be

    const-wide v3, 0x6c0700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_be

    const-wide v3, 0x6c1000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_be

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Loh/s2;->V:Loh/s2$a;

    const/4 v3, 0x0

    if-nez v1, :cond_51

    const-wide v4, 0x6c1900000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v3

    :cond_51
    iget-object v1, v1, Loh/s2$a;->b:Landroid/widget/TextView;

    const-wide v4, 0x6c1b00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Loh/s2;->V:Loh/s2$a;

    if-nez p1, :cond_70

    const-wide v4, 0x6c2300000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object p1, v3

    :cond_70
    iget-object p1, p1, Loh/s2$a;->d:Landroid/widget/TextView;

    const-wide v4, 0x6c2500000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_82

    goto :goto_8b

    :cond_82
    const-wide v4, 0x6c2e00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_8b
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Loh/s2;->V:Loh/s2$a;

    if-nez p1, :cond_9b

    const-wide v4, 0x6c2f00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_9c

    :cond_9b
    move-object v3, p1

    :goto_9c
    iget-object p1, v3, Loh/s2$a;->f:Landroid/widget/TextView;

    const-wide v3, 0x6c3100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ae

    goto :goto_b7

    :cond_ae
    const-wide v0, 0x6c3a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_b7
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Loh/s2;->Y(Z)V

    :cond_be
    return-void
.end method

.method public static b0(Loh/s2;Ljava/lang/String;Ljava/lang/String;Log/u;Lpc/l;I)V
    .registers 13

    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_a

    new-instance p3, Log/p;

    const/4 v0, 0x6

    invoke-direct {p3, v0}, Log/p;-><init>(I)V

    :cond_a
    move-object v2, p3

    and-int/lit8 p3, p5, 0x8

    if-eqz p3, :cond_15

    new-instance p4, Log/y;

    const/4 p3, 0x2

    invoke-direct {p4, p3}, Log/y;-><init>(I)V

    :cond_15
    move-object v6, p4

    sget-object p3, Lfh/m;->a:Ljava/lang/Integer;

    if-eqz p3, :cond_1b

    return-void

    :cond_1b
    sget-object p3, Lah/e2;->a:Lah/e2;

    new-instance v1, Loh/k2;

    move-object v5, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Loh/k2;-><init>(Lpc/l;Ljava/lang/String;Ljava/lang/String;Loh/s2;Lpc/l;)V

    invoke-static {p3, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method


# virtual methods
.method public final P()Ljava/lang/String;
    .registers 4

    const-wide v0, 0x6e4600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final R()I
    .registers 2

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_10

    const v0, 0x7f0d01a5

    return v0

    :cond_10
    const v0, 0x7f0d01a4

    return v0
.end method

.method public final V()V
    .registers 12

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v0, p0, Loh/s2;->X:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v0

    invoke-static {v0, v1}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v0

    iget-object v2, p0, Loh/s2;->V:Loh/s2$a;

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v2, :cond_1d

    const-wide v5, 0x6db700000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v4

    :cond_1d
    iget-object v2, v2, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    const/16 v2, 0x20

    const/4 v5, 0x1

    if-eqz v0, :cond_11f

    iget-object v6, v0, Log/a0$a;->m:Lag/z;

    iget-object v7, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v7, :cond_36

    const-wide v7, 0x6db900000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v4

    :cond_36
    iget-object v7, v7, Loh/s2$a;->b:Landroid/widget/TextView;

    iget-object v8, v0, Log/a0$a;->e:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v7, :cond_4a

    const-wide v7, 0x6dbb00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v4

    :cond_4a
    iget-object v7, v7, Loh/s2$a;->d:Landroid/widget/TextView;

    iget-object v8, v0, Log/a0$a;->f:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v7, :cond_5e

    const-wide v7, 0x6dbd00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v4

    :cond_5e
    iget-object v7, v7, Loh/s2$a;->f:Landroid/widget/TextView;

    iget-object v8, v0, Log/a0$a;->g:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v7, :cond_72

    const-wide v7, 0x6dbf00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v4

    :cond_72
    iget-object v7, v7, Loh/s2$a;->h:Landroid/widget/TextView;

    iget-object v8, v0, Log/a0$a;->h:Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_7f

    iget-object v2, v0, Log/a0$a;->h:Ljava/lang/String;

    goto :goto_d2

    :cond_7f
    iget-object v8, v0, Log/a0$a;->l:Log/v;

    if-eqz v8, :cond_84

    goto :goto_85

    :cond_84
    move-object v8, v4

    :goto_85
    iget v8, v8, Log/v;->f:I

    and-int/2addr v8, v2

    if-ne v8, v2, :cond_d0

    const-wide v8, 0x6da700000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a0

    goto :goto_d2

    :cond_a0
    iget-object v2, v0, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_af

    const/16 v8, 0x3a

    invoke-static {v2, v8}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v2

    if-ne v2, v5, :cond_af

    iget-object v2, v0, Log/a0$a;->f:Ljava/lang/String;

    goto :goto_d2

    :cond_af
    iget-object v2, v0, Log/a0$a;->l:Log/v;

    if-eqz v2, :cond_b4

    goto :goto_b5

    :cond_b4
    move-object v2, v4

    :goto_b5
    iget-object v2, v2, Log/v;->a:Ljava/lang/String;

    const-wide v8, 0x6dab00000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    invoke-static {}, La8/d;->l()Ljava/lang/String;

    move-result-object v2

    goto :goto_d2

    :cond_cb
    invoke-static {}, La8/d;->k()Ljava/lang/String;

    move-result-object v2

    goto :goto_d2

    :cond_d0
    iget-object v2, v0, Log/a0$a;->h:Ljava/lang/String;

    :goto_d2
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Loh/s2;->W:Log/v;

    if-nez v2, :cond_e2

    const-wide v7, 0x6dc100000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v4

    :cond_e2
    iget-object v2, v2, Log/v;->n:Lpc/a;

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_ee
    :goto_ee
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/o;

    iget-object v8, v7, Log/o;->a:Ljava/lang/String;

    invoke-virtual {v6, v8}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_ee

    iget-object v9, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v9, :cond_115

    const-wide v9, 0x6dc500000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v9, v4

    :cond_115
    iget-object v9, v9, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-interface {v9, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ee

    :cond_11b
    invoke-virtual {p0, v1}, Loh/s2;->X(Z)V

    goto :goto_16a

    :cond_11f
    iget-object v6, p0, Loh/s2;->W:Log/v;

    if-nez v6, :cond_12c

    const-wide v6, 0x6dc700000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v4

    :cond_12c
    iget v6, v6, Log/v;->f:I

    and-int/2addr v6, v2

    if-ne v6, v2, :cond_16a

    iget-object v2, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v2, :cond_13e

    const-wide v6, 0x6dcb00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v4

    :cond_13e
    iget-object v2, v2, Loh/s2$a;->h:Landroid/widget/TextView;

    iget-object v6, p0, Loh/s2;->W:Log/v;

    if-nez v6, :cond_14d

    const-wide v6, 0x6dcd00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v4

    :cond_14d
    iget-object v6, v6, Log/v;->a:Ljava/lang/String;

    const-wide v7, 0x6dd100000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_163

    invoke-static {}, La8/d;->l()Ljava/lang/String;

    move-result-object v6

    goto :goto_167

    :cond_163
    invoke-static {}, La8/d;->k()Ljava/lang/String;

    move-result-object v6

    :goto_167
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_16a
    :goto_16a
    if-eqz v0, :cond_16f

    iget-object v2, v0, Log/a0$a;->i:Ljava/lang/String;

    goto :goto_170

    :cond_16f
    move-object v2, v4

    :goto_170
    iget-object v6, p0, Loh/s2;->W:Log/v;

    if-nez v6, :cond_17d

    const-wide v6, 0x6ddd00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v4

    :cond_17d
    iget-object v6, v6, Log/v;->a:Ljava/lang/String;

    const-wide v7, 0x6de100000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_197

    const-wide v6, 0x6de500000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_197
    iget-object v6, p0, Loh/s2;->W:Log/v;

    if-nez v6, :cond_1a4

    const-wide v6, 0x6de700000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v4

    :cond_1a4
    iget-object v6, v6, Log/v;->a:Ljava/lang/String;

    const-wide v7, 0x6deb00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1be

    const-wide v6, 0x6df000000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1be
    const/4 v6, -0x1

    if-eqz v0, :cond_1d5

    iget-object v7, p0, Loh/s2;->W:Log/v;

    if-nez v7, :cond_1ce

    const-wide v7, 0x6df200000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v4

    :cond_1ce
    iget-object v7, v7, Log/v;->h:[Ljava/lang/String;

    invoke-static {v7, v2}, Ldc/k;->y([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    goto :goto_1d6

    :cond_1d5
    const/4 v2, -0x1

    :goto_1d6
    if-eq v2, v6, :cond_1ea

    iget-object v6, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v6, :cond_1e5

    const-wide v6, 0x6df600000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v4

    :cond_1e5
    iget-object v6, v6, Loh/s2$a;->j:Landroid/widget/Spinner;

    invoke-virtual {v6, v2}, Landroid/widget/AdapterView;->setSelection(I)V

    :cond_1ea
    iget-object v6, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v6, :cond_1f7

    const-wide v6, 0x6df800000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1f8

    :cond_1f7
    move-object v4, v6

    :goto_1f8
    iget-object v3, v4, Loh/s2$a;->j:Landroid/widget/Spinner;

    new-instance v4, Loh/s2$b;

    invoke-direct {v4, v2, p0}, Loh/s2$b;-><init>(ILoh/s2;)V

    invoke-virtual {v3, v4}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    if-eqz v0, :cond_20a

    invoke-virtual {v0}, Log/a0$a;->b()Z

    move-result v0

    if-eqz v0, :cond_20b

    :cond_20a
    const/4 v1, 0x1

    :cond_20b
    invoke-virtual {p0, v1}, Loh/s2;->Y(Z)V

    return-void
.end method

.method public final W()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Loh/s2;->W:Log/v;

    const/4 v1, 0x0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_10

    const-wide v3, 0x6cd000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_10
    iget-object v0, v0, Log/v;->i:Ljava/util/Map;

    const-wide v3, 0x6cd400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_57

    iget-object v0, p0, Loh/s2;->W:Log/v;

    if-nez v0, :cond_30

    const-wide v3, 0x6cda00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_31

    :cond_30
    move-object v1, v0

    :goto_31
    iget v0, v1, Log/v;->f:I

    const/16 v1, 0x20

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_42

    const-wide v0, 0x6cde00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_42
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130449

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x6ce300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_57
    return-object v0
.end method

.method public final X(Z)V
    .registers 12

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_10

    const-wide v3, 0x6dfc00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_10
    iget-object v0, v0, Loh/s2$a;->l:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_1f

    const-wide v3, 0x6dfe00000000L    # 5.9751157482E-310

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_1f
    iget-object v3, v3, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    const-wide v5, 0x6e0000000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Log/z;

    const/4 v3, 0x3

    invoke-direct {v8, v3}, Log/z;-><init>(I)V

    const/16 v9, 0x1e

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_58

    iget-object p1, p0, Loh/s2;->V:Loh/s2$a;

    if-nez p1, :cond_4e

    const-wide v3, 0x6e0200000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_4f

    :cond_4e
    move-object v2, p1

    :goto_4f
    iget-object p1, v2, Loh/s2$a;->l:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Loh/s2;->Y(Z)V

    :cond_58
    return-void
.end method

.method public final Y(Z)V
    .registers 4

    iput-boolean p1, p0, Loh/s2;->Y:Z

    iget-object p1, p0, Loh/s2;->V:Loh/s2$a;

    if-nez p1, :cond_11

    const-wide v0, 0x6dfa00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x0

    :cond_11
    iget-object p1, p1, Loh/s2$a;->o:Landroid/view/View;

    iget-boolean v0, p0, Loh/s2;->Y:Z

    if-eqz v0, :cond_19

    const/4 v0, 0x0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x4

    :goto_1a
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final Z()V
    .registers 23

    move-object/from16 v0, p0

    iget-object v1, v0, Loh/s2;->W:Log/v;

    const/4 v2, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    if-nez v1, :cond_12

    const-wide v4, 0x6e0400000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v2

    :cond_12
    iget-object v1, v1, Log/v;->n:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_24

    goto :goto_25

    :cond_24
    move-object v1, v2

    :goto_25
    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_2a

    return-void

    :cond_2a
    new-instance v4, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130068

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x6e0900000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v6, 0x6

    invoke-direct {v4, v5, v2, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_95

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Log/o;

    iget-object v6, v0, Loh/s2;->V:Loh/s2$a;

    if-nez v6, :cond_64

    const-wide v6, 0x6e1800000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, v2

    :cond_64
    iget-object v6, v6, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iget-object v7, v5, Log/o;->b:Lpc/a;

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    new-instance v8, Ljh/u;

    const/4 v9, 0x2

    invoke-direct {v8, v5, v6, v0, v9}, Ljh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v21, 0xfffc

    move-object v5, v7

    const/4 v7, 0x0

    move-object/from16 v20, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_4b

    :cond_95
    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-wide v5, 0x6e1a00000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final a0()V
    .registers 10
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    iget-object v0, p0, Loh/s2;->W:Log/v;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_10

    const-wide v3, 0x6d0300000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_10
    iget-object v0, v0, Log/v;->g:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_16

    goto :goto_43

    :cond_16
    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_23

    const-wide v3, 0x6d0700000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_23
    iget-object v0, v0, Loh/s2$a;->j:Landroid/widget/Spinner;

    new-instance v3, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    iget-object v5, p0, Loh/s2;->W:Log/v;

    if-nez v5, :cond_38

    const-wide v5, 0x6d0900000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v5, v2

    :cond_38
    iget-object v5, v5, Log/v;->g:[Ljava/lang/String;

    const v6, 0x1090009

    invoke-direct {v3, v4, v6, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    :goto_43
    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_50

    const-wide v3, 0x6d0d00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_50
    iget-object v0, v0, Loh/s2$a;->a:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_5f

    const-wide v3, 0x6d1300000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_5f
    iget v3, v3, Log/v;->f:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-ne v3, v4, :cond_6a

    const/4 v3, 0x0

    goto :goto_6c

    :cond_6a
    const/16 v3, 0x8

    :goto_6c
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_7c

    const-wide v3, 0x6d1700000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_7c
    iget-object v0, v0, Loh/s2$a;->b:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_8b

    const-wide v3, 0x6d1900000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_8b
    iget-object v3, v3, Loh/s2$a;->a:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_a1

    const-wide v3, 0x6d1b00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_a1
    iget-object v0, v0, Loh/s2$a;->c:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_b0

    const-wide v3, 0x6d1d00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_b0
    iget v3, v3, Log/v;->f:I

    const/4 v4, 0x2

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_b8

    const/4 v3, 0x0

    goto :goto_ba

    :cond_b8
    const/16 v3, 0x8

    :goto_ba
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_ca

    const-wide v7, 0x6d2100000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_ca
    iget-object v0, v0, Loh/s2$a;->c:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_d9

    const-wide v7, 0x6d2300000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_d9
    iget-object v3, v3, Log/v;->i:Ljava/util/Map;

    const-wide v7, 0x6d2700000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_ed

    goto :goto_102

    :cond_ed
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v7, 0x7f130445

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x6d2e00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_102
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_112

    const-wide v7, 0x6d3d00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_112
    iget-object v0, v0, Loh/s2$a;->d:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_121

    const-wide v7, 0x6d3f00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_121
    iget-object v3, v3, Loh/s2$a;->c:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_137

    const-wide v7, 0x6d4100000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_137
    iget-object v0, v0, Loh/s2$a;->e:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_146

    const-wide v7, 0x6d4300000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_146
    iget v3, v3, Log/v;->f:I

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_14d

    const/4 v3, 0x0

    goto :goto_14f

    :cond_14d
    const/16 v3, 0x8

    :goto_14f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_15f

    const-wide v3, 0x6d4700000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_15f
    iget-object v0, v0, Loh/s2$a;->e:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_16e

    const-wide v3, 0x6d4900000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_16e
    iget-object v3, v3, Log/v;->i:Ljava/util/Map;

    const-wide v7, 0x6d4d00000000L    # 5.93755642269993E-310

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_182

    goto :goto_197

    :cond_182
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130447

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x6d5300000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_197
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_1a7

    const-wide v3, 0x6d6200000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_1a7
    iget-object v0, v0, Loh/s2$a;->f:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_1b6

    const-wide v3, 0x6d6400000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_1b6
    iget-object v3, v3, Loh/s2$a;->e:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_1cc

    const-wide v3, 0x6d6600000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_1cc
    iget-object v0, v0, Loh/s2$a;->g:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_1db

    const-wide v3, 0x6d6800000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_1db
    iget v3, v3, Log/v;->f:I

    const/4 v4, 0x4

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_1e2

    goto :goto_1f6

    :cond_1e2
    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_1ef

    const-wide v3, 0x6d6c00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_1ef
    iget v3, v3, Log/v;->f:I

    const/16 v4, 0x20

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_1f8

    :goto_1f6
    const/4 v3, 0x0

    goto :goto_1fa

    :cond_1f8
    const/16 v3, 0x8

    :goto_1fa
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_20a

    const-wide v3, 0x6d7000000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_20a
    iget-object v0, v0, Loh/s2$a;->g:Landroid/widget/TextView;

    invoke-virtual {p0}, Loh/s2;->W()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_220

    const-wide v3, 0x6d7200000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_220
    iget-object v0, v0, Loh/s2$a;->h:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_22f

    const-wide v3, 0x6d7400000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_22f
    iget-object v3, v3, Loh/s2$a;->g:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_245

    const-wide v3, 0x6d7600000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_245
    iget-object v0, v0, Loh/s2$a;->i:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_254

    const-wide v3, 0x6d7800000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_254
    iget v3, v3, Log/v;->f:I

    and-int/2addr v3, v5

    if-ne v3, v5, :cond_25b

    const/4 v3, 0x0

    goto :goto_25d

    :cond_25b
    const/16 v3, 0x8

    :goto_25d
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_26d

    const-wide v3, 0x6d7c00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_26d
    iget-object v0, v0, Loh/s2$a;->i:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_27c

    const-wide v3, 0x6d7e00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_27c
    iget-object v3, v3, Log/v;->i:Ljava/util/Map;

    const-wide v7, 0x6d8200000000L    # 5.94880300039204E-310

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_290

    goto :goto_2a5

    :cond_290
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130448

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x6d8a00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_2a5
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_2b5

    const-wide v3, 0x6d9900000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_2b5
    iget-object v0, v0, Loh/s2$a;->j:Landroid/widget/Spinner;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_2c4

    const-wide v3, 0x6d9b00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_2c4
    iget-object v3, v3, Loh/s2$a;->i:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_2da

    const-wide v3, 0x6d9d00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_2da
    iget-object v0, v0, Loh/s2$a;->k:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->W:Log/v;

    if-nez v3, :cond_2e9

    const-wide v3, 0x6d9f00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, v2

    :cond_2e9
    iget-object v3, v3, Log/v;->n:Lpc/a;

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2f8

    const/4 v5, 0x0

    :cond_2f8
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_308

    const-wide v3, 0x6da300000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_308
    iget-object v0, v0, Loh/s2$a;->l:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_317

    const-wide v3, 0x6da500000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_318

    :cond_317
    move-object v2, v3

    :goto_318
    iget-object v1, v2, Loh/s2$a;->k:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 14
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    const-wide v0, 0x6bca00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1, p2, p3}, Llh/b;->x(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_12

    return-object p2

    :cond_12
    iget-object p3, p0, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    sget-object v0, Log/a0;->a:Log/a0;

    if-eqz p3, :cond_26

    const-wide v0, 0x6bd300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_27

    :cond_26
    move-object v0, p2

    :goto_27
    invoke-static {v0}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v0

    if-nez v0, :cond_37

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    if-eqz p2, :cond_36

    invoke-virtual {p2}, Landroid/app/Activity;->finish()V

    :cond_36
    return-object p1

    :cond_37
    iput-object v0, p0, Loh/s2;->W:Log/v;

    if-eqz p3, :cond_49

    const-wide v0, 0x6bdc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_4a

    :cond_49
    move-object p3, p2

    :goto_4a
    iput-object p3, p0, Loh/s2;->X:Ljava/lang/String;

    new-instance p3, Loh/s2$a;

    invoke-direct {p3, p0, p1}, Loh/s2$a;-><init>(Loh/s2;Landroid/view/View;)V

    iput-object p3, p0, Loh/s2;->V:Loh/s2$a;

    invoke-virtual {p0}, Loh/s2;->a0()V

    invoke-virtual {p0}, Loh/s2;->V()V

    iget-object p3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez p3, :cond_66

    const-wide v0, 0x6be400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object p3, p2

    :cond_66
    iget-object p3, p3, Loh/s2$a;->b:Landroid/widget/TextView;

    iget-object v0, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_75

    const-wide v0, 0x6be600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, p2

    :cond_75
    iget-object v0, v0, Loh/s2$a;->d:Landroid/widget/TextView;

    iget-object v1, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v1, :cond_84

    const-wide v3, 0x6be800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, p2

    :cond_84
    iget-object v1, v1, Loh/s2$a;->f:Landroid/widget/TextView;

    iget-object v3, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v3, :cond_93

    const-wide v3, 0x6bea00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v3, p2

    :cond_93
    iget-object v3, v3, Loh/s2$a;->h:Landroid/widget/TextView;

    iget-object v4, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v4, :cond_a2

    const-wide v4, 0x6bec00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v4, p2

    :cond_a2
    iget-object v4, v4, Loh/s2$a;->i:Landroid/widget/TextView;

    iget-object v5, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v5, :cond_b1

    const-wide v5, 0x6bee00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v5, p2

    :cond_b1
    iget-object v5, v5, Loh/s2$a;->l:Landroid/widget/TextView;

    iget-object v6, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v6, :cond_c0

    const-wide v6, 0x6bf000000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v6, p2

    :cond_c0
    iget-object v6, v6, Loh/s2$a;->o:Landroid/view/View;

    iget-object v7, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v7, :cond_cf

    const-wide v7, 0x6bf200000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, p2

    :cond_cf
    iget-object v7, v7, Loh/s2$a;->p:Landroid/view/View;

    iget-object v8, p0, Loh/s2;->V:Loh/s2$a;

    if-nez v8, :cond_de

    const-wide v8, 0x6bf400000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_df

    :cond_de
    move-object p2, v8

    :goto_df
    iget-object p2, p2, Loh/s2$a;->n:Landroid/view/View;

    const/16 v2, 0x9

    new-array v2, v2, [Landroid/view/View;

    const/4 v8, 0x0

    aput-object p3, v2, v8

    const/4 p3, 0x1

    aput-object v0, v2, p3

    const/4 v0, 0x2

    aput-object v1, v2, v0

    const/4 v0, 0x3

    aput-object v3, v2, v0

    const/4 v0, 0x4

    aput-object v4, v2, v0

    const/4 v0, 0x5

    aput-object v5, v2, v0

    const/4 v0, 0x6

    aput-object v6, v2, v0

    const/4 v0, 0x7

    aput-object v7, v2, v0

    const/16 v0, 0x8

    aput-object p2, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_10b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_121

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget-boolean v1, Lvh/m1;->a:Z

    new-array v1, p3, [Landroid/view/View;

    aput-object v0, v1, v8

    invoke-static {v1}, Lvh/m1;->a([Landroid/view/View;)V

    goto :goto_10b

    :cond_121
    new-instance p2, Lah/a1;

    const/16 p3, 0xb

    invoke-direct {p2, p1, p3}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    invoke-static {p2}, Lvh/e;->b(Lpc/a;)V

    return-object p1
.end method

###### Class oh.s2.a (oh.s2$a)
.class public final Loh/s2$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/widget/TextView;

.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/widget/TextView;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroid/widget/Spinner;

.field public final k:Landroid/widget/TextView;

.field public final l:Landroid/widget/TextView;

.field public final m:Ljava/util/LinkedHashMap;

.field public final n:Landroid/view/View;

.field public final o:Landroid/view/View;

.field public final p:Landroid/view/View;


# direct methods
.method public constructor <init>(Loh/s2;Landroid/view/View;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide v3, 0x79d500000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v3, 0x7f0a0ef7

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const-wide v6, 0x79d700000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, v0, Loh/s2$a;->a:Landroid/widget/TextView;

    const v4, 0x7f0a0ef6

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const-wide v6, 0x79e900000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Loh/s2$a;->b:Landroid/widget/TextView;

    const v6, 0x7f0a0eef

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const-wide v7, 0x79fb00000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v0, Loh/s2$a;->c:Landroid/widget/TextView;

    const v7, 0x7f0a0eee

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const-wide v8, 0x7a0d00000000L

    invoke-static {v8, v9, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v7, Landroid/widget/TextView;

    iput-object v7, v0, Loh/s2$a;->d:Landroid/widget/TextView;

    const v8, 0x7f0a0ef1

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    const-wide v9, 0x7a1f00000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, v0, Loh/s2$a;->e:Landroid/widget/TextView;

    const v9, 0x7f0a0ef0

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    const-wide v10, 0x7a3100000000L

    invoke-static {v10, v11, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, v0, Loh/s2$a;->f:Landroid/widget/TextView;

    const v10, 0x7f0a0ef5

    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    const-wide v11, 0x7a4300000000L

    invoke-static {v11, v12, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v10, Landroid/widget/TextView;

    iput-object v10, v0, Loh/s2$a;->g:Landroid/widget/TextView;

    const v11, 0x7f0a0ef4

    invoke-virtual {v2, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    const-wide v12, 0x7a5500000000L

    invoke-static {v12, v13, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, v0, Loh/s2$a;->h:Landroid/widget/TextView;

    const v12, 0x7f0a0ef3

    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    const-wide v13, 0x7a6700000000L

    invoke-static {v13, v14, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v12, Landroid/widget/TextView;

    iput-object v12, v0, Loh/s2$a;->i:Landroid/widget/TextView;

    const v12, 0x7f0a0ef2

    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    const-wide v13, 0x7a7900000000L

    invoke-static {v13, v14, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v12, Landroid/widget/Spinner;

    iput-object v12, v0, Loh/s2$a;->j:Landroid/widget/Spinner;

    const v12, 0x7f0a0eed

    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    const-wide v13, 0x7a8b00000000L

    invoke-static {v13, v14, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v12, Landroid/widget/TextView;

    iput-object v12, v0, Loh/s2$a;->k:Landroid/widget/TextView;

    const v12, 0x7f0a0eec

    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    const-wide v13, 0x7a9d00000000L

    invoke-static {v13, v14, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v12, Landroid/widget/TextView;

    iput-object v12, v0, Loh/s2$a;->l:Landroid/widget/TextView;

    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v13, v0, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    const v13, 0x7f0a0366

    invoke-virtual {v2, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    const-wide v14, 0x7aaf00000000L

    invoke-static {v14, v15, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v13, v0, Loh/s2$a;->n:Landroid/view/View;

    const v14, 0x7f0a018b

    invoke-virtual {v2, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object v15, v12

    move-object/from16 v16, v13

    const-wide v12, 0x7ac100000000L

    invoke-static {v12, v13, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v14, v0, Loh/s2$a;->o:Landroid/view/View;

    const v12, 0x7f0a0f5c

    invoke-virtual {v2, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-wide v12, 0x7ad300000000L

    invoke-static {v12, v13, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v2, v0, Loh/s2$a;->p:Landroid/view/View;

    new-instance v5, Loh/l2;

    const/4 v12, 0x0

    invoke-direct {v5, v12, v0, v1}, Loh/l2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lah/u2;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v1, v0}, Lah/u2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Loh/q2;

    invoke-direct {v5, v3, v12}, Loh/q2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v6, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Loh/r2;

    invoke-direct {v5, v3, v12}, Loh/r2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v7, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lag/e;

    const/4 v5, 0x3

    invoke-direct {v3, v5, v1, v0}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lcom/applovin/impl/ya;

    invoke-direct {v6, v3, v4}, Lcom/applovin/impl/ya;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v8, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Loh/m2;

    invoke-direct {v6, v3, v12}, Loh/m2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v9, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lah/m3;

    const/4 v6, 0x5

    invoke-direct {v3, v6, v1, v0}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Ljg/f1;

    invoke-direct {v6, v3, v4}, Ljg/f1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Lcom/google/android/material/datepicker/o;

    const/4 v7, 0x2

    invoke-direct {v6, v3, v7}, Lcom/google/android/material/datepicker/o;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v11, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Loh/o2;

    invoke-direct {v3, v1, v12}, Loh/o2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v15, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-boolean v3, Lvh/m1;->a:Z

    invoke-static {}, Lvh/m1;->n()Z

    move-result v3

    if-eqz v3, :cond_197

    const/4 v3, 0x0

    :goto_194
    move-object/from16 v6, v16

    goto :goto_19a

    :cond_197
    const/16 v3, 0x8

    goto :goto_194

    :goto_19a
    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v3, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;

    invoke-direct {v3, v1, v4}, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v6, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Loh/p2;

    invoke-direct {v3, v12, v0, v1}, Loh/p2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v14, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;

    invoke-direct {v3, v1, v5}, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .registers 4

    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2c

    iget-object v0, p0, Loh/s2$a;->n:Landroid/view/View;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Loh/s2$a;->p:Landroid/view/View;

    if-nez v0, :cond_1d

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1d

    :cond_19
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_1d
    :goto_1d
    iget-object p1, p0, Loh/s2$a;->o:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_29
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_2c
    return-void
.end method

###### Class oh.s2.b (oh.s2$b)
.class public final Loh/s2$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/s2;


# direct methods
.method public constructor <init>(ILoh/s2;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Loh/s2$b;->a:I

    iput-object p2, p0, Loh/s2$b;->b:Loh/s2;

    return-void
.end method


# virtual methods
.method public final onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget p1, p0, Loh/s2$b;->a:I

    if-eq p3, p1, :cond_a

    iget-object p1, p0, Loh/s2$b;->b:Loh/s2;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Loh/s2;->Y(Z)V

    :cond_a
    return-void
.end method

.method public final onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

###### Class oh.k2 (oh.k2)
.class public final synthetic Loh/k2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpc/l;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Loh/s2;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lpc/l;Ljava/lang/String;Ljava/lang/String;Loh/s2;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/k2;->a:Lpc/l;

    iput-object p2, p0, Loh/k2;->b:Ljava/lang/String;

    iput-object p3, p0, Loh/k2;->c:Ljava/lang/String;

    iput-object p4, p0, Loh/k2;->d:Loh/s2;

    iput-object p5, p0, Loh/k2;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget-object v0, p0, Loh/k2;->a:Lpc/l;

    iget-object v6, p0, Loh/k2;->b:Ljava/lang/String;

    invoke-interface {v0, v6}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_71

    iget-object v4, p0, Loh/k2;->d:Loh/s2;

    iget-object v0, v4, Loh/s2;->W:Log/v;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_22

    const-wide v7, 0x6ecc00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_22
    iget-object v0, v0, Log/v;->a:Ljava/lang/String;

    iget-object v3, p0, Loh/k2;->c:Ljava/lang/String;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v4, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_3b

    const-wide v7, 0x6ed000000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v2

    :cond_3b
    iget-object v0, v0, Loh/s2$a;->p:Landroid/view/View;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    if-eqz v0, :cond_4d

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_4d
    new-instance v1, Loh/v2;

    iget-object v5, p0, Loh/k2;->e:Lpc/l;

    invoke-direct/range {v1 .. v6}, Loh/v2;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;Loh/s2;Lpc/l;Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    cmp-long v0, v7, v2

    if-gtz v0, :cond_66

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_71

    :cond_66
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_71
    :goto_71
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
