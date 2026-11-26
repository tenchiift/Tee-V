###### Class wh.p0 (wh.p0)
.class public final Lwh/p0;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwh/p0$a;
    }
.end annotation


# static fields
.field public static a:Lwh/s0;


# direct methods
.method public static a(Z)Z
    .registers 7

    sget-object v0, Lwh/a;->a:Lwh/t0;

    sget-object v0, Lwh/a;->a:Lwh/t0;

    const/4 v1, 0x0

    if-nez v0, :cond_3e

    if-eqz p0, :cond_98

    sget-object p0, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {p0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_19

    sget-object p0, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {p0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_98

    :cond_19
    sget-object p0, Lwh/p0$a;->c:Lcg/z;

    invoke-virtual {p0}, Lcg/z;->d()I

    move-result p0

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int v0, v2

    add-int/2addr p0, v0

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v0, 0x3e8

    int-to-long v4, v0

    div-long/2addr v2, v4

    long-to-int v0, v2

    if-le p0, v0, :cond_98

    goto :goto_96

    :cond_3e
    iget p0, v0, Lwh/t0;->c:I

    if-gtz p0, :cond_43

    goto :goto_98

    :cond_43
    iget-object p0, v0, Lwh/t0;->b:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4c

    goto :goto_98

    :cond_4c
    iget p0, v0, Lwh/t0;->e:I

    iget v2, v0, Lwh/t0;->c:I

    if-lt p0, v2, :cond_53

    goto :goto_98

    :cond_53
    sget-object p0, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iget-object v2, v0, Lwh/t0;->b:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    iget v3, v0, Lwh/t0;->c:I

    iget v0, v0, Lwh/t0;->e:I

    sub-int/2addr v3, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v2, v0}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_7e

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7e

    goto :goto_98

    :cond_7e
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_82
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwh/t0$d;

    iget-object v2, v2, Lwh/t0$d;->a:Ljava/lang/String;

    invoke-static {v2, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_82

    :goto_96
    const/4 p0, 0x1

    return p0

    :cond_98
    :goto_98
    return v1
.end method

.method public static b()V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x0

    invoke-static {v0}, Lwh/p0;->a(Z)Z

    move-result v0

    sget-object v1, Lwh/p0$a;->c:Lcg/z;

    if-eqz v0, :cond_1c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/16 v0, 0x3e8

    int-to-long v4, v0

    div-long/2addr v2, v4

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    invoke-virtual {v1, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Ldh/j;->g()V

    :cond_2d
    return-void
.end method

###### Class wh.p0.a (wh.p0$a)
.class public final Lwh/p0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final a:Lcg/z;

.field public static final b:Lcg/z;

.field public static final c:Lcg/z;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    new-instance v0, Lcg/z;

    const/4 v7, 0x0

    const/16 v8, 0x5fe

    const-string v1, "account/login"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v8}, Lcg/z;-><init>(Ljava/lang/String;ZLpc/a;ZLpc/a;ZLpc/a;I)V

    sput-object v0, Lwh/p0$a;->a:Lcg/z;

    new-instance v1, Lcg/z;

    const/4 v8, 0x0

    const/16 v9, 0x5fe

    const-string v2, "account/pass"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v9}, Lcg/z;-><init>(Ljava/lang/String;ZLpc/a;ZLpc/a;ZLpc/a;I)V

    sput-object v1, Lwh/p0$a;->b:Lcg/z;

    new-instance v2, Lcg/z;

    const/4 v9, 0x0

    const/16 v10, 0x5fe

    const-string v3, "account/pst"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v10}, Lcg/z;-><init>(Ljava/lang/String;ZLpc/a;ZLpc/a;ZLpc/a;I)V

    sput-object v2, Lwh/p0$a;->c:Lcg/z;

    return-void
.end method
