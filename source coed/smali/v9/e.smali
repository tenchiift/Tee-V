###### Class v9.e (v9.e)
.class public final Lv9/e;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/e;
.implements Lu9/g;


# instance fields
.field public final a:Z

.field public final b:Landroid/util/JsonWriter;

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lu9/d<",
            "*>;>;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lu9/f<",
            "*>;>;"
        }
    .end annotation
.end field

.field public final e:Lu9/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lu9/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Z


# direct methods
.method public constructor <init>(Ljava/io/BufferedWriter;Ljava/util/HashMap;Ljava/util/HashMap;Lv9/a;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lv9/e;->a:Z

    new-instance v0, Landroid/util/JsonWriter;

    invoke-direct {v0, p1}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lv9/e;->b:Landroid/util/JsonWriter;

    iput-object p2, p0, Lv9/e;->c:Ljava/util/Map;

    iput-object p3, p0, Lv9/e;->d:Ljava/util/Map;

    iput-object p4, p0, Lv9/e;->e:Lu9/d;

    iput-boolean p5, p0, Lv9/e;->f:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lv9/e;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lv9/e;->g()V

    iget-object v0, p0, Lv9/e;->b:Landroid/util/JsonWriter;

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    return-object p0
.end method

.method public final b(Lu9/c;J)Lv9/e;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p1, Lu9/c;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lv9/e;->g()V

    iget-object v0, p0, Lv9/e;->b:Landroid/util/JsonWriter;

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    invoke-virtual {p0}, Lv9/e;->g()V

    invoke-virtual {v0, p2, p3}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    return-object p0
.end method

.method public final c(Lu9/c;Ljava/lang/Object;)Lv9/e;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p1, Lu9/c;->a:Ljava/lang/String;

    invoke-virtual {p0, p2, p1}, Lv9/e;->f(Ljava/lang/Object;Ljava/lang/String;)Lv9/e;

    return-object p0
.end method

.method public final d(Z)Lv9/e;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lv9/e;->g()V

    iget-object v0, p0, Lv9/e;->b:Landroid/util/JsonWriter;

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    return-object p0
.end method

.method public final e(Ljava/lang/Object;)Lv9/e;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lv9/e;->b:Landroid/util/JsonWriter;

    if-nez p1, :cond_8

    invoke-virtual {v0}, Landroid/util/JsonWriter;->nullValue()Landroid/util/JsonWriter;

    return-object p0

    :cond_8
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_12

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    return-object p0

    :cond_12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v1, :cond_9c

    instance-of v1, p1, [B

    if-eqz v1, :cond_2f

    check-cast p1, [B

    invoke-virtual {p0}, Lv9/e;->g()V

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    return-object p0

    :cond_2f
    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    instance-of v1, p1, [I

    if-eqz v1, :cond_44

    check-cast p1, [I

    array-length v1, p1

    :goto_39
    if-ge v3, v1, :cond_98

    aget v2, p1, v3

    int-to-long v4, v2

    invoke-virtual {v0, v4, v5}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    add-int/lit8 v3, v3, 0x1

    goto :goto_39

    :cond_44
    instance-of v1, p1, [J

    if-eqz v1, :cond_58

    check-cast p1, [J

    array-length v1, p1

    :goto_4b
    if-ge v3, v1, :cond_98

    aget-wide v4, p1, v3

    invoke-virtual {p0}, Lv9/e;->g()V

    invoke-virtual {v0, v4, v5}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    :cond_58
    instance-of v1, p1, [D

    if-eqz v1, :cond_69

    check-cast p1, [D

    array-length v1, p1

    :goto_5f
    if-ge v3, v1, :cond_98

    aget-wide v4, p1, v3

    invoke-virtual {v0, v4, v5}, Landroid/util/JsonWriter;->value(D)Landroid/util/JsonWriter;

    add-int/lit8 v3, v3, 0x1

    goto :goto_5f

    :cond_69
    instance-of v1, p1, [Z

    if-eqz v1, :cond_7a

    check-cast p1, [Z

    array-length v1, p1

    :goto_70
    if-ge v3, v1, :cond_98

    aget-boolean v2, p1, v3

    invoke-virtual {v0, v2}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    :cond_7a
    instance-of v1, p1, [Ljava/lang/Number;

    if-eqz v1, :cond_8b

    check-cast p1, [Ljava/lang/Number;

    array-length v1, p1

    :goto_81
    if-ge v3, v1, :cond_98

    aget-object v2, p1, v3

    invoke-virtual {p0, v2}, Lv9/e;->e(Ljava/lang/Object;)Lv9/e;

    add-int/lit8 v3, v3, 0x1

    goto :goto_81

    :cond_8b
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    :goto_8e
    if-ge v3, v1, :cond_98

    aget-object v2, p1, v3

    invoke-virtual {p0, v2}, Lv9/e;->e(Ljava/lang/Object;)Lv9/e;

    add-int/lit8 v3, v3, 0x1

    goto :goto_8e

    :cond_98
    invoke-virtual {v0}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    return-object p0

    :cond_9c
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_bb

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lv9/e;->e(Ljava/lang/Object;)Lv9/e;

    goto :goto_a9

    :cond_b7
    invoke-virtual {v0}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    return-object p0

    :cond_bb
    instance-of v1, p1, Ljava/util/Map;

    if-eqz v1, :cond_103

    check-cast p1, Ljava/util/Map;

    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_cc
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ff

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    :try_start_dc
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1, v5}, Lv9/e;->f(Ljava/lang/Object;Ljava/lang/String;)Lv9/e;
    :try_end_e6
    .catch Ljava/lang/ClassCastException; {:try_start_dc .. :try_end_e6} :catch_e7

    goto :goto_cc

    :catch_e7
    move-exception p1

    new-instance v0, Lu9/b;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "Only String keys are currently supported in maps, got %s of type %s instead."

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_ff
    invoke-virtual {v0}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    return-object p0

    :cond_103
    iget-object v1, p0, Lv9/e;->c:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lu9/d;

    if-eqz v1, :cond_11b

    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    invoke-interface {v1, p1, p0}, Lu9/a;->a(Ljava/lang/Object;Lv9/e;)V

    invoke-virtual {v0}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    return-object p0

    :cond_11b
    iget-object v1, p0, Lv9/e;->d:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lu9/f;

    if-eqz v1, :cond_12d

    invoke-interface {v1, p1, p0}, Lu9/a;->a(Ljava/lang/Object;Lv9/e;)V

    return-object p0

    :cond_12d
    instance-of v1, p1, Ljava/lang/Enum;

    if-eqz v1, :cond_13e

    check-cast p1, Ljava/lang/Enum;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lv9/e;->g()V

    invoke-virtual {v0, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    return-object p0

    :cond_13e
    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    iget-object v1, p0, Lv9/e;->e:Lu9/d;

    invoke-interface {v1, p1, p0}, Lu9/a;->a(Ljava/lang/Object;Lv9/e;)V

    invoke-virtual {v0}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    return-object p0
.end method

.method public final f(Ljava/lang/Object;Ljava/lang/String;)Lv9/e;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lv9/e;->f:Z

    iget-object v1, p0, Lv9/e;->b:Landroid/util/JsonWriter;

    if-eqz v0, :cond_13

    if-nez p1, :cond_9

    return-object p0

    :cond_9
    invoke-virtual {p0}, Lv9/e;->g()V

    invoke-virtual {v1, p2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    invoke-virtual {p0, p1}, Lv9/e;->e(Ljava/lang/Object;)Lv9/e;

    return-object p0

    :cond_13
    invoke-virtual {p0}, Lv9/e;->g()V

    invoke-virtual {v1, p2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    if-nez p1, :cond_1f

    invoke-virtual {v1}, Landroid/util/JsonWriter;->nullValue()Landroid/util/JsonWriter;

    return-object p0

    :cond_1f
    invoke-virtual {p0, p1}, Lv9/e;->e(Ljava/lang/Object;)Lv9/e;

    return-object p0
.end method

.method public final g()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lv9/e;->a:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Parent context used since this context was created. Cannot use this context anymore."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
