###### Class ah.r (ah.r)
.class public final Lah/r;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/Boolean;

.field public d:Ljava/lang/Integer;

.field public e:Ljava/lang/Integer;

.field public f:Ljava/lang/Integer;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/r;->a:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lah/r;->b:Ljava/lang/String;

    iput-object p1, p0, Lah/r;->c:Ljava/lang/Boolean;

    iput-object p1, p0, Lah/r;->d:Ljava/lang/Integer;

    iput-object p1, p0, Lah/r;->e:Ljava/lang/Integer;

    iput-object p1, p0, Lah/r;->f:Ljava/lang/Integer;

    iput-object p1, p0, Lah/r;->g:Ljava/lang/String;

    iput-object p1, p0, Lah/r;->h:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    iget-object v0, p0, Lah/r;->b:Ljava/lang/String;

    if-nez v0, :cond_24

    iget-object v0, p0, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lah/r;->d:Ljava/lang/Integer;

    if-nez v0, :cond_24

    iget-object v0, p0, Lah/r;->e:Ljava/lang/Integer;

    if-nez v0, :cond_24

    iget-object v0, p0, Lah/r;->f:Ljava/lang/Integer;

    if-nez v0, :cond_24

    iget-object v0, p0, Lah/r;->g:Ljava/lang/String;

    if-nez v0, :cond_24

    iget-object v0, p0, Lah/r;->h:Ljava/lang/Boolean;

    if-nez v0, :cond_24

    const/4 v0, 0x1

    return v0

    :cond_24
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Lvh/i1;)Ljava/lang/String;
    .registers 5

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

    iget-object v2, p0, Lah/r;->a:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    iget-object p1, p0, Lah/r;->b:Ljava/lang/String;

    if-eqz p1, :cond_2a

    const-string v2, "type"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    goto :goto_2a

    :catchall_27
    move-exception p1

    goto/16 :goto_a6

    :cond_2a
    :goto_2a
    iget-object p1, p0, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    const-string p1, "hide"

    invoke-virtual {v1, p1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_3e
    iget-object p1, p0, Lah/r;->d:Ljava/lang/Integer;

    if-eqz p1, :cond_53

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "cnt"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_53
    iget-object p1, p0, Lah/r;->e:Ljava/lang/Integer;

    if-eqz p1, :cond_68

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "order"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_68
    iget-object p1, p0, Lah/r;->f:Ljava/lang/Integer;

    if-eqz p1, :cond_7d

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const-string v2, "sort"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_7d
    iget-object p1, p0, Lah/r;->g:Ljava/lang/String;

    if-eqz p1, :cond_8a

    const-string v2, "folder"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_8a
    iget-object p1, p0, Lah/r;->h:Ljava/lang/Boolean;

    if-eqz p1, :cond_9b

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v2, "restricted"

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/JsonWriter;->value(Z)Landroid/util/JsonWriter;

    :cond_9b
    invoke-virtual {v1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;
    :try_end_9e
    .catchall {:try_start_b .. :try_end_9e} :catchall_27

    invoke-virtual {v1}, Landroid/util/JsonWriter;->close()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :goto_a6
    :try_start_a6
    throw p1
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception v0

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    iget-object v0, p0, Lah/r;->a:Ljava/lang/String;

    instance-of v1, p1, Lah/r;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    check-cast p1, Lah/r;

    goto :goto_b

    :cond_a
    move-object p1, v2

    :goto_b
    if-eqz p1, :cond_f

    iget-object v2, p1, Lah/r;->a:Ljava/lang/String;

    :cond_f
    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lah/r;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    new-instance v0, Lvh/i1;

    invoke-direct {v0}, Lvh/i1;-><init>()V

    invoke-virtual {p0, v0}, Lah/r;->b(Lvh/i1;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
