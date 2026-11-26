###### Class com.rubensousa.dpadrecyclerview.ParentAlignment (com.rubensousa.dpadrecyclerview.ParentAlignment)
.class public final Lcom/rubensousa/dpadrecyclerview/ParentAlignment;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$a;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

.field public final b:I

.field public final c:F

.field public final d:Z

.field public final e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->CREATOR:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$a;

    return-void
.end method

.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;IFZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    iput p2, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    iput p3, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    iput-boolean p4, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    iput-boolean p5, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    const/4 p1, 0x0

    cmpg-float p1, p1, p3

    if-gtz p1, :cond_19

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_19

    return-void

    :cond_19
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "fraction must be a value between 0f and 1f"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    iget-object v3, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    iget v3, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    iget v3, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_25

    return v2

    :cond_25
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    iget-boolean v3, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    if-eq v1, v3, :cond_2c

    return v2

    :cond_2c
    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    iget-boolean p1, p1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    if-eq v1, p1, :cond_33

    return v2

    :cond_33
    return v0
.end method

.method public final hashCode()I
    .registers 5

    iget-object v0, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    const/16 v2, 0x4d5

    const/16 v3, 0x4cf

    if-eqz v0, :cond_21

    const/16 v0, 0x4cf

    goto :goto_23

    :cond_21
    const/16 v0, 0x4d5

    :goto_23
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    if-eqz v0, :cond_2c

    const/16 v2, 0x4cf

    :cond_2c
    add-int/2addr v1, v2

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ParentAlignment(edge="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", fraction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", isFractionEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", preferKeylineOverEdge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget-object p2, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->c:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->d:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget-boolean p2, p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;->e:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method

###### Class com.rubensousa.dpadrecyclerview.ParentAlignment.a (com.rubensousa.dpadrecyclerview.ParentAlignment$a)
.class public final Lcom/rubensousa/dpadrecyclerview/ParentAlignment$a;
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
        "Lcom/rubensousa/dpadrecyclerview/ParentAlignment;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 9

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    sget-object v1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->f:Ljc/a;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Ljc/a;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_20

    const/4 v4, 0x1

    goto :goto_21

    :cond_20
    const/4 v4, 0x0

    :goto_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_28

    const/4 v5, 0x1

    :cond_28
    invoke-direct/range {v0 .. v5}, Lcom/rubensousa/dpadrecyclerview/ParentAlignment;-><init>(Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;IFZZ)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/rubensousa/dpadrecyclerview/ParentAlignment;

    return-object p1
.end method

###### Class com.rubensousa.dpadrecyclerview.ParentAlignment.b (com.rubensousa.dpadrecyclerview.ParentAlignment$b)
.class public final enum Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

.field public static final enum b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

.field public static final enum c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

.field public static final enum d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

.field public static final synthetic e:[Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

.field public static final synthetic f:Ljc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->a:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    new-instance v1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    const-string v3, "MIN"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->b:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    new-instance v3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    const-string v5, "MAX"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->c:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    new-instance v5, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    const-string v7, "MIN_MAX"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->d:Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->e:[Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    new-instance v0, Ljc/a;

    invoke-direct {v0, v7}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->f:Ljc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;
    .registers 2

    const-class v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    return-object p0
.end method

.method public static values()[Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;
    .registers 1

    sget-object v0, Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;->e:[Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/rubensousa/dpadrecyclerview/ParentAlignment$b;

    return-object v0
.end method
