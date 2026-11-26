###### Class jh.a0 (jh.a0)
.class public final Ljh/a0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Log/a0$a;

.field public final b:Lah/d5$a;

.field public final c:Lcc/n;

.field public final d:Ljh/j;

.field public final e:Ljh/j;

.field public final f:Ljh/j;

.field public final g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final h:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public k:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Log/a0$a;Lah/d5$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/a0;->a:Log/a0$a;

    iput-object p2, p0, Ljh/a0;->b:Lah/d5$a;

    new-instance p1, Lah/a3;

    const/4 p2, 0x7

    invoke-direct {p1, p2}, Lah/a3;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Ljh/a0;->c:Lcc/n;

    new-instance p1, Ljh/j;

    sget-object p2, Lng/j;->f:Lng/j;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iput-object p1, p0, Ljh/a0;->d:Ljh/j;

    new-instance v1, Ljh/j;

    invoke-direct {v1, v0, p2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iput-object v1, p0, Ljh/a0;->e:Ljh/j;

    new-instance v2, Ljh/j;

    invoke-direct {v2, v0, p2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iput-object v2, p0, Ljh/a0;->f:Ljh/j;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Ljh/a0;->g:Ljava/util/HashMap;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Ljh/a0;->h:Ljava/util/HashMap;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Ljh/a0;->i:Ljava/util/HashMap;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Ljh/a0;->j:Ljava/util/HashMap;

    sget-object p2, Ldc/w;->a:Ldc/w;

    iput-object p2, p0, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {}, Ljh/b0;->d()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 p2, 0x22f

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p1, Ljh/j;->g:Ljava/lang/Integer;

    const-string p2, "root_vod"

    const-string v0, "_bt"

    invoke-virtual {p1, v0, p2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljh/b0;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 p1, 0x331

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v1, Ljh/j;->g:Ljava/lang/Integer;

    const-string p1, "root_series"

    invoke-virtual {v1, v0, p1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p2, 0x7f130529

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 p1, 0x837

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v2, Ljh/j;->g:Ljava/lang/Integer;

    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;
    .registers 6

    const/16 v0, 0x3a

    invoke-static {p0, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_9

    return-object p0

    :cond_9
    const/4 v1, 0x1

    new-array v2, v1, [C

    const/4 v3, 0x0

    aput-char v0, v2, v3

    const/4 v0, 0x6

    invoke-static {p0, v2, v0}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    sget-object v1, Lvh/z;->b:Ljava/lang/String;

    if-eqz v1, :cond_25

    goto :goto_54

    :cond_25
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-static {v1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v3, "ui-lang"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_43

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    :cond_43
    sget-object v3, Lkg/g3;->m1:Lkg/g3;

    iget-object v3, v3, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_52

    move-object v1, v2

    :cond_52
    sput-object v1, Lvh/z;->b:Ljava/lang/String;

    :goto_54
    invoke-static {p0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5b

    return-object v0

    :cond_5b
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Landroid/util/JsonReader;->skipValue()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Ljh/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .registers 6

    if-nez p1, :cond_7

    if-nez p2, :cond_7

    if-nez p4, :cond_7

    goto :goto_3f

    :cond_7
    if-eqz p1, :cond_e

    const-string v0, "d-t"

    invoke-virtual {p0, v0, p1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    if-eqz p2, :cond_21

    const-string p1, "://"

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_1c

    const-string p1, "d-u"

    goto :goto_1e

    :cond_1c
    const-string p1, "d-k"

    :goto_1e
    invoke-virtual {p0, p1, p2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    if-eqz p3, :cond_28

    const-string p1, "d-d"

    invoke-virtual {p0, p1, p3}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_28
    if-eqz p4, :cond_3f

    invoke-interface {p4}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_3f

    :cond_31
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p4}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "http-h"

    invoke-virtual {p0, p2, p1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public static e(Ljava/lang/String;Log/a0$a;)Ljava/lang/String;
    .registers 6

    const-string v0, ""

    if-nez p1, :cond_8

    if-nez p0, :cond_7

    goto :goto_a

    :cond_7
    return-object p0

    :cond_8
    if-nez p0, :cond_b

    :goto_a
    return-object v0

    :cond_b
    const-string v1, "\\/"

    const-string v2, "/"

    const/4 v3, 0x0

    invoke-static {p0, v1, v2, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    const-string v1, "$"

    invoke-static {p0, v1, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p1, Log/a0$a;->h:Ljava/lang/String;

    if-nez v1, :cond_21

    move-object v1, v0

    :cond_21
    const-string v2, "${token}"

    invoke-static {p0, v2, v1, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    iget-object v1, p1, Log/a0$a;->f:Ljava/lang/String;

    if-nez v1, :cond_2c

    move-object v1, v0

    :cond_2c
    const-string v2, "${login}"

    invoke-static {p0, v2, v1, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Log/a0$a;->g:Ljava/lang/String;

    if-nez p1, :cond_37

    goto :goto_38

    :cond_37
    move-object v0, p1

    :goto_38
    const-string p1, "${password}"

    invoke-static {p0, p1, v0, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    :cond_3e
    return-object p0
.end method


# virtual methods
.method public final b(Ljh/j;Ljh/a0$b;Ljh/a0$b;Ljh/a0$b;)V
    .registers 14

    const/4 v0, 0x0

    if-eqz p2, :cond_7

    iget-object v1, p2, Ljh/a0$b;->b:Ljava/lang/String;

    if-nez v1, :cond_15

    :cond_7
    if-eqz p3, :cond_c

    iget-object v1, p3, Ljh/a0$b;->b:Ljava/lang/String;

    goto :goto_d

    :cond_c
    move-object v1, v0

    :goto_d
    if-nez v1, :cond_15

    if-eqz p4, :cond_14

    iget-object v1, p4, Ljh/a0$b;->b:Ljava/lang/String;

    goto :goto_15

    :cond_14
    move-object v1, v0

    :cond_15
    :goto_15
    iput-object v1, p1, Ljh/j;->i:Ljava/lang/String;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_1f

    iget-object v2, p2, Ljh/a0$b;->a:Ljava/lang/String;

    if-nez v2, :cond_2d

    :cond_1f
    if-eqz p3, :cond_24

    iget-object v2, p3, Ljh/a0$b;->a:Ljava/lang/String;

    goto :goto_25

    :cond_24
    move-object v2, v0

    :goto_25
    if-nez v2, :cond_2d

    if-eqz p4, :cond_2c

    iget-object v2, p4, Ljh/a0$b;->a:Ljava/lang/String;

    goto :goto_2d

    :cond_2c
    move-object v2, v0

    :cond_2d
    :goto_2d
    iput-object v2, v1, Lfg/c;->p:Ljava/lang/String;

    if-eqz p2, :cond_35

    iget-object v2, p2, Ljh/a0$b;->i:Ljava/lang/Object;

    if-nez v2, :cond_43

    :cond_35
    if-eqz p3, :cond_3a

    iget-object v2, p3, Ljh/a0$b;->i:Ljava/lang/Object;

    goto :goto_3b

    :cond_3a
    move-object v2, v0

    :goto_3b
    if-nez v2, :cond_43

    if-eqz p4, :cond_42

    iget-object v2, p4, Ljh/a0$b;->i:Ljava/lang/Object;

    goto :goto_43

    :cond_42
    move-object v2, v0

    :cond_43
    :goto_43
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    const/4 v4, 0x0

    if-eqz v3, :cond_b2

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_b2

    :cond_50
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_70

    goto :goto_78

    :cond_70
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_78
    const/16 v6, 0x20

    invoke-static {v5, v6}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v6

    if-eqz v6, :cond_ad

    iget-object v6, p0, Ljh/a0;->c:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ad

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v5, v7, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_8c

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    invoke-static {v5, v6, v4, v7}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_5d

    :cond_ad
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    :cond_b1
    move-object v2, v3

    :cond_b2
    :goto_b2
    invoke-virtual {p0, v2}, Ljh/a0;->d(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->c:Ljava/util/List;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_c0

    iget-object v2, p2, Ljh/a0$b;->c:Ljava/lang/String;

    if-nez v2, :cond_ce

    :cond_c0
    if-eqz p3, :cond_c5

    iget-object v2, p3, Ljh/a0$b;->c:Ljava/lang/String;

    goto :goto_c6

    :cond_c5
    move-object v2, v0

    :goto_c6
    if-nez v2, :cond_ce

    if-eqz p4, :cond_cd

    iget-object v2, p4, Ljh/a0$b;->c:Ljava/lang/String;

    goto :goto_ce

    :cond_cd
    move-object v2, v0

    :cond_ce
    :goto_ce
    iput-object v2, v1, Lfg/c;->b:Ljava/lang/String;

    if-eqz p2, :cond_d6

    iget-object v2, p2, Ljh/a0$b;->d:Ljava/lang/Object;

    if-nez v2, :cond_e4

    :cond_d6
    if-eqz p3, :cond_db

    iget-object v2, p3, Ljh/a0$b;->d:Ljava/lang/Object;

    goto :goto_dc

    :cond_db
    move-object v2, v0

    :goto_dc
    if-nez v2, :cond_e4

    if-eqz p4, :cond_e3

    iget-object v2, p4, Ljh/a0$b;->d:Ljava/lang/Object;

    goto :goto_e4

    :cond_e3
    move-object v2, v0

    :cond_e4
    :goto_e4
    invoke-virtual {p0, v2}, Ljh/a0;->d(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->d:Ljava/util/List;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_f2

    iget-object v2, p2, Ljh/a0$b;->e:Ljava/lang/Object;

    if-nez v2, :cond_100

    :cond_f2
    if-eqz p3, :cond_f7

    iget-object v2, p3, Ljh/a0$b;->e:Ljava/lang/Object;

    goto :goto_f8

    :cond_f7
    move-object v2, v0

    :goto_f8
    if-nez v2, :cond_100

    if-eqz p4, :cond_ff

    iget-object v2, p4, Ljh/a0$b;->e:Ljava/lang/Object;

    goto :goto_100

    :cond_ff
    move-object v2, v0

    :cond_100
    :goto_100
    invoke-virtual {p0, v2}, Ljh/a0;->d(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->e:Ljava/util/List;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_10e

    iget-object v2, p2, Ljh/a0$b;->f:Ljava/lang/Object;

    if-nez v2, :cond_11c

    :cond_10e
    if-eqz p3, :cond_113

    iget-object v2, p3, Ljh/a0$b;->f:Ljava/lang/Object;

    goto :goto_114

    :cond_113
    move-object v2, v0

    :goto_114
    if-nez v2, :cond_11c

    if-eqz p4, :cond_11b

    iget-object v2, p4, Ljh/a0$b;->f:Ljava/lang/Object;

    goto :goto_11c

    :cond_11b
    move-object v2, v0

    :cond_11c
    :goto_11c
    invoke-virtual {p0, v2}, Ljh/a0;->d(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->n:Ljava/util/List;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_12a

    iget-object v2, p2, Ljh/a0$b;->g:Ljava/lang/String;

    if-nez v2, :cond_138

    :cond_12a
    if-eqz p3, :cond_12f

    iget-object v2, p3, Ljh/a0$b;->g:Ljava/lang/String;

    goto :goto_130

    :cond_12f
    move-object v2, v0

    :goto_130
    if-nez v2, :cond_138

    if-eqz p4, :cond_137

    iget-object v2, p4, Ljh/a0$b;->g:Ljava/lang/String;

    goto :goto_138

    :cond_137
    move-object v2, v0

    :cond_138
    :goto_138
    if-eqz v2, :cond_145

    invoke-static {v2}, Lxc/k;->l(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    if-eqz v2, :cond_145

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    goto :goto_147

    :cond_145
    const-wide/16 v2, 0x0

    :goto_147
    iput-wide v2, v1, Lfg/c;->q:D

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_156

    iget-object v2, p2, Ljh/a0$b;->h:Ljava/lang/Integer;

    if-eqz v2, :cond_156

    :goto_151
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_169

    :cond_156
    if-eqz p3, :cond_15b

    iget-object v2, p3, Ljh/a0$b;->h:Ljava/lang/Integer;

    goto :goto_15c

    :cond_15b
    move-object v2, v0

    :goto_15c
    if-eqz v2, :cond_15f

    goto :goto_151

    :cond_15f
    if-eqz p4, :cond_164

    iget-object v2, p4, Ljh/a0$b;->h:Ljava/lang/Integer;

    goto :goto_165

    :cond_164
    move-object v2, v0

    :goto_165
    if-eqz v2, :cond_168

    goto :goto_151

    :cond_168
    const/4 v2, 0x0

    :goto_169
    iput v2, v1, Lfg/c;->f:I

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_178

    iget-object v2, p2, Ljh/a0$b;->j:Ljava/lang/Integer;

    if-eqz v2, :cond_178

    :goto_173
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_18b

    :cond_178
    if-eqz p3, :cond_17d

    iget-object v2, p3, Ljh/a0$b;->j:Ljava/lang/Integer;

    goto :goto_17e

    :cond_17d
    move-object v2, v0

    :goto_17e
    if-eqz v2, :cond_181

    goto :goto_173

    :cond_181
    if-eqz p4, :cond_186

    iget-object v2, p4, Ljh/a0$b;->j:Ljava/lang/Integer;

    goto :goto_187

    :cond_186
    move-object v2, v0

    :goto_187
    if-eqz v2, :cond_18a

    goto :goto_173

    :cond_18a
    const/4 v2, 0x0

    :goto_18b
    iput v2, v1, Lfg/c;->r:I

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_19a

    iget-object v2, p2, Ljh/a0$b;->k:Ljava/lang/Integer;

    if-eqz v2, :cond_19a

    :goto_195
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1ad

    :cond_19a
    if-eqz p3, :cond_19f

    iget-object v2, p3, Ljh/a0$b;->k:Ljava/lang/Integer;

    goto :goto_1a0

    :cond_19f
    move-object v2, v0

    :goto_1a0
    if-eqz v2, :cond_1a3

    goto :goto_195

    :cond_1a3
    if-eqz p4, :cond_1a8

    iget-object v2, p4, Ljh/a0$b;->k:Ljava/lang/Integer;

    goto :goto_1a9

    :cond_1a8
    move-object v2, v0

    :goto_1a9
    if-eqz v2, :cond_1ac

    goto :goto_195

    :cond_1ac
    const/4 v2, 0x0

    :goto_1ad
    int-to-long v2, v2

    const-wide/16 v5, 0x3e8

    mul-long v2, v2, v5

    iput-wide v2, v1, Lfg/c;->h:J

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_1bc

    iget-object v2, p2, Ljh/a0$b;->l:Ljava/lang/Boolean;

    if-nez v2, :cond_1ca

    :cond_1bc
    if-eqz p3, :cond_1c1

    iget-object v2, p3, Ljh/a0$b;->l:Ljava/lang/Boolean;

    goto :goto_1c2

    :cond_1c1
    move-object v2, v0

    :goto_1c2
    if-nez v2, :cond_1ca

    if-eqz p4, :cond_1c9

    iget-object v2, p4, Ljh/a0$b;->l:Ljava/lang/Boolean;

    goto :goto_1ca

    :cond_1c9
    move-object v2, v0

    :cond_1ca
    :goto_1ca
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d5

    const/16 v2, 0x12

    goto :goto_1d6

    :cond_1d5
    const/4 v2, 0x0

    :goto_1d6
    iput v2, v1, Lfg/c;->o:I

    if-eqz p2, :cond_1e3

    iget-object v1, p2, Ljh/a0$b;->m:Ljava/lang/Integer;

    if-eqz v1, :cond_1e3

    :goto_1de
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_1f5

    :cond_1e3
    if-eqz p3, :cond_1e8

    iget-object v1, p3, Ljh/a0$b;->m:Ljava/lang/Integer;

    goto :goto_1e9

    :cond_1e8
    move-object v1, v0

    :goto_1e9
    if-eqz v1, :cond_1ec

    goto :goto_1de

    :cond_1ec
    if-eqz p4, :cond_1f1

    iget-object v1, p4, Ljh/a0$b;->m:Ljava/lang/Integer;

    goto :goto_1f2

    :cond_1f1
    move-object v1, v0

    :goto_1f2
    if-eqz v1, :cond_1f5

    goto :goto_1de

    :cond_1f5
    :goto_1f5
    if-lez v4, :cond_1fc

    int-to-long v1, v4

    mul-long v1, v1, v5

    iput-wide v1, p1, Ljh/j;->h:J

    :cond_1fc
    if-eqz p2, :cond_202

    iget-object v1, p2, Ljh/a0$b;->o:Ljava/lang/String;

    if-nez v1, :cond_210

    :cond_202
    if-eqz p3, :cond_207

    iget-object v1, p3, Ljh/a0$b;->o:Ljava/lang/String;

    goto :goto_208

    :cond_207
    move-object v1, v0

    :goto_208
    if-nez v1, :cond_210

    if-eqz p4, :cond_20f

    iget-object v1, p4, Ljh/a0$b;->o:Ljava/lang/String;

    goto :goto_210

    :cond_20f
    move-object v1, v0

    :cond_210
    :goto_210
    if-eqz v1, :cond_217

    const-string v2, "trl"

    invoke-virtual {p1, v2, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_217
    if-eqz p2, :cond_21d

    iget-object v1, p2, Ljh/a0$b;->n:Ljava/lang/String;

    if-nez v1, :cond_22b

    :cond_21d
    if-eqz p3, :cond_222

    iget-object v1, p3, Ljh/a0$b;->n:Ljava/lang/String;

    goto :goto_223

    :cond_222
    move-object v1, v0

    :goto_223
    if-nez v1, :cond_22b

    if-eqz p4, :cond_22a

    iget-object v1, p4, Ljh/a0$b;->n:Ljava/lang/String;

    goto :goto_22b

    :cond_22a
    move-object v1, v0

    :cond_22b
    :goto_22b
    if-eqz v1, :cond_232

    const-string v2, "bdi"

    invoke-virtual {p1, v2, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_232
    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_23a

    iget-object v1, p2, Ljh/a0$b;->p:Ljava/lang/String;

    if-nez v1, :cond_248

    :cond_23a
    if-eqz p3, :cond_23f

    iget-object v1, p3, Ljh/a0$b;->p:Ljava/lang/String;

    goto :goto_240

    :cond_23f
    move-object v1, v0

    :goto_240
    if-nez v1, :cond_248

    if-eqz p4, :cond_247

    iget-object v1, p4, Ljh/a0$b;->p:Ljava/lang/String;

    goto :goto_248

    :cond_247
    move-object v1, v0

    :cond_248
    :goto_248
    iput-object v1, p1, Lfg/c;->s:Ljava/lang/String;

    if-eqz p2, :cond_253

    iget-object p2, p2, Ljh/a0$b;->q:Ljava/lang/String;

    if-nez p2, :cond_251

    goto :goto_253

    :cond_251
    move-object v0, p2

    goto :goto_25f

    :cond_253
    :goto_253
    if-eqz p3, :cond_258

    iget-object p2, p3, Ljh/a0$b;->q:Ljava/lang/String;

    goto :goto_259

    :cond_258
    move-object p2, v0

    :goto_259
    if-nez p2, :cond_251

    if-eqz p4, :cond_25f

    iget-object v0, p4, Ljh/a0$b;->q:Ljava/lang/String;

    :cond_25f
    :goto_25f
    iput-object v0, p1, Lfg/c;->t:Ljava/lang/String;

    return-void
.end method

.method public final d(Ljava/util/List;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_2a

    :cond_c
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const-string v2, ";"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljh/a0;->g:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_26

    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_27

    :cond_26
    move-object p1, v2

    :goto_27
    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_2a
    :goto_2a
    const/4 p1, 0x0

    return-object p1
.end method

.method public final f(Lag/c0;Ljava/io/BufferedReader;)Ljava/util/ArrayList;
    .registers 14

    const/4 v1, 0x3

    const/4 v2, 0x2

    :try_start_2
    new-instance v0, Lch/j;

    invoke-direct {v0, p0, v2}, Lch/j;-><init>(Ljava/lang/Object;I)V

    if-eqz p2, :cond_10

    invoke-virtual {v0, p2}, Lch/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e

    :catch_d
    move-exception v0

    move-object p1, v0

    goto :goto_2a

    :cond_10
    if-eqz p1, :cond_2e

    sget-object p2, Lbg/f;->a:Lbg/f;

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Lah/r4;

    invoke-direct {v9, v0, v1}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    const/16 v10, 0x3e

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v10}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_29} :catch_2e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_29} :catch_d

    goto :goto_2e

    :goto_2a
    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_2e
    :cond_2e
    :goto_2e
    new-array p1, v1, [Ljh/j;

    const/4 p2, 0x0

    iget-object v0, p0, Ljh/a0;->d:Ljh/j;

    aput-object v0, p1, p2

    const/4 p2, 0x1

    iget-object v0, p0, Ljh/a0;->e:Ljh/j;

    aput-object v0, p1, p2

    iget-object p2, p0, Ljh/a0;->f:Ljh/j;

    aput-object p2, p1, v2

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4d
    :goto_4d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljh/j;

    iget-object v1, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {v1}, Lag/y;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4d

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4d

    :cond_66
    return-object p2
.end method

###### Class jh.a0.a (jh.a0$a)
.class public final Ljh/a0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:Ljava/lang/String;

.field public d:Ljh/a0$b;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Ljh/a0$a;->a:I

    const-string v0, ""

    iput-object v0, p0, Ljh/a0$a;->g:Ljava/lang/String;

    return-void
.end method

###### Class jh.a0.b (jh.a0$b)
.class public final Ljh/a0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/Integer;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Integer;

.field public k:Ljava/lang/Integer;

.field public l:Ljava/lang/Boolean;

.field public m:Ljava/lang/Integer;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/String;

.field public q:Ljava/lang/String;

###### Class jh.a0.c (jh.a0$c)
.class public final Ljh/a0$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljh/a0$b;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/Object;

.field public j:Z

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Ljava/util/HashMap;


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Ljh/a0$c;->a:Ljava/lang/String;

    iget-object v1, p0, Ljh/a0$c;->b:Ljava/lang/String;

    const-string v2, ";cat="

    const-string v3, "}"

    const-string v4, "{name="

    invoke-static {v4, v0, v2, v1, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class jh.a0.d (jh.a0$d)
.class public final Ljh/a0$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:I

.field public b:Ljh/a0$b;

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Ljh/a0$d;->a:I

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Ljh/a0$d;->c:Ljava/lang/Object;

    return-void
.end method

###### Class jh.a0.e (jh.a0$e)
.class public final synthetic Ljh/a0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "e"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroid/util/JsonToken;->values()[Landroid/util/JsonToken;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    sput-object v0, Ljh/a0$e;->a:[I

    return-void
.end method
