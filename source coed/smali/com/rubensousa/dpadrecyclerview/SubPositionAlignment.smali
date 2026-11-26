###### Class com.rubensousa.dpadrecyclerview.SubPositionAlignment (com.rubensousa.dpadrecyclerview.SubPositionAlignment)
.class public final Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;
.super Ljava/lang/Object;

# interfaces
.implements Lza/r;
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment$a;


# instance fields
.field public final a:I

.field public final b:F

.field public final c:Z

.field public final d:Z

.field public final e:Z

.field public final f:I

.field public final g:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->CREATOR:Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 9

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v1, 0x0

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;-><init>(IFZZZII)V

    return-void
.end method

.method public constructor <init>(IFZZZII)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    iput p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    iput-boolean p3, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    iput-boolean p4, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    iput-boolean p5, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    iput p6, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    iput p7, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    const/4 p1, 0x0

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_1d

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_1d

    return-void

    :cond_1d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "fraction must be a value between 0f and 1f"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    return v0
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    return v0
.end method

.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    iget v3, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    iget v3, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1e

    return v2

    :cond_1e
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    if-eq v1, v3, :cond_25

    return v2

    :cond_25
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    if-eq v1, v3, :cond_2c

    return v2

    :cond_2c
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    if-eq v1, v3, :cond_33

    return v2

    :cond_33
    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    iget v3, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    if-eq v1, v3, :cond_3a

    return v2

    :cond_3a
    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    iget p1, p1, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    if-eq v1, p1, :cond_41

    return v2

    :cond_41
    return v0
.end method

.method public final f()F
    .registers 2

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    return v0
.end method

.method public final getOffset()I
    .registers 2

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    return v0
.end method

.method public final hashCode()I
    .registers 5

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    const/16 v2, 0x4d5

    const/16 v3, 0x4cf

    if-eqz v0, :cond_18

    const/16 v0, 0x4cf

    goto :goto_1a

    :cond_18
    const/16 v0, 0x4d5

    :goto_1a
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    if-eqz v0, :cond_24

    const/16 v0, 0x4cf

    goto :goto_26

    :cond_24
    const/16 v0, 0x4d5

    :goto_26
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    if-eqz v0, :cond_2f

    const/16 v2, 0x4cf

    :cond_2f
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SubPositionAlignment(offset="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", fraction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", isFractionEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", includePadding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", alignToBaseline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", alignmentViewId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", focusViewId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    iget v2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    invoke-static {v0, v2, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->b:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->c:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->d:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->e:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->f:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;->g:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

###### Class com.rubensousa.dpadrecyclerview.SubPositionAlignment.a (com.rubensousa.dpadrecyclerview.SubPositionAlignment$a)
.class public final Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 10

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_14

    const/4 v3, 0x1

    goto :goto_15

    :cond_14
    const/4 v3, 0x0

    :goto_15
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v6

    if-eqz v6, :cond_1c

    const/4 v4, 0x1

    :cond_1c
    const/4 v6, 0x0

    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v7

    if-eqz v7, :cond_24

    goto :goto_25

    :cond_24
    const/4 v5, 0x0

    :goto_25
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    invoke-direct/range {v0 .. v7}, Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;-><init>(IFZZZII)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/rubensousa/dpadrecyclerview/SubPositionAlignment;

    return-object p1
.end method
