###### Class vh.y0 (vh.y0)
.class public final Lvh/y0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lvh/y0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lvh/y0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lvh/y0;->a:Lvh/y0;

    return-void
.end method

.method public static a(ZLjg/u;)V
    .registers 10

    sget-object v0, Lcg/l;->k:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-eqz v0, :cond_25

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget v2, v0, Lcg/w;->a:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    const/4 v4, 0x3

    invoke-static {v4, v2, v3}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v6, v2, v4

    if-gez v6, :cond_26

    :cond_25
    move-object v0, v1

    :cond_26
    if-eqz v0, :cond_3d

    iget-object v2, v0, Lcg/w;->c:Ljava/util/Map;

    if-eqz v2, :cond_3d

    const-wide v3, 0xaf800000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :cond_3d
    if-eqz v1, :cond_49

    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Ljg/f;

    invoke-direct {v2, v1, v0}, Ljg/f;-><init>(Ljava/lang/String;Lcg/w;)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    :cond_49
    if-eqz v1, :cond_4f

    if-eqz p0, :cond_4e

    goto :goto_4f

    :cond_4e
    return-void

    :cond_4f
    :goto_4f
    new-instance p0, Lag/i;

    const/16 v2, 0x9

    invoke-direct {p0, v0, v1, p1, v2}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-wide v0, 0xad300000000L

    sget-object p0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xad700000000L

    invoke-static {v0, v1, p0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_1b

    return-object p1

    :cond_1b
    const-string p0, "http://"

    invoke-static {p0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 21

    move-object/from16 v0, p0

    sget-object v1, Lvh/y0;->a:Lvh/y0;

    and-int/lit8 v2, p3, 0x2

    if-eqz v2, :cond_a

    const/4 v2, 0x0

    goto :goto_c

    :cond_a
    move-object/from16 v2, p1

    :goto_c
    and-int/lit8 v4, p3, 0x4

    if-eqz v4, :cond_12

    const/4 v4, 0x0

    goto :goto_14

    :cond_12
    move-object/from16 v4, p2

    :goto_14
    and-int/lit8 v5, p3, 0x8

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1c

    const/4 v5, 0x0

    goto :goto_1d

    :cond_1c
    const/4 v5, 0x1

    :goto_1d
    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    const-wide v9, 0xb4600000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v9, 0xa

    if-eqz v5, :cond_52

    iget-object v5, v0, Log/a0$a;->d:Ljava/lang/String;

    const/16 v10, 0x20

    invoke-static {v5, v10}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_40

    invoke-static {v5}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_40

    goto :goto_41

    :cond_40
    const/4 v5, 0x0

    :goto_41
    if-eqz v5, :cond_52

    invoke-static {v9, v5}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_52

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_53

    :cond_52
    const/4 v5, 0x0

    :goto_53
    sget-object v10, Log/a0;->a:Log/a0;

    sget-object v10, Log/a0;->b:Ljava/lang/Object;

    if-nez v5, :cond_ee

    invoke-interface {v10, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_65

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v6

    goto :goto_69

    :cond_65
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    :goto_69
    move-object v11, v10

    check-cast v11, Ljava/lang/Iterable;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_75
    :goto_75
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Log/a0$a;

    invoke-static {v14, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_75

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_75

    :cond_8c
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v13, 0x0

    :goto_91
    if-ge v13, v11, :cond_e5

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, Log/a0$a;

    iget-object v15, v14, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    const/16 p1, 0x1

    const/4 v6, 0x0

    :goto_a4
    if-ge v6, v3, :cond_b4

    invoke-virtual {v15, v6}, Ljava/lang/String;->charAt(I)C

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Character;->isDigit(C)Z

    move-result v16

    if-eqz v16, :cond_b1

    goto :goto_b5

    :cond_b1
    add-int/lit8 v6, v6, 0x1

    goto :goto_a4

    :cond_b4
    const/4 v6, -0x1

    :goto_b5
    if-nez v6, :cond_e3

    iget-object v3, v14, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v14, 0x0

    :goto_be
    if-ge v14, v6, :cond_da

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-static {v15}, Ljava/lang/Character;->isDigit(C)Z

    move-result v15

    if-nez v15, :cond_d7

    invoke-virtual {v3, v7, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-wide v14, 0xb4800000000L

    invoke-static {v14, v15, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_da

    :cond_d7
    add-int/lit8 v14, v14, 0x1

    goto :goto_be

    :cond_da
    :goto_da
    invoke-static {v7, v3}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    move v5, v3

    :cond_e3
    const/4 v6, 0x1

    goto :goto_91

    :cond_e5
    const/16 p1, 0x1

    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_f0

    :cond_ee
    const/16 p1, 0x1

    :goto_f0
    if-nez v4, :cond_102

    if-nez v2, :cond_f6

    const/4 v2, 0x0

    goto :goto_103

    :cond_f6
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v3, v9, :cond_fd

    goto :goto_103

    :cond_fd
    invoke-virtual {v1, v2}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_103

    :cond_102
    move-object v2, v4

    :goto_103
    if-nez v2, :cond_110

    iget-object v1, v0, Log/a0$a;->l:Log/v;

    if-eqz v1, :cond_10b

    move-object v3, v1

    goto :goto_10c

    :cond_10b
    const/4 v3, 0x0

    :goto_10c
    invoke-virtual {v3}, Log/v;->b()Ljava/lang/String;

    move-result-object v2

    :cond_110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v10, Ljava/lang/Iterable;

    instance-of v2, v10, Ljava/util/Collection;

    if-eqz v2, :cond_135

    move-object v2, v10

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_135

    :cond_133
    const/4 v6, 0x0

    goto :goto_159

    :cond_135
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_139
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_133

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_155

    iget-object v3, v3, Log/a0$a;->d:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_155

    const/4 v3, 0x1

    goto :goto_156

    :cond_155
    const/4 v3, 0x0

    :goto_156
    if-eqz v3, :cond_139

    const/4 v6, 0x1

    :goto_159
    if-eqz v6, :cond_179

    sget-object v0, Lsc/d;->a:Lsc/d$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lsc/d;->b:Lsc/a;

    const/4 v2, 0x2

    const/16 v3, 0x63

    invoke-virtual {v0, v2, v3}, Lsc/d;->t(II)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_179
    return-object v1
.end method

.method public static e(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez p0, :cond_44

    sget-object p0, Lcg/l;->k:Lcg/l;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object p0

    if-eqz p0, :cond_29

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget v2, p0, Lcg/w;->a:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    const/4 v4, 0x3

    invoke-static {v4, v2, v3}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v6, v2, v4

    if-gez v6, :cond_2a

    :cond_29
    move-object p0, v1

    :cond_2a
    if-eqz p0, :cond_40

    iget-object p0, p0, Lcg/w;->c:Ljava/util/Map;

    if-eqz p0, :cond_40

    const-wide v2, 0xade00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_41

    :cond_40
    move-object p0, v1

    :goto_41
    if-nez p0, :cond_44

    goto :goto_6b

    :cond_44
    const-wide v2, 0xae500000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_59

    goto :goto_5a

    :cond_59
    move-object p0, v1

    :goto_5a
    if-eqz p0, :cond_6b

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-wide v1, 0xae700000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p0

    :cond_6b
    :goto_6b
    return-object v1
.end method


# virtual methods
.method public final b(Ljava/lang/String;Lah/c0;)V
    .registers 7

    const-wide v0, 0xb8c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xb9000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0, p1}, Lvh/y0;->c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3e

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_3e

    :cond_27
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Log/h0;

    const/16 v3, 0xc

    invoke-direct {v2, v3, p1, p2}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    return-void

    :cond_3e
    :goto_3e
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1}, Lah/c0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final f(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-static {p0, p1}, Lvh/y0;->c(Lvh/y0;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_10

    :catch_10
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
