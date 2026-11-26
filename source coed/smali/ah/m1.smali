###### Class ah.m1 (ah.m1)
.class public final Lah/m1;
.super Ljava/lang/Object;


# static fields
.field public static final v:Lcc/n;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/Integer;

.field public d:Ljava/lang/Integer;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/Integer;

.field public g:Ljava/lang/Boolean;

.field public h:Ljava/lang/Integer;

.field public i:Ljava/lang/Integer;

.field public j:Ljava/lang/Boolean;

.field public k:Ljava/lang/Boolean;

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/Integer;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/Integer;

.field public p:Ljava/lang/Boolean;

.field public q:Ljava/lang/Integer;

.field public r:Ljava/lang/Boolean;

.field public s:Ljava/lang/Boolean;

.field public t:Ljava/lang/Integer;

.field public u:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/e;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/m1;->v:Lcc/n;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/m1;->a:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lah/m1;->b:Ljava/lang/String;

    iput-object p1, p0, Lah/m1;->c:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->d:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->e:Ljava/lang/String;

    iput-object p1, p0, Lah/m1;->f:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->g:Ljava/lang/Boolean;

    iput-object p1, p0, Lah/m1;->h:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->i:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->j:Ljava/lang/Boolean;

    iput-object p1, p0, Lah/m1;->k:Ljava/lang/Boolean;

    iput-object p1, p0, Lah/m1;->l:Ljava/lang/String;

    iput-object p1, p0, Lah/m1;->m:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->n:Ljava/lang/String;

    iput-object p1, p0, Lah/m1;->o:Ljava/lang/Integer;

    iput-object p1, p0, Lah/m1;->p:Ljava/lang/Boolean;

    iput-object p1, p0, Lah/m1;->q:Ljava/lang/Integer;

    iput-object v0, p0, Lah/m1;->r:Ljava/lang/Boolean;

    iput-object v0, p0, Lah/m1;->s:Ljava/lang/Boolean;

    iput-object p1, p0, Lah/m1;->t:Ljava/lang/Integer;

    sget-object p1, Ldc/v;->a:Ldc/v;

    iput-object p1, p0, Lah/m1;->u:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lah/m1;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p1}, Lah/v1$a;->a()V

    return-void
.end method

.method public final b()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "tags"

    iget-object v1, p0, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1a

    const/4 v1, 0x1

    new-array v1, v1, [C

    const/16 v2, 0x3b

    const/4 v3, 0x0

    aput-char v2, v1, v3

    const/4 v2, 0x6

    invoke-static {v0, v1, v2}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_1a
    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method

.method public final c()Z
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lah/m1;->b:Ljava/lang/String;

    iget-object v2, v0, Lah/m1;->c:Ljava/lang/Integer;

    iget-object v3, v0, Lah/m1;->d:Ljava/lang/Integer;

    iget-object v4, v0, Lah/m1;->e:Ljava/lang/String;

    iget-object v5, v0, Lah/m1;->f:Ljava/lang/Integer;

    iget-object v6, v0, Lah/m1;->g:Ljava/lang/Boolean;

    iget-object v7, v0, Lah/m1;->h:Ljava/lang/Integer;

    iget-object v8, v0, Lah/m1;->i:Ljava/lang/Integer;

    iget-object v9, v0, Lah/m1;->j:Ljava/lang/Boolean;

    iget-object v10, v0, Lah/m1;->k:Ljava/lang/Boolean;

    iget-object v11, v0, Lah/m1;->l:Ljava/lang/String;

    iget-object v12, v0, Lah/m1;->m:Ljava/lang/Integer;

    iget-object v13, v0, Lah/m1;->n:Ljava/lang/String;

    iget-object v14, v0, Lah/m1;->o:Ljava/lang/Integer;

    iget-object v15, v0, Lah/m1;->p:Ljava/lang/Boolean;

    move-object/from16 v16, v1

    iget-object v1, v0, Lah/m1;->q:Ljava/lang/Integer;

    move-object/from16 v17, v1

    const/16 v1, 0x10

    move-object/from16 v18, v2

    new-array v2, v1, [Ljava/lang/Object;

    const/16 v19, 0x0

    aput-object v16, v2, v19

    const/16 v16, 0x1

    aput-object v18, v2, v16

    const/4 v1, 0x2

    aput-object v3, v2, v1

    const/4 v3, 0x3

    aput-object v4, v2, v3

    const/4 v3, 0x4

    aput-object v5, v2, v3

    const/4 v3, 0x5

    aput-object v6, v2, v3

    const/4 v3, 0x6

    aput-object v7, v2, v3

    const/4 v3, 0x7

    aput-object v8, v2, v3

    const/16 v3, 0x8

    aput-object v9, v2, v3

    const/16 v3, 0x9

    aput-object v10, v2, v3

    const/16 v3, 0xa

    aput-object v11, v2, v3

    const/16 v4, 0xb

    aput-object v12, v2, v4

    const/16 v4, 0xc

    aput-object v13, v2, v4

    const/16 v4, 0xd

    aput-object v14, v2, v4

    const/16 v4, 0xe

    aput-object v15, v2, v4

    const/16 v4, 0xf

    aput-object v17, v2, v4

    const/4 v4, 0x0

    const/16 v5, 0x10

    :goto_69
    if-ge v4, v5, :cond_73

    aget-object v6, v2, v4

    if-eqz v6, :cond_70

    goto :goto_a3

    :cond_70
    add-int/lit8 v4, v4, 0x1

    goto :goto_69

    :cond_73
    iget-object v2, v0, Lah/m1;->r:Ljava/lang/Boolean;

    iget-object v4, v0, Lah/m1;->s:Ljava/lang/Boolean;

    new-array v5, v1, [Ljava/lang/Boolean;

    aput-object v2, v5, v19

    aput-object v4, v5, v16

    const/4 v2, 0x0

    :goto_7e
    if-ge v2, v1, :cond_8e

    aget-object v4, v5, v2

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8b

    goto :goto_a3

    :cond_8b
    add-int/lit8 v2, v2, 0x1

    goto :goto_7e

    :cond_8e
    iget-object v1, v0, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz v1, :cond_97

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_98

    :cond_97
    const/4 v1, 0x0

    :goto_98
    if-ge v1, v3, :cond_a3

    iget-object v1, v0, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a3

    return v16

    :cond_a3
    :goto_a3
    return v19
.end method

.method public final d(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lah/m1;->u:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    if-nez p1, :cond_1a

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :cond_1a
    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1d
    iput-object v0, p0, Lah/m1;->u:Ljava/lang/Object;

    return-void
.end method

.method public final e(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ";"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    const-string v0, "tags"

    invoke-virtual {p0, p1, v0}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    iget-object v0, p0, Lah/m1;->a:Ljava/lang/String;

    instance-of v1, p1, Lah/m1;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    check-cast p1, Lah/m1;

    goto :goto_b

    :cond_a
    move-object p1, v2

    :goto_b
    if-eqz p1, :cond_f

    iget-object v2, p1, Lah/m1;->a:Ljava/lang/String;

    :cond_f
    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f(Ljava/lang/Integer;)V
    .registers 3

    const-string v0, "vtrk"

    invoke-virtual {p0, p1, v0}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final g(Lvh/i1;)Ljava/lang/String;
    .registers 6

    iget-object v0, p1, Lvh/i1;->a:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    new-instance v1, Landroid/util/JsonWriter;

    invoke-direct {v1, p1}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V

    :try_start_b
    invoke-virtual {v1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    const-string p1, "id"

    invoke-virtual {v1, p1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p1

    iget-object v2, p0, Lah/m1;->a:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    iget-object p1, p0, Lah/m1;->b:Ljava/lang/String;

    if-eqz p1, :cond_2a

    const-string v2, "name"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    goto :goto_2a

    :catchall_27
    move-exception p1

    goto/16 :goto_1aa

    :cond_2a
    :goto_2a
    iget-object p1, p0, Lah/m1;->c:Ljava/lang/Integer;

    if-eqz p1, :cond_3f

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "audioDelay"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_3f
    iget-object p1, p0, Lah/m1;->d:Ljava/lang/Integer;

    if-eqz p1, :cond_54

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "audioTrack"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_54
    iget-object p1, p0, Lah/m1;->e:Ljava/lang/String;

    if-eqz p1, :cond_61

    const-string v2, "category"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_61
    iget-object p1, p0, Lah/m1;->f:Ljava/lang/Integer;

    if-eqz p1, :cond_76

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "subTrack"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_76
    iget-object p1, p0, Lah/m1;->g:Ljava/lang/Boolean;

    if-eqz p1, :cond_87

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v2, "child"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_87
    iget-object p1, p0, Lah/m1;->h:Ljava/lang/Integer;

    if-eqz p1, :cond_9c

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "order"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_9c
    iget-object p1, p0, Lah/m1;->i:Ljava/lang/Integer;

    if-eqz p1, :cond_b1

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "num"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_b1
    iget-object p1, p0, Lah/m1;->j:Ljava/lang/Boolean;

    if-eqz p1, :cond_c2

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v2, "restricted"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_c2
    iget-object p1, p0, Lah/m1;->k:Ljava/lang/Boolean;

    if-eqz p1, :cond_d3

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v2, "soundSoft"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_d3
    iget-object p1, p0, Lah/m1;->l:Ljava/lang/String;

    if-eqz p1, :cond_e0

    const-string v2, "logoFile"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_e0
    iget-object p1, p0, Lah/m1;->m:Ljava/lang/Integer;

    if-eqz p1, :cond_f5

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "tz"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_f5
    iget-object p1, p0, Lah/m1;->n:Ljava/lang/String;

    if-eqz p1, :cond_102

    const-string v2, "resize"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_102
    iget-object p1, p0, Lah/m1;->o:Ljava/lang/Integer;

    if-eqz p1, :cond_117

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "zoom"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_117
    iget-object p1, p0, Lah/m1;->p:Ljava/lang/Boolean;

    if-eqz p1, :cond_128

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v2, "dup1"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_128
    iget-object p1, p0, Lah/m1;->q:Ljava/lang/Integer;

    if-eqz p1, :cond_13d

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "codec"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_13d
    iget-object p1, p0, Lah/m1;->r:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v3, 0x1

    if-eqz p1, :cond_151

    const-string p1, "fav"

    invoke-virtual {v1, p1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_151
    iget-object p1, p0, Lah/m1;->s:Ljava/lang/Boolean;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_162

    const-string p1, "hide"

    invoke-virtual {v1, p1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_162
    iget-object p1, p0, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz p1, :cond_177

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "cnt"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_177
    sget-object p1, Lah/m1;->v:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_187
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lah/i1;

    iget-object v2, v2, Lah/i1;->b:Lpc/p;

    invoke-interface {v2, p0, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_187

    :cond_19f
    invoke-virtual {v1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;
    :try_end_1a2
    .catchall {:try_start_b .. :try_end_1a2} :catchall_27

    invoke-virtual {v1}, Landroid/util/JsonWriter;->close()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :goto_1aa
    :try_start_1aa
    throw p1
    :try_end_1ab
    .catchall {:try_start_1aa .. :try_end_1ab} :catchall_1ab

    :catchall_1ab
    move-exception v0

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lah/m1;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    new-instance v0, Lvh/i1;

    invoke-direct {v0}, Lvh/i1;-><init>()V

    invoke-virtual {p0, v0}, Lah/m1;->g(Lvh/i1;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
