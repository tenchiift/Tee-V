###### Class v5.z (v5.z)
.class public final Lv5/z;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field public final b:[Ll5/w;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/z;->a:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ll5/w;

    iput-object p1, p0, Lv5/z;->b:[Ll5/w;

    return-void
.end method


# virtual methods
.method public final a(Ll5/j;Lv5/d0$c;)V
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lv5/z;->b:[Ll5/w;

    array-length v3, v2

    if-ge v1, v3, :cond_73

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v3, p2, Lv5/d0$c;->d:I

    const/4 v4, 0x3

    invoke-interface {p1, v3, v4}, Ll5/j;->b(II)Ll5/w;

    move-result-object v3

    iget-object v4, p0, Lv5/z;->a:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/Format;

    iget-object v5, v4, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v6, "application/cea-608"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_31

    const-string v6, "application/cea-708"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2f

    goto :goto_31

    :cond_2f
    const/4 v6, 0x0

    goto :goto_32

    :cond_31
    :goto_31
    const/4 v6, 0x1

    :goto_32
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Invalid closed caption mime type provided: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Ld7/a;->a(Ljava/lang/String;Z)V

    iget-object v6, v4, Lcom/google/android/exoplayer2/Format;->a:Ljava/lang/String;

    if-eqz v6, :cond_48

    goto :goto_4d

    :cond_48
    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v6, p2, Lv5/d0$c;->e:Ljava/lang/String;

    :goto_4d
    new-instance v7, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v7}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v6, v7, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v5, v7, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget v5, v4, Lcom/google/android/exoplayer2/Format;->d:I

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->d:I

    iget-object v5, v4, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    iput-object v5, v7, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    iget v5, v4, Lcom/google/android/exoplayer2/Format;->D:I

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->C:I

    iget-object v4, v4, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    iput-object v4, v7, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v7}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v3, v4}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_73
    return-void
.end method
