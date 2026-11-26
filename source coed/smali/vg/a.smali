###### Class vg.a (vg.a)
.class public final Lvg/a;
.super Lvg/x;


# instance fields
.field public final u:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p0, v0, v0, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    iput-boolean p1, p0, Lvg/a;->u:Z

    return-void
.end method


# virtual methods
.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x54d400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    move-object v0, v1

    :goto_11
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_16

    goto :goto_4f

    :cond_16
    if-nez p1, :cond_3f

    new-instance p1, Ljh/f0;

    invoke-direct {p1, v1}, Ljh/f0;-><init>(Ljava/util/Map;)V

    const-wide v3, 0x54d800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-string v2, ".xml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_3f
    iget-object v0, p1, Ljh/j;->l:Ljava/lang/String;

    if-eqz v0, :cond_4f

    new-instance v0, Ljh/f0;

    invoke-direct {v0, v1}, Ljh/f0;-><init>(Ljava/util/Map;)V

    iget-object v1, p2, Lah/d5$a;->d:Ljava/lang/String;

    invoke-virtual {v0, p2, v1, p1}, Ljh/f0;->d(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_4f
    :goto_4f
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public final O()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final R()Landroid/net/Uri;
    .registers 8

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    new-instance v2, Lah/y0;

    const/16 v3, 0xc

    invoke-direct {v2, p0, v3}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lcc/n;

    invoke-direct {v3, v2}, Lcc/n;-><init>(Lpc/a;)V

    iget-boolean v2, p0, Lvg/a;->u:Z

    const/4 v4, 0x4

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const-string v6, ".m3u8"

    if-eqz v2, :cond_48

    const-wide v2, 0x540700000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v2, 0x541300000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_48
    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_74

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v4, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v2, 0x541800000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_74
    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-wide v2, 0x542100000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lstudio/scillarium/ottnavigator/a;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ac

    const-wide v2, 0x542400000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v2, 0x543000000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_ac
    const-wide v2, 0x543900000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v2, 0x544500000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final V(Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    iget-boolean v1, p0, Lvg/a;->u:Z

    const/4 v2, 0x2

    if-eqz v1, :cond_2e

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-wide v3, 0x54ea00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v1, Ljava/lang/String;

    const/16 v3, 0x2e

    invoke-static {v3, v1, v1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_38

    :cond_2e
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_38
    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 8

    const-wide v0, 0x544e00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    if-nez p1, :cond_18

    const-wide v0, 0x545600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_18
    invoke-virtual {p0, p1}, Lvg/a;->V(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x2

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "http://"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    if-eqz v3, :cond_4c

    invoke-virtual {v0, v3}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_4c
    sget-object v3, Lkg/g3;->z3:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-string v3, "ts"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    const-wide v3, 0x545700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_73

    :cond_67
    const-wide v3, 0x546200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    :goto_73
    if-eqz p1, :cond_81

    const-wide v3, 0x546900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_81
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x546f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1
.end method

.method public final h(Lhh/o;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x549f00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, p0, Lvg/a;->u:Z

    if-eqz v0, :cond_1c

    const-wide v0, 0x54a500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1c
    invoke-super {p0, p1}, Lvg/x;->h(Lhh/o;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 12

    const-wide v0, 0x547d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x548500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    if-nez p1, :cond_20

    const-wide p1, 0x548a00000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_20
    invoke-virtual {p0, p1}, Lvg/a;->V(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x2

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget v4, p2, Lng/h;->c:I

    int-to-long v4, v4

    int-to-long v6, p3

    add-long/2addr v4, v6

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v6, "http://"

    invoke-direct {p3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p3

    if-eqz v3, :cond_59

    invoke-virtual {p3, v3}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_59
    sget-object v0, Lkg/g3;->z3:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ts"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8a

    invoke-virtual {p2}, Lng/h;->q()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "archive-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ".m3u8"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_a0

    :cond_8a
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "timeshift_abs-"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".ts"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    :goto_a0
    if-eqz p1, :cond_ae

    const-wide v0, 0x548b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_ae
    invoke-virtual {p3}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide p2, 0x549100000000L

    invoke-static {p2, p3, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1
.end method
