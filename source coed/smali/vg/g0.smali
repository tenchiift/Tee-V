###### Class vg.g0 (vg.g0)
.class public final Lvg/g0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Log/a0$a;

.field public b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Ljava/net/HttpCookie;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Lvg/o0;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/Integer;

.field public p:Ljava/lang/String;

.field public final q:Ljava/util/concurrent/locks/ReentrantLock;

.field public volatile r:J

.field public s:Z

.field public final t:Lcc/n;


# direct methods
.method public constructor <init>(Log/a0$a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    sget-object v0, Lvh/z;->b:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_34

    :cond_5
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-static {v0}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v2, "ui-lang"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_23

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    :cond_23
    sget-object v2, Lkg/g3;->m1:Lkg/g3;

    iget-object v2, v2, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_32

    move-object v0, v1

    :cond_32
    sput-object v0, Lvh/z;->b:Ljava/lang/String;

    :goto_34
    const-wide v1, 0x349c00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x34a300000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x34a800000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/g0;->a:Log/a0$a;

    iput-object p2, p0, Lvg/g0;->b:Ljava/lang/String;

    iput-object p3, p0, Lvg/g0;->c:Ljava/lang/String;

    iput-object p4, p0, Lvg/g0;->d:Ljava/lang/String;

    iput-object p5, p0, Lvg/g0;->e:Ljava/lang/String;

    iput-object v0, p0, Lvg/g0;->f:Ljava/lang/String;

    iput-object p6, p0, Lvg/g0;->g:Ljava/lang/String;

    iput-object p7, p0, Lvg/g0;->h:Ljava/lang/String;

    iput-object p8, p0, Lvg/g0;->i:Ljava/lang/String;

    iput-object p10, p0, Lvg/g0;->j:Ljava/lang/String;

    iput-object p11, p0, Lvg/g0;->k:Ljava/lang/String;

    new-instance p1, Lag/z;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Lag/z;-><init>(I)V

    iput-object p1, p0, Lvg/g0;->l:Lag/z;

    new-instance p1, Lvg/o0;

    invoke-direct {p1, p9}, Lvg/o0;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lvg/g0;->m:Lvg/o0;

    const-wide p1, 0x34b100000000L

    invoke-static {p1, p2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lvg/g0;->p:Ljava/lang/String;

    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Lvg/g0;->q:Ljava/util/concurrent/locks/ReentrantLock;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lvg/g0;->s:Z

    new-instance p1, Lcg/y;

    const/16 p2, 0xc

    invoke-direct {p1, p2}, Lcg/y;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lvg/g0;->t:Lcc/n;

    return-void
.end method

.method public static synthetic c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;
    .registers 9

    and-int/lit8 v0, p6, 0x2

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    const/4 p2, 0x1

    :cond_6
    and-int/lit8 v0, p6, 0x4

    if-eqz v0, :cond_b

    const/4 p3, 0x1

    :cond_b
    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_10

    const/4 p4, 0x0

    :cond_10
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_15

    const/4 p5, 0x1

    :cond_15
    const/4 p6, 0x1

    invoke-virtual/range {p0 .. p6}, Lvg/g0;->b(Ljava/util/LinkedHashMap;ZZLpc/l;ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static n(Lvg/g0;Ljava/util/LinkedHashMap;Lah/u3;Lpc/l;I)V
    .registers 19

    and-int/lit8 v0, p4, 0x4

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    const v0, 0x7fffffff

    goto :goto_a

    :cond_9
    const/4 v0, 0x1

    :goto_a
    and-int/lit8 v2, p4, 0x10

    if-eqz v2, :cond_10

    const/4 v2, 0x0

    goto :goto_12

    :cond_10
    move-object/from16 v2, p2

    :goto_12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x3a8b00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v3, 0x1

    :cond_20
    :goto_20
    new-instance v4, Lkotlin/jvm/internal/y;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    const/4 v6, 0x2

    iput v6, v4, Lkotlin/jvm/internal/y;->a:I

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8, p1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-wide v6, 0x3a9600000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v11, Lhh/e0;

    const/4 v6, 0x5

    invoke-direct {v11, v4, v6}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    const/16 v13, 0x26

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-wide v6, 0x3a9800000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_61

    goto :goto_b6

    :cond_61
    const-wide v6, 0x3a9b00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-wide v7, 0x3aa700000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0xa

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    int-to-double v8, v6

    int-to-double v6, v7

    div-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    if-le v0, v6, :cond_88

    goto :goto_89

    :cond_88
    move v6, v0

    :goto_89
    const-wide v7, 0x3ab600000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_b7

    instance-of v7, v4, Lorg/json/JSONArray;

    if-eqz v7, :cond_a2

    move-object/from16 v7, p3

    invoke-interface {v7, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a4

    :cond_a2
    move-object/from16 v7, p3

    :goto_a4
    add-int/lit8 v3, v3, 0x1

    if-gt v3, v6, :cond_b6

    if-eqz v2, :cond_20

    invoke-virtual {v2}, Lah/u3;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-ne v4, v1, :cond_20

    :cond_b6
    :goto_b6
    return-void

    :cond_b7
    move-object/from16 v7, p3

    goto/16 :goto_20
.end method

.method public static o(Lvg/g0;Ljava/util/LinkedHashMap;Lpc/l;IZI)V
    .registers 15

    and-int/lit8 v0, p5, 0x8

    if-eqz v0, :cond_7

    const p3, 0x7fffffff

    :cond_7
    and-int/lit8 p5, p5, 0x10

    const/4 v0, 0x0

    if-eqz p5, :cond_e

    const/4 v6, 0x0

    goto :goto_f

    :cond_e
    move v6, p4

    :goto_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide p4, 0x3abb00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p4, p5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, p1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-wide p4, 0x3ac600000000L

    invoke-static {p4, p5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-wide v3, 0x3ac800000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-interface {v2, p4, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v7, 0x2e

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-wide p4, 0x3aca00000000L

    invoke-static {p4, p5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_55

    goto/16 :goto_ea

    :cond_55
    const-wide p4, 0x3acd00000000L

    invoke-static {p4, p5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    if-gtz p4, :cond_66

    goto/16 :goto_ea

    :cond_66
    const-wide v2, 0x3ad900000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    const/16 v0, 0xe

    invoke-virtual {p0, p5, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p5

    const-wide v2, 0x3ae800000000L    # 3.19996965277563E-310

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_85

    goto :goto_ea

    :cond_85
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_96

    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_96

    goto :goto_ea

    :cond_96
    if-le p4, p5, :cond_ea

    div-int p0, p4, p5

    rem-int/2addr p4, p5

    if-lez p4, :cond_9f

    add-int/lit8 p0, p0, 0x1

    :cond_9f
    if-le p0, p3, :cond_a2

    goto :goto_a3

    :cond_a2
    move p3, p0

    :goto_a3
    sget-object p0, Lah/e2;->a:Lah/e2;

    new-instance p4, Luc/f;

    const/4 p5, 0x2

    const/4 v0, 0x1

    invoke-direct {p4, p5, p3, v0}, Luc/d;-><init>(III)V

    new-instance p3, Ldc/r;

    invoke-direct {p3, p4}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p4, Lvg/e0;

    invoke-direct {p4, v1, p1, v6}, Lvg/e0;-><init>(Lvg/g0;Ljava/util/LinkedHashMap;Z)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x4

    invoke-static {p3, p4, p0}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    move-result-object p0

    new-instance p1, Lah/g5;

    const/4 p3, 0x1

    invoke-direct {p1, p3}, Lah/g5;-><init>(I)V

    invoke-static {p0, p1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_cc
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_ea

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    instance-of p3, p1, Lorg/json/JSONArray;

    if-eqz p3, :cond_cc

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_cc

    :cond_ea
    :goto_ea
    return-void
.end method


# virtual methods
.method public final a(Z)Z
    .registers 17

    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Lvg/g0;->m(I)Z

    move-result v1

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    if-nez v1, :cond_15

    const-wide v1, 0x360600000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lvg/g0;->p:Ljava/lang/String;

    return v7

    :cond_15
    const-wide v1, 0x361300000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lvg/g0;->p:Ljava/lang/String;

    const/16 v9, 0xd

    const-string v10, " "

    iget-object v1, p0, Lvg/g0;->c:Ljava/lang/String;

    const/4 v11, 0x1

    if-nez v1, :cond_74

    invoke-virtual {p0}, Lvg/g0;->h()Lorg/json/JSONObject;

    move-result-object v1

    const-wide v2, 0x361400000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6f

    const-wide v2, 0x361800000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x362200000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x362300000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x362700000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v10, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lvg/g0;->p:Ljava/lang/String;

    return v7

    :cond_6f
    invoke-virtual {p0, v1}, Lvg/g0;->p(Lorg/json/JSONObject;)V

    goto/16 :goto_17c

    :cond_74
    const-wide v2, 0x362800000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x362d00000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v2, 0x363100000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v5, 0x363800000000L

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v2, 0x364000000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x364600000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    iget-object v6, p0, Lvg/g0;->d:Ljava/lang/String;

    invoke-direct {v2, v1, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v12, 0x364f00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v6, p0, Lvg/g0;->h:Ljava/lang/String;

    if-nez v6, :cond_d6

    const-wide v12, 0x365900000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_d6
    new-instance v12, Lcc/j;

    invoke-direct {v12, v1, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x365a00000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v6, p0, Lvg/g0;->i:Ljava/lang/String;

    if-nez v6, :cond_f1

    const-wide v13, 0x366500000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_f1
    new-instance v13, Lcc/j;

    invoke-direct {v13, v1, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x6

    new-array v1, v1, [Lcc/j;

    aput-object v4, v1, v7

    aput-object v5, v1, v11

    const/4 v4, 0x2

    aput-object v3, v1, v4

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x4

    aput-object v12, v1, v2

    const/4 v2, 0x5

    aput-object v13, v1, v2

    invoke-static {v1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v1

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x366600000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_172

    invoke-static {v1}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-wide v2, 0x367000000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_152

    const-wide v3, 0x367300000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x367d00000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_153

    :cond_152
    move-object v3, v2

    :goto_153
    if-eqz v1, :cond_16b

    const-wide v4, 0x367e00000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x368200000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_16b
    invoke-static {v3, v10, v2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lvg/g0;->p:Ljava/lang/String;

    return v7

    :cond_172
    if-nez p1, :cond_17c

    new-instance v1, Lah/c5;

    invoke-direct {v1, p0, v9}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_17c
    :goto_17c
    if-nez p1, :cond_19c

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/p1;

    const/16 v3, 0x10

    invoke-direct {v2, p0, v3}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    new-instance v2, Leg/a;

    const/16 v3, 0xb

    invoke-direct {v2, p0, v3}, Leg/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    new-instance v2, Ldh/i;

    invoke-direct {v2, p0, v9}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_19c
    return v11
.end method

.method public final b(Ljava/util/LinkedHashMap;ZZLpc/l;ZZ)Ljava/lang/String;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;ZZ)",
            "Ljava/lang/String;"
        }
    .end annotation

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x34e800000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-wide v7, p0, Lvg/g0;->r:J

    new-instance v9, Ljava/lang/StringBuilder;

    const/16 v2, 0x1000

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    new-array v2, v2, [C

    new-instance v6, Lah/m3;

    const/4 v3, 0x7

    invoke-direct {v6, v3, v2, v9}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p5

    invoke-virtual/range {v1 .. v6}, Lvg/g0;->d(Ljava/util/LinkedHashMap;ZZZLpc/l;)V

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x34ef00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz p6, :cond_87

    if-eqz p2, :cond_87

    const-wide v4, 0x34cb00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_87

    iget-object v0, p0, Lvg/g0;->q:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_48
    iget-wide v4, p0, Lvg/g0;->r:J
    :try_end_4a
    .catchall {:try_start_48 .. :try_end_4a} :catchall_80

    cmp-long v0, v4, v7

    if-eqz v0, :cond_55

    iget-object v0, p0, Lvg/g0;->q:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 v0, 0x1

    goto :goto_68

    :cond_55
    :try_start_55
    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v4, 0x34e000000000L

    invoke-static {v4, v5}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {p0, v3}, Lvg/g0;->a(Z)Z

    move-result v0
    :try_end_63
    .catchall {:try_start_55 .. :try_end_63} :catchall_80

    iget-object v4, p0, Lvg/g0;->q:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :goto_68
    if-eqz v0, :cond_87

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x34fd00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v7}, Lvg/g0;->b(Ljava/util/LinkedHashMap;ZZLpc/l;ZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catchall_80
    move-exception v0

    iget-object v2, p0, Lvg/g0;->q:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    :cond_87
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const v4, 0x7a120

    if-le v0, v4, :cond_9f

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v6, 0x350500000000L

    invoke-static {v6, v7}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    :cond_9f
    const/4 v0, 0x0

    if-eqz p4, :cond_af

    invoke-interface {p4, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-ne v4, v3, :cond_af

    goto :goto_b0

    :cond_af
    const/4 v3, 0x0

    :goto_b0
    if-eqz v3, :cond_ce

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x350d00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    const/4 v6, 0x0

    const/16 v7, 0x30

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-static/range {v1 .. v7}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_ce
    return-object v2
.end method

.method public final d(Ljava/util/LinkedHashMap;ZZZLpc/l;)V
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZZ",
            "Lpc/l<",
            "-",
            "Ljava/io/Reader;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v3, p0

    iget-object v0, v3, Lvg/g0;->b:Ljava/lang/String;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, v3, Lvg/g0;->j:Ljava/lang/String;

    if-nez v2, :cond_13

    const-wide v4, 0x351500000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v8, 0x6

    invoke-static {v8, v0, v2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_30
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_30

    :cond_4c
    if-eqz p3, :cond_63

    const-wide v4, 0x352500000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x353300000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_63
    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v9

    const-wide v4, 0x353900000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Lvg/g0;->q()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x353d00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcc/j;

    iget-object v5, v3, Lvg/g0;->f:Ljava/lang/String;

    invoke-direct {v2, v0, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x354600000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v5, 0x354f00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcc/j;

    invoke-direct {v6, v0, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x3

    new-array v5, v0, [Lcc/j;

    const/4 v7, 0x0

    aput-object v4, v5, v7

    const/4 v4, 0x1

    aput-object v2, v5, v4

    const/4 v2, 0x2

    aput-object v6, v5, v2

    invoke-static {v5}, Ldc/b0;->e([Lcc/j;)Ljava/util/HashMap;

    move-result-object v5

    new-instance v6, Lhh/u;

    invoke-direct {v6, v0, v9, v5}, Lhh/u;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v10, v3, Lvg/g0;->l:Lag/z;

    invoke-virtual {v10, v6}, Lag/z;->c(Lpc/l;)V

    const-wide v10, 0x355300000000L

    invoke-static {v10, v11, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v10, v3, Lvg/g0;->a:Log/a0$a;

    iget-object v11, v10, Log/a0$a;->m:Lag/z;

    iget-object v10, v10, Log/a0$a;->m:Lag/z;

    const-wide v12, 0x355e00000000L

    invoke-static {v12, v13, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v3, Lvg/g0;->m:Lvg/o0;

    if-nez v11, :cond_ee

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v13, 0x54f900000000L

    invoke-static {v13, v14, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_ee
    new-instance v13, Lcc/j;

    invoke-direct {v13, v6, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v14, 0x356100000000L

    invoke-static {v14, v15, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v14, 0x356e00000000L

    invoke-static {v14, v15, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_11f

    iget-object v11, v12, Lvg/o0;->a:Ljava/lang/String;

    if-eqz v11, :cond_116

    goto :goto_11f

    :cond_116
    const-wide v11, 0x55b800000000L

    invoke-static {v11, v12, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_11f
    :goto_11f
    const-string v12, "Model: "

    const-string v14, "; Link: WiFi"

    invoke-static {v12, v11, v14}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v6, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v14, 0x357800000000L

    invoke-static {v14, v15, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v14, 0x358000000000L

    invoke-static {v14, v15, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_152

    iget-object v11, v3, Lvg/g0;->b:Ljava/lang/String;

    const-string v14, "c/"

    invoke-static {v11, v14}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_152
    new-instance v14, Lcc/j;

    invoke-direct {v14, v6, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v11, v5

    const/4 v6, 0x1

    const-wide v4, 0x358400000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v15, Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/HashMap;->size()I

    move-result v5

    invoke-direct {v15, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v11}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_173
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1a5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    const/16 v21, 0x2

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    const/16 v22, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x2

    const/4 v6, 0x1

    goto :goto_173

    :cond_1a5
    const/16 v21, 0x2

    const/16 v22, 0x1

    const-wide v5, 0x358b00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const/16 v19, 0x0

    const/16 v20, 0x3e

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    const-wide v7, 0x358e00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x359500000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcc/j;

    invoke-direct {v7, v4, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x5

    new-array v4, v4, [Lcc/j;

    aput-object v13, v4, v2

    aput-object v12, v4, v22

    aput-object v14, v4, v21

    aput-object v5, v4, v0

    const/4 v2, 0x4

    aput-object v7, v4, v2

    invoke-static {v4}, Ldc/b0;->e([Lcc/j;)Ljava/util/HashMap;

    move-result-object v8

    if-eqz p2, :cond_20b

    const-wide v4, 0x359900000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v3, Lvg/g0;->n:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Bearer "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20b
    sget-object v2, Lag/k;->a:Lcc/n;

    const-wide v4, 0x35a700000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_228
    :goto_228
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_228

    invoke-virtual {v8, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_228

    :cond_24a
    new-instance v13, Lah/e4;

    invoke-direct {v13, v3, v0}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    new-instance v14, Lvg/f0;

    move-object/from16 v2, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object v1, v9

    move-object v0, v14

    invoke-direct/range {v0 .. v7}, Lvg/f0;-><init>(Ljava/lang/String;Ljava/util/LinkedHashMap;Lvg/g0;ZZZLpc/l;)V

    new-instance v15, Lah/b0;

    const/4 v11, 0x6

    invoke-direct {v15, v7, v11}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    const/16 v16, 0x8

    const/4 v12, 0x0

    move/from16 v11, p4

    move-object v10, v8

    invoke-static/range {v9 .. v16}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V

    return-void
.end method

.method public final e(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    const-wide v0, 0x389400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkotlin/jvm/internal/y;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    iput v1, v0, Lkotlin/jvm/internal/y;->a:I

    const-wide v3, 0x389800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x389d00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x38a100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x38a800000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcc/j;

    invoke-direct {v6, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x38b400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x3

    new-array p1, p1, [Lcc/j;

    const/4 v2, 0x0

    aput-object v5, p1, v2

    const/4 v2, 0x1

    aput-object v6, p1, v2

    aput-object v3, p1, v1

    invoke-static {p1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v8

    new-instance v11, Lah/k4;

    const/16 p1, 0xb

    invoke-direct {v11, v0, p1}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    const/4 v12, 0x0

    const/16 v13, 0x36

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v13}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final f(Ljava/lang/String;Ljh/j;)Ljava/lang/String;
    .registers 15

    const-wide v0, 0x38b800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x38bc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkotlin/jvm/internal/y;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    iput v1, v0, Lkotlin/jvm/internal/y;->a:I

    const-wide v3, 0x38c000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x38c500000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x38c900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x38d000000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcc/j;

    invoke-direct {v6, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x38dc00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0x38e000000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget p2, p2, Lfg/c;->k:I

    if-lez p2, :cond_6a

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_73

    :cond_6a
    const-wide v7, 0x38e700000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_73
    new-instance v3, Lcc/j;

    invoke-direct {v3, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide p1, 0x38e800000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v7, 0x38f700000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v7, Lcc/j;

    invoke-direct {v7, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide p1, 0x38f800000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v8, 0x390300000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v8, Lcc/j;

    invoke-direct {v8, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide p1, 0x390500000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v9, 0x390e00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v9, Lcc/j;

    invoke-direct {v9, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide p1, 0x391000000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v10, 0x392400000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Lcc/j;

    invoke-direct {v2, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0x8

    new-array p1, p1, [Lcc/j;

    const/4 p2, 0x0

    aput-object v5, p1, p2

    const/4 p2, 0x1

    aput-object v6, p1, p2

    aput-object v4, p1, v1

    const/4 p2, 0x3

    aput-object v3, p1, p2

    const/4 p2, 0x4

    aput-object v7, p1, p2

    const/4 v1, 0x5

    aput-object v8, p1, v1

    const/4 v1, 0x6

    aput-object v9, p1, v1

    const/4 v1, 0x7

    aput-object v2, p1, v1

    invoke-static {p1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v4

    new-instance v7, Lnh/k;

    invoke-direct {v7, v0, p2}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x0

    const/16 v9, 0x36

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final g(Ljava/lang/String;Ljh/j;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljh/j;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x3b4400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3b4900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0, p1}, Lvg/g0;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1e

    goto/16 :goto_df

    :cond_1e
    invoke-static {v0}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_df

    const-wide v3, 0x3b4e00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_df

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v3, 0x0

    if-lez v1, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object v0, v3

    :goto_3c
    if-nez v0, :cond_40

    goto/16 :goto_df

    :cond_40
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_4b
    if-ge v6, v4, :cond_de

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-wide v8, 0x3b5100000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x3b5400000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x3b5600000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_77

    goto :goto_78

    :cond_77
    move-object v8, v3

    :goto_78
    if-nez v8, :cond_7b

    goto :goto_da

    :cond_7b
    const-wide v9, 0x3b5800000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x3b5e00000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x3b6000000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a1

    goto :goto_a2

    :cond_a1
    move-object v9, v3

    :goto_a2
    if-nez v9, :cond_a5

    goto :goto_da

    :cond_a5
    new-instance v10, Ljh/j;

    sget-object v11, Lng/j;->d:Lng/j;

    invoke-direct {v10, p2, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v10, v9}, Ljh/j;->k(Ljava/lang/String;)V

    const-wide v11, 0x3b6200000000L

    invoke-static {v11, v12, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const/4 v9, 0x1

    if-ne v7, v9, :cond_c0

    goto :goto_c1

    :cond_c0
    const/4 v9, 0x0

    :goto_c1
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iput-object v7, v10, Ljh/j;->o:Ljava/lang/Boolean;

    const-string v7, ":"

    const-string v9, ":*"

    invoke-static {p1, v7, v8, v9}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v10, Ljh/j;->l:Ljava/lang/String;

    iget-object v7, p0, Lvg/g0;->a:Log/a0$a;

    iget v7, v7, Log/a0$a;->a:I

    iput v7, v10, Ljh/j;->e:I

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_da
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_4b

    :cond_de
    return-object v1

    :cond_df
    :goto_df
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public final h()Lorg/json/JSONObject;
    .registers 36

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lvg/g0;->q()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x368300000000L

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0xd

    iget-object v4, v0, Lvg/g0;->g:Ljava/lang/String;

    if-nez v4, :cond_30

    invoke-static {v1}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x369400000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v3, v2}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_30
    sget-object v2, Lsc/d;->a:Lsc/d$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lsc/d;->b:Lsc/a;

    invoke-virtual {v2}, Lsc/a;->r()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v5, 0x36a500000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v8, 0x36aa00000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcc/j;

    invoke-direct {v8, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x36ae00000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v9, 0x36b500000000L

    invoke-static {v9, v10, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lcc/j;

    invoke-direct {v9, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x2

    new-array v6, v5, [Lcc/j;

    const/4 v10, 0x0

    aput-object v8, v6, v10

    const/4 v8, 0x1

    aput-object v9, v6, v8

    invoke-static {v6}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v6

    iget-boolean v9, v0, Lvg/g0;->s:Z

    if-eqz v9, :cond_3db

    const-wide v11, 0x36c100000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v11, 0x36c400000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v9, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x36c600000000L

    invoke-static {v13, v14, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v11, v0, Lvg/g0;->a:Log/a0$a;

    iget-object v13, v11, Log/a0$a;->m:Lag/z;

    iget-object v11, v11, Log/a0$a;->m:Lag/z;

    const-wide v14, 0x36ca00000000L

    invoke-static {v14, v15, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v14, v0, Lvg/g0;->m:Lvg/o0;

    if-nez v13, :cond_e8

    iget-object v13, v14, Lvg/o0;->a:Ljava/lang/String;

    if-eqz v13, :cond_db

    move-object/from16 v16, v6

    const/4 v15, 0x2

    const-wide v5, 0x557000000000L    # 4.64122919399924E-310

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v13, v5}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "0.2.18-r14-pub-"

    invoke-static {v6, v5}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_d9
    move-object v13, v5

    goto :goto_eb

    :cond_db
    move-object/from16 v16, v6

    const/4 v15, 0x2

    const-wide v5, 0x557400000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_d9

    :cond_e8
    move-object/from16 v16, v6

    const/4 v15, 0x2

    :goto_eb
    const-wide v5, 0x36dc00000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_10c

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v5, 0x558700000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_10c
    move-object/from16 v17, v4

    const/16 v6, 0xd

    const-wide v3, 0x36e700000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_131

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x55a400000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_131
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v14, Lvg/o0;->a:Ljava/lang/String;

    move-object/from16 v18, v11

    const/4 v14, 0x0

    const-wide v10, 0x55aa00000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    const/16 v19, 0x0

    const-wide v14, 0x55ae00000000L

    invoke-static {v14, v15, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v15, v12

    const/16 v20, 0x2

    const-wide v11, 0x55b200000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "; ImageDate: "

    const/16 v21, 0xd

    const-string v6, "; PORTAL version: "

    const/16 v22, 0x1

    const-string v8, "ImageDescription: "

    invoke-static {v8, v13, v12, v5, v6}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "; API Version: JS API version: "

    const-string v8, "; STB API version: "

    invoke-static {v5, v3, v6, v10, v8}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "; Player Engine version: "

    invoke-static {v5, v14, v3, v11}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v9, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v8, 0x36f700000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x370100000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lcc/j;

    invoke-direct {v8, v3, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x370300000000L

    invoke-static {v9, v10, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcc/j;

    move-object/from16 v9, v17

    invoke-direct {v6, v3, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x370600000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v10, 0x370f00000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v11, v18

    invoke-virtual {v11, v10}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v12, 0x55b800000000L

    if-nez v10, :cond_1ce

    if-eqz v4, :cond_1ca

    move-object v10, v4

    goto :goto_1ce

    :cond_1ca
    invoke-static {v12, v13, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_1ce
    :goto_1ce
    new-instance v14, Lcc/j;

    invoke-direct {v14, v3, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v12, 0x371900000000L

    invoke-static {v12, v13, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v12, 0x372700000000L

    invoke-static {v12, v13, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1fa

    const-wide v12, 0x55bf00000000L

    invoke-static {v12, v13, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_1fa
    new-instance v12, Lcc/j;

    invoke-direct {v12, v3, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v10, v4

    const-wide v3, 0x373600000000L    # 2.9992288509503E-310

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v13, v5

    const-wide v4, 0x374000000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x374500000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lvg/g0;->h:Ljava/lang/String;

    move-object/from16 v23, v5

    if-nez v4, :cond_230

    const-wide v4, 0x374f00000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_230
    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x375000000000L    # 3.00474604000683E-310

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lvg/g0;->i:Ljava/lang/String;

    move-object/from16 v24, v5

    if-nez v4, :cond_24d

    const-wide v4, 0x375b00000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_24d
    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x375c00000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lvg/g0;->k:Ljava/lang/String;

    move-object/from16 v25, v5

    if-nez v4, :cond_26a

    const-wide v4, 0x376600000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_26a
    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x376700000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v26, v5

    const-wide v4, 0x377800000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x377a00000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v27, v5

    const-wide v4, 0x378500000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2b1

    const-wide v4, 0x55c300000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_2b1
    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x379100000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v28, v5

    const-wide v4, 0x37a100000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x37a300000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v29, v5

    const-wide v4, 0x37af00000000L    # 3.024905000021E-310

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x37b300000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v30, v5

    const-wide v4, 0x37c000000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_30c

    invoke-static {v1}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_30c
    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x37cd00000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v31

    sget-wide v33, Lag/g0;->a:J

    add-long v31, v31, v33

    const/16 v4, 0x3e8

    move-object/from16 v33, v5

    int-to-long v4, v4

    div-long v4, v31, v4

    long-to-int v5, v4

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x37d700000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v31, v5

    const-wide v4, 0x55cd00000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x37e500000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v32, v5

    const-wide v4, 0x37ed00000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_37b

    if-eqz v10, :cond_372

    move-object v4, v10

    goto :goto_37b

    :cond_372
    const-wide v4, 0x55b800000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_37b
    :goto_37b
    const-string v5, "\",\"sn\":\""

    const-string v10, "\",\"model\":\""

    const-string v11, "{\"mac\":\""

    invoke-static {v11, v1, v5, v9, v10}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\",\"type\":\"STB\",\"uid\":\"\",\"random\":\""

    const-string v9, "\"}"

    invoke-static {v1, v4, v5, v2, v9}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x12

    new-array v1, v1, [Lcc/j;

    aput-object v15, v1, v19

    aput-object v13, v1, v22

    aput-object v8, v1, v20

    const/4 v3, 0x3

    aput-object v6, v1, v3

    const/4 v3, 0x4

    aput-object v14, v1, v3

    const/4 v3, 0x5

    aput-object v12, v1, v3

    const/4 v3, 0x6

    aput-object v23, v1, v3

    const/4 v3, 0x7

    aput-object v24, v1, v3

    const/16 v3, 0x8

    aput-object v25, v1, v3

    const/16 v3, 0x9

    aput-object v26, v1, v3

    const/16 v3, 0xa

    aput-object v27, v1, v3

    const/16 v3, 0xb

    aput-object v28, v1, v3

    const/16 v3, 0xc

    aput-object v29, v1, v3

    aput-object v30, v1, v21

    const/16 v3, 0xe

    aput-object v33, v1, v3

    const/16 v3, 0xf

    aput-object v31, v1, v3

    const/16 v3, 0x10

    aput-object v32, v1, v3

    const/16 v3, 0x11

    aput-object v2, v1, v3

    invoke-static {v1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v1

    move-object/from16 v2, v16

    invoke-virtual {v2, v1}, Ljava/util/AbstractMap;->putAll(Ljava/util/Map;)V

    goto :goto_3dc

    :cond_3db
    move-object v2, v6

    :goto_3dc
    const/4 v5, 0x0

    const/16 v6, 0x3e

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, v16

    invoke-static/range {v0 .. v6}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-wide v1, 0x37f700000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_402

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :cond_402
    return-object v0
.end method

.method public final i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 16

    const-wide v0, 0x3aed00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3af600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3afc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3b0100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, v0, p3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x3b0600000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-wide v3, 0x3b0d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcc/j;

    invoke-direct {v3, p3, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v4, 0x3b1e00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcc/j;

    invoke-direct {v0, p3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v4, 0x3b2700000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Lcc/j;

    invoke-direct {p3, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide p1, 0x3b2d00000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x3b2f00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v4, Lcc/j;

    invoke-direct {v4, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x5

    new-array p1, p1, [Lcc/j;

    const/4 p2, 0x0

    aput-object v1, p1, p2

    const/4 v1, 0x1

    aput-object v3, p1, v1

    const/4 v1, 0x2

    aput-object v0, p1, v1

    const/4 v0, 0x3

    aput-object p3, p1, v0

    const/4 p3, 0x4

    aput-object v4, p1, p3

    invoke-static {p1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v6

    const/4 v10, 0x0

    const/16 v11, 0x2e

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v11}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-wide v0, 0x3b3100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_a7

    return p2

    :cond_a7
    const-wide p2, 0x3b3400000000L

    invoke-static {p2, p3, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    const-wide v0, 0x392600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x392e00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x393300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x393700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x393e00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x394f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x3

    new-array p1, p1, [Lcc/j;

    const/4 v0, 0x0

    aput-object v3, p1, v0

    const/4 v0, 0x1

    aput-object v4, p1, v0

    const/4 v0, 0x2

    aput-object v1, p1, v0

    invoke-static {p1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v4

    if-eqz p2, :cond_64

    const-wide v0, 0x395800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_64
    if-eqz p3, :cond_72

    const-wide p1, 0x396200000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v4, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_72
    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final k(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-wide v0, 0x3a6700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkotlin/jvm/internal/y;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    iput v1, v0, Lkotlin/jvm/internal/y;->a:I

    const-wide v3, 0x3a6c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x3a7100000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v5, 0x3a7800000000L    # 3.1762032999168E-310

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, p1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array p1, v1, [Lcc/j;

    const/4 v1, 0x0

    aput-object v4, p1, v1

    const/4 v1, 0x1

    aput-object v3, p1, v1

    invoke-static {p1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v5

    new-instance v8, Lch/g;

    const/16 p1, 0x9

    invoke-direct {v8, v0, p1}, Lch/g;-><init>(Ljava/lang/Object;I)V

    const/4 v9, 0x0

    const/16 v10, 0x36

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, p0

    invoke-static/range {v4 .. v10}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final l(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x3b6b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1}, Lvg/g0;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1b

    goto/16 :goto_172

    :cond_1b
    invoke-static {v1}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_172

    const-wide v3, 0x3b7000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_32

    goto/16 :goto_172

    :cond_32
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_3a

    goto/16 :goto_172

    :cond_3a
    new-instance v3, Ljh/j;

    sget-object v4, Lng/j;->d:Lng/j;

    const/4 v5, 0x0

    invoke-direct {v3, v5, v4}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const/4 v4, 0x1

    iput v4, v3, Ljh/j;->q:I

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1300bf

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x3b7400000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljh/j;->k(Ljava/lang/String;)V

    const-string v6, ":__new__:__new__"

    invoke-virtual {p1, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v3, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_6e
    if-ge v7, v3, :cond_137

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-wide v9, 0x3b8300000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x3b8600000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x3b8800000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a3

    if-nez v7, :cond_a3

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-le v10, v4, :cond_a3

    goto/16 :goto_133

    :cond_a3
    new-instance v10, Ljh/j;

    sget-object v11, Lng/j;->d:Lng/j;

    invoke-direct {v10, v5, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const-wide v11, 0x3b8a00000000L

    invoke-static {v11, v12, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x3b9000000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x3b9200000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e7

    const/4 v11, 0x2

    iput v11, v10, Ljh/j;->q:I

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f1300b4

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x3b9500000000L

    invoke-static {v12, v13, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_e7
    invoke-virtual {v10, v11}, Ljh/j;->k(Ljava/lang/String;)V

    const-wide v11, 0x3ba400000000L

    invoke-static {v11, v12, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    if-ne v11, v4, :cond_fb

    const/4 v11, 0x1

    goto :goto_fc

    :cond_fb
    const/4 v11, 0x0

    :goto_fc
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    iput-object v11, v10, Ljh/j;->o:Ljava/lang/Boolean;

    const-wide v11, 0x3bad00000000L

    invoke-static {v11, v12, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ":__tl__"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v10, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_133
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_6e

    :cond_137
    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v2, Ldc/r;

    invoke-direct {v2, v0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v3, Lah/g;

    const/4 v4, 0x5

    invoke-direct {v3, v4, p0, p1}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p1, 0x8

    invoke-static {v2, v3, p1}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    move-result-object p1

    invoke-virtual {p1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_151
    :goto_151
    move-object v1, p1

    check-cast v1, Lag/y$a;

    invoke-virtual {v1}, Lag/y$a;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_172

    invoke-virtual {v1}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljh/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_151

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_151

    :cond_172
    :goto_172
    return-object v0
.end method

.method public final m(I)Z
    .registers 13

    const/4 v1, 0x4

    const/4 v7, 0x0

    if-lt p1, v1, :cond_6

    goto/16 :goto_10a

    :cond_6
    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x35ac00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x35b100000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x35b500000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x35bc00000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcc/j;

    invoke-direct {v4, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x35c600000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lvg/g0;->p:Ljava/lang/String;

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v9, 0x0

    if-nez v2, :cond_4a

    move-object v2, v9

    goto :goto_4c

    :cond_4a
    iget-object v2, p0, Lvg/g0;->n:Ljava/lang/String;

    :goto_4c
    if-nez v2, :cond_57

    const-wide v5, 0x35cc00000000L

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_57
    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    new-array v1, v1, [Lcc/j;

    aput-object v3, v1, v7

    const/4 v10, 0x1

    aput-object v4, v1, v10

    const/4 v2, 0x2

    aput-object v5, v1, v2

    invoke-static {v1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v1

    const/4 v5, 0x0

    const/16 v6, 0x3c

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v1

    iput-object v9, p0, Lvg/g0;->n:Ljava/lang/String;

    const-wide v2, 0x35cd00000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_c4

    invoke-static {v1}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_9b

    const-wide v2, 0x35d300000000L    # 2.92389800037105E-310

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_9c

    :cond_9b
    move-object v1, v9

    :goto_9c
    if-eqz v1, :cond_ab

    const-wide v2, 0x35d600000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_ab
    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_ba

    const-wide v1, 0x35dc00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_ba
    iput-object v1, p0, Lvg/g0;->n:Ljava/lang/String;

    iget-wide v1, p0, Lvg/g0;->r:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lvg/g0;->r:J

    return v10

    :cond_c4
    iget-object v1, p0, Lvg/g0;->b:Ljava/lang/String;

    const-wide v2, 0x35dd00000000L    # 2.926019996162E-310

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_10a

    sget-object v1, Lbg/f;->a:Lbg/f;

    iget-object v1, p0, Lvg/g0;->b:Ljava/lang/String;

    const-wide v2, 0x35ed00000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x35fd00000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lbg/f;->g(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x35fe00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-static {v1}, La8/d;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lvg/g0;->b:Ljava/lang/String;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Lvg/g0;->m(I)Z

    move-result v1

    return v1

    :cond_10a
    :goto_10a
    return v7
.end method

.method public final p(Lorg/json/JSONObject;)V
    .registers 14

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide v2, 0x37fa00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v5, 0x380300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v2, 0x380e00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x381400000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcc/j;

    invoke-direct {v6, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    new-array v2, v2, [Lcc/j;

    const/4 v3, 0x0

    aput-object v5, v2, v3

    const/4 v5, 0x1

    aput-object v6, v2, v5

    invoke-static {v2}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_58
    :goto_58
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0x3e8

    const/4 v7, 0x0

    if-eqz v5, :cond_130

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_58

    const-wide v9, 0x382200000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_95

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x8

    if-lt v9, v10, :cond_95

    move-object v7, v8

    :cond_95
    if-nez v7, :cond_98

    goto :goto_58

    :cond_98
    const-wide v8, 0x382500000000L

    :try_start_9d
    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_f5

    const/16 v8, 0x20

    invoke-static {v8, v7, v7}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x382c00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x28

    invoke-static {v10, v8, v9}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_f5

    invoke-static {v8}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_f5

    const/16 v5, 0xa

    invoke-static {v5, v8}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_d5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_d6

    :cond_d5
    const/4 v5, 0x0

    :goto_d6
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    const/4 v8, 0x5

    invoke-virtual {v7, v8, v5}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v7}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    cmp-long v5, v7, v0

    if-lez v5, :cond_58

    int-to-long v5, v6

    div-long/2addr v7, v5

    long-to-int v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, p0, Lvg/g0;->o:Ljava/lang/Integer;

    goto/16 :goto_58

    :cond_f5
    const-wide v8, 0x382d00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_58

    new-instance v8, Ljava/text/SimpleDateFormat;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v8, v5, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v8, v7}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    if-eqz v5, :cond_58

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    cmp-long v5, v7, v0

    if-lez v5, :cond_58

    int-to-long v5, v6

    div-long/2addr v7, v5

    long-to-int v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, p0, Lvg/g0;->o:Ljava/lang/Integer;
    :try_end_122
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_122} :catch_124

    goto/16 :goto_58

    :catch_124
    sget-object v5, Lag/g0;->c:Lcc/n;

    const-wide v5, 0x383200000000L

    invoke-static {v5, v6}, Lxa/k;->a(J)Ljava/lang/String;

    goto/16 :goto_58

    :cond_130
    const-wide v8, 0x383a00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x384500000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v8, 0x385900000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v2, v5, v8}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v2

    invoke-interface {v2}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_157
    :goto_157
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_157

    const-wide v8, 0x386d00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_17d

    goto :goto_17e

    :cond_17d
    move-object v5, v7

    :goto_17e
    if-nez v5, :cond_181

    goto :goto_157

    :cond_181
    sget-object v8, Lvh/j1;->k:Lvh/j1$a;

    invoke-virtual {v8}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/text/DateFormat;

    const-string v9, "null"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_193

    :goto_191
    move-object v5, v7

    goto :goto_1a3

    :cond_193
    :try_start_193
    invoke-virtual {v8, v5}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5
    :try_end_19f
    .catch Ljava/text/ParseException; {:try_start_193 .. :try_end_19f} :catch_1a0

    goto :goto_1a3

    :catch_1a0
    sget-object v5, Lag/g0;->c:Lcc/n;

    goto :goto_191

    :goto_1a3
    if-eqz v5, :cond_157

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v5, v8, v0

    if-lez v5, :cond_157

    int-to-long v10, v6

    div-long/2addr v8, v10

    long-to-int v5, v8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, p0, Lvg/g0;->o:Ljava/lang/Integer;

    goto :goto_157

    :cond_1b7
    return-void
.end method

.method public final q()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lvg/g0;->e:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lvg/g0;->c:Ljava/lang/String;

    if-eqz v0, :cond_1f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lvg/g0;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1f
    iget-object v0, p0, Lvg/g0;->t:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

###### Class vg.g0.a (vg.g0$a)
.class public final synthetic Lvg/g0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "a"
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
    sget-object v1, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Landroid/util/JsonToken;->NUMBER:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    sput-object v0, Lvg/g0$a;->a:[I

    return-void
.end method

###### Class vg.e0 (vg.e0)
.class public final synthetic Lvg/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lvg/g0;

.field public final synthetic b:Ljava/util/LinkedHashMap;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(Lvg/g0;Ljava/util/LinkedHashMap;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/e0;->a:Lvg/g0;

    iput-object p2, p0, Lvg/e0;->b:Ljava/util/LinkedHashMap;

    iput-boolean p3, p0, Lvg/e0;->c:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    new-instance v2, Ljava/util/LinkedHashMap;

    iget-object v1, p0, Lvg/e0;->b:Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-wide v3, 0x3df500000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x0

    const/16 v7, 0x2e

    iget-object v1, p0, Lvg/e0;->a:Lvg/g0;

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-boolean v6, p0, Lvg/e0;->c:Z

    invoke-static/range {v1 .. v7}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-wide v1, 0x3df700000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_44

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :cond_44
    const-wide v1, 0x3dfa00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method
