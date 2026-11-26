###### Class j$.time.format.f (j$.time.format.f)
.class public final Lj$/time/format/f;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/format/g;


# instance fields
.field public final a:[Lj$/time/format/g;

.field public final b:Z


# direct methods
.method public constructor <init>(Ljava/util/List;Z)V
    .registers 4

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lj$/time/format/g;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lj$/time/format/g;

    invoke-direct {p0, p1, p2}, Lj$/time/format/f;-><init>([Lj$/time/format/g;Z)V

    return-void
.end method

.method public constructor <init>([Lj$/time/format/g;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/format/f;->a:[Lj$/time/format/g;

    iput-boolean p2, p0, Lj$/time/format/f;->b:Z

    return-void
.end method


# virtual methods
.method public final i(Lj$/time/format/q;Ljava/lang/StringBuilder;)Z
    .registers 10

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v1, 0x1

    iget-boolean v2, p0, Lj$/time/format/f;->b:Z

    if-eqz v2, :cond_e

    iget v3, p1, Lj$/time/format/q;->c:I

    add-int/2addr v3, v1

    iput v3, p1, Lj$/time/format/q;->c:I

    :cond_e
    :try_start_e
    iget-object v3, p0, Lj$/time/format/f;->a:[Lj$/time/format/g;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_12
    if-ge v5, v4, :cond_2c

    aget-object v6, v3, v5

    invoke-interface {v6, p1, p2}, Lj$/time/format/g;->i(Lj$/time/format/q;Ljava/lang/StringBuilder;)Z

    move-result v6

    if-nez v6, :cond_29

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_1f
    .catchall {:try_start_e .. :try_end_1f} :catchall_27

    if-eqz v2, :cond_2f

    :goto_21
    iget p2, p1, Lj$/time/format/q;->c:I

    sub-int/2addr p2, v1

    iput p2, p1, Lj$/time/format/q;->c:I

    return v1

    :catchall_27
    move-exception p2

    goto :goto_30

    :cond_29
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_2c
    if-eqz v2, :cond_2f

    goto :goto_21

    :cond_2f
    return v1

    :goto_30
    if-eqz v2, :cond_37

    iget v0, p1, Lj$/time/format/q;->c:I

    sub-int/2addr v0, v1

    iput v0, p1, Lj$/time/format/q;->c:I

    :cond_37
    throw p2
.end method

.method public final toString()Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lj$/time/format/f;->a:[Lj$/time/format/g;

    if-eqz v1, :cond_2b

    iget-boolean v2, p0, Lj$/time/format/f;->b:Z

    if-eqz v2, :cond_10

    const-string v3, "["

    goto :goto_12

    :cond_10
    const-string v3, "("

    :goto_12
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_17
    if-ge v4, v3, :cond_21

    aget-object v5, v1, v4

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_21
    if-eqz v2, :cond_26

    const-string v1, "]"

    goto :goto_28

    :cond_26
    const-string v1, ")"

    :goto_28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
