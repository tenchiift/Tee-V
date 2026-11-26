###### Class f2.c (f2.c)
.class public final Lf2/c;
.super Lf2/b;


# instance fields
.field public final d:Landroid/util/SparseIntArray;

.field public final e:Landroid/os/Parcel;

.field public final f:I

.field public final g:I

.field public final h:Ljava/lang/String;

.field public i:I

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(Landroid/os/Parcel;)V
    .registers 10

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->dataSize()I

    move-result v3

    new-instance v5, Lv/a;

    invoke-direct {v5}, Lv/a;-><init>()V

    new-instance v6, Lv/a;

    invoke-direct {v6}, Lv/a;-><init>()V

    new-instance v7, Lv/a;

    invoke-direct {v7}, Lv/a;-><init>()V

    const-string v4, ""

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lf2/c;-><init>(Landroid/os/Parcel;IILjava/lang/String;Lv/a;Lv/a;Lv/a;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;IILjava/lang/String;Lv/a;Lv/a;Lv/a;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            "II",
            "Ljava/lang/String;",
            "Lv/a<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Lv/a<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Lv/a<",
            "Ljava/lang/String;",
            "Ljava/lang/Class;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p5, p6, p7}, Lf2/b;-><init>(Lv/a;Lv/a;Lv/a;)V

    new-instance p5, Landroid/util/SparseIntArray;

    invoke-direct {p5}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p5, p0, Lf2/c;->d:Landroid/util/SparseIntArray;

    const/4 p5, -0x1

    iput p5, p0, Lf2/c;->i:I

    iput p5, p0, Lf2/c;->k:I

    iput-object p1, p0, Lf2/c;->e:Landroid/os/Parcel;

    iput p2, p0, Lf2/c;->f:I

    iput p3, p0, Lf2/c;->g:I

    iput p2, p0, Lf2/c;->j:I

    iput-object p4, p0, Lf2/c;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Lf2/c;
    .registers 9

    new-instance v0, Lf2/c;

    iget-object v1, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    iget v3, p0, Lf2/c;->j:I

    iget v4, p0, Lf2/c;->f:I

    if-ne v3, v4, :cond_10

    iget v3, p0, Lf2/c;->g:I

    :cond_10
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lf2/c;->h:Ljava/lang/String;

    const-string v6, "  "

    invoke-static {v4, v5, v6}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lf2/b;->b:Lv/a;

    iget-object v7, p0, Lf2/b;->c:Lv/a;

    iget-object v5, p0, Lf2/b;->a:Lv/a;

    invoke-direct/range {v0 .. v7}, Lf2/c;-><init>(Landroid/os/Parcel;IILjava/lang/String;Lv/a;Lv/a;Lv/a;)V

    return-object v0
.end method

.method public final e()Z
    .registers 2

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final f()[B
    .registers 3

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-gez v1, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->readByteArray([B)V

    return-object v1
.end method

.method public final g()Ljava/lang/CharSequence;
    .registers 3

    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    iget-object v1, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-interface {v0, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final h(I)Z
    .registers 4

    :goto_0
    iget v0, p0, Lf2/c;->j:I

    iget v1, p0, Lf2/c;->g:I

    if-ge v0, v1, :cond_31

    iget v0, p0, Lf2/c;->k:I

    if-ne v0, p1, :cond_b

    goto :goto_35

    :cond_b
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_1a

    goto :goto_37

    :cond_1a
    iget v0, p0, Lf2/c;->j:I

    iget-object v1, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lf2/c;->k:I

    iget v1, p0, Lf2/c;->j:I

    add-int/2addr v1, v0

    iput v1, p0, Lf2/c;->j:I

    goto :goto_0

    :cond_31
    iget v0, p0, Lf2/c;->k:I

    if-ne v0, p1, :cond_37

    :goto_35
    const/4 p1, 0x1

    return p1

    :cond_37
    :goto_37
    const/4 p1, 0x0

    return p1
.end method

.method public final i()I
    .registers 2

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    return v0
.end method

.method public final k()Landroid/os/Parcelable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/os/Parcelable;",
            ">()TT;"
        }
    .end annotation

    const-class v0, Lf2/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iget-object v1, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final n(I)V
    .registers 4

    invoke-virtual {p0}, Lf2/c;->w()V

    iput p1, p0, Lf2/c;->i:I

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    iget-object v1, p0, Lf2/c;->d:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lf2/c;->r(I)V

    invoke-virtual {p0, p1}, Lf2/c;->r(I)V

    return-void
.end method

.method public final o(Z)V
    .registers 3

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public final p([B)V
    .registers 4

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    if-eqz p1, :cond_c

    array-length v1, p1

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    return-void

    :cond_c
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public final q(Ljava/lang/CharSequence;)V
    .registers 4

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V

    return-void
.end method

.method public final r(I)V
    .registers 3

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public final t(Landroid/os/Parcelable;)V
    .registers 4

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

.method public final u(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method public final w()V
    .registers 5

    iget v0, p0, Lf2/c;->i:I

    if-ltz v0, :cond_1b

    iget-object v1, p0, Lf2/c;->d:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    iget-object v1, p0, Lf2/c;->e:Landroid/os/Parcel;

    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2

    sub-int v3, v2, v0

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    :cond_1b
    return-void
.end method
