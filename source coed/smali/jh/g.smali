###### Class jh.g (jh.g)
.class public final Ljh/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljh/j;

.field public final b:Ljh/j;

.field public final c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljh/j;

    sget-object v1, Lng/j;->f:Lng/j;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iput-object v0, p0, Ljh/g;->a:Ljh/j;

    new-instance v3, Ljh/j;

    invoke-direct {v3, v2, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iput-object v3, p0, Ljh/g;->b:Ljh/j;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ljh/g;->c:Ljava/util/HashMap;

    invoke-static {}, Ljh/b0;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljh/j;->k(Ljava/lang/String;)V

    const-string v1, "root_vod"

    const-string v2, "_bt"

    invoke-virtual {v0, v2, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x22f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Ljh/j;->g:Ljava/lang/Integer;

    invoke-static {}, Ljh/b0;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljh/j;->k(Ljava/lang/String;)V

    const-string v0, "root_series"

    invoke-virtual {v3, v2, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x331

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v3, Ljh/j;->g:Ljava/lang/Integer;

    return-void
.end method

.method public static a(Ljh/j;Ljh/g$d;)V
    .registers 11

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->c:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->p:Ljava/lang/String;

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->m:Ljava/lang/Object;

    const/4 v2, 0x0

    if-eqz v1, :cond_39

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1c
    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/g$c;

    iget-object v4, v4, Ljh/g$c;->a:Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1c

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_34
    invoke-static {v3}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    goto :goto_3a

    :cond_39
    move-object v1, v2

    :goto_3a
    iput-object v1, v0, Lfg/c;->c:Ljava/util/List;

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->b:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->b:Ljava/lang/String;

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->h:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x6

    const/16 v5, 0x2c

    const/4 v6, 0x0

    if-eqz v1, :cond_83

    new-array v7, v3, [C

    aput-char v5, v7, v6

    invoke-static {v1, v7, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_68
    :goto_68
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_68

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_68

    :cond_7e
    invoke-static {v7}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    goto :goto_84

    :cond_83
    move-object v1, v2

    :goto_84
    iput-object v1, v0, Lfg/c;->d:Ljava/util/List;

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->g:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_be

    new-array v7, v3, [C

    aput-char v5, v7, v6

    invoke-static {v1, v7, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a3
    :goto_a3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_a3

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a3

    :cond_b9
    invoke-static {v7}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    goto :goto_bf

    :cond_be
    move-object v1, v2

    :goto_bf
    iput-object v1, v0, Lfg/c;->e:Ljava/util/List;

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->j:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f8

    new-array v2, v3, [C

    aput-char v5, v2, v6

    invoke-static {v1, v2, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_de
    :goto_de
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_de

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_de

    :cond_f4
    invoke-static {v2}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    :cond_f8
    iput-object v2, v0, Lfg/c;->n:Ljava/util/List;

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->e:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    if-eqz v1, :cond_111

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_111

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_112

    :cond_111
    const/4 v1, 0x0

    :goto_112
    iput v1, v0, Lfg/c;->f:I

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->p:Ljava/lang/Integer;

    if-eqz v1, :cond_11f

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_120

    :cond_11f
    const/4 v1, 0x0

    :goto_120
    iput v1, v0, Lfg/c;->r:I

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->d:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_137

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_137

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_138

    :cond_137
    const/4 v1, 0x0

    :goto_138
    int-to-long v3, v1

    const-wide/32 v7, 0xea60

    mul-long v3, v3, v7

    iput-wide v3, v0, Lfg/c;->h:J

    iget-object v0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Ljh/g$d;->f:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15c

    const/16 v3, 0x2b

    invoke-static {v3, v1, v1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15c

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_15c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :cond_15c
    iput v6, v0, Lfg/c;->o:I

    iget-object p0, p0, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Ljh/g$d;->i:Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_173

    invoke-static {p1}, Lxc/k;->l(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    if-eqz p1, :cond_173

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_175

    :cond_173
    const-wide/16 v0, 0x0

    :goto_175
    iput-wide v0, p0, Lfg/c;->q:D

    return-void
.end method

.method public static b(Ljh/j;)V
    .registers 13

    iget-object v0, p0, Ljh/j;->d:Lag/y;

    iget v1, v0, Lag/y;->b:I

    const/4 v2, 0x0

    if-lez v1, :cond_9

    move-object v1, v0

    goto :goto_a

    :cond_9
    move-object v1, v2

    :goto_a
    if-eqz v1, :cond_a8

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Lag/y;->clear()V

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/j;

    iget-object v5, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v5}, Lfg/c;->g()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_3f

    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v5, v2

    :goto_3d
    if-nez v5, :cond_50

    :cond_3f
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130074

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :cond_50
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :goto_5d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v8, v6, 0x1

    if-ltz v6, :cond_a4

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_75

    move-object v9, v7

    goto :goto_7d

    :cond_75
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_7d
    invoke-virtual {v3, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_93

    new-instance v10, Ljh/j;

    sget-object v11, Lng/j;->f:Lng/j;

    invoke-direct {v10, p0, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v0, v10}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10, v7}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-interface {v3, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_93
    check-cast v10, Ljh/j;

    if-nez v6, :cond_9f

    iput-object v10, v4, Ljh/j;->a:Ljh/j;

    iget-object v6, v10, Ljh/j;->d:Lag/y;

    invoke-virtual {v6, v4}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    :cond_9f
    invoke-static {v10, v4}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    :goto_a2
    move v6, v8

    goto :goto_5d

    :cond_a4
    invoke-static {}, Ldc/l;->N()V

    throw v2

    :cond_a8
    return-void
.end method

###### Class jh.g.a (jh.g$a)
.class public final Ljh/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class jh.g.b (jh.g$b)
.class public final Ljh/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Ljh/g$b;->a:Ljava/lang/String;

    return-void
.end method

###### Class jh.g.c (jh.g$c)
.class public final Ljh/g$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Ljh/g$c;->a:Ljava/lang/String;

    return-void
.end method

###### Class jh.g.d (jh.g$d)
.class public final Ljh/g$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Z

.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/Object;

.field public o:Ljava/lang/Object;

.field public p:Ljava/lang/Integer;

###### Class jh.g.e (jh.g$e)
.class public final Ljh/g$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public a:I

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class jh.g.f (jh.g$f)
.class public final synthetic Ljh/g$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "f"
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
    sget-object v1, Landroid/util/JsonToken;->BEGIN_ARRAY:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    sput-object v0, Ljh/g$f;->a:[I

    return-void
.end method
