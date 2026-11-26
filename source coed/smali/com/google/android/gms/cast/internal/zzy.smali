###### Class com.google.android.gms.cast.internal.zzy (com.google.android.gms.cast.internal.zzy)
.class public final Lcom/google/android/gms/cast/internal/zzy;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/internal/zzy;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:D

.field public final b:Z

.field public final c:I

.field public final d:Lcom/google/android/gms/cast/ApplicationMetadata;

.field public final e:I

.field public final f:Lcom/google/android/gms/cast/zzar;

.field public final g:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lo7/i0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/internal/zzy;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 11

    const/4 v7, 0x0

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lcom/google/android/gms/cast/internal/zzy;-><init>(DZILcom/google/android/gms/cast/ApplicationMetadata;ILcom/google/android/gms/cast/zzar;D)V

    return-void
.end method

.method public constructor <init>(DZILcom/google/android/gms/cast/ApplicationMetadata;ILcom/google/android/gms/cast/zzar;D)V
    .registers 10

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput-wide p1, p0, Lcom/google/android/gms/cast/internal/zzy;->a:D

    iput-boolean p3, p0, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    iput p4, p0, Lcom/google/android/gms/cast/internal/zzy;->c:I

    iput-object p5, p0, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput p6, p0, Lcom/google/android/gms/cast/internal/zzy;->e:I

    iput-object p7, p0, Lcom/google/android/gms/cast/internal/zzy;->f:Lcom/google/android/gms/cast/zzar;

    iput-wide p8, p0, Lcom/google/android/gms/cast/internal/zzy;->g:D

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/google/android/gms/cast/internal/zzy;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/google/android/gms/cast/internal/zzy;

    iget-wide v3, p0, Lcom/google/android/gms/cast/internal/zzy;->a:D

    iget-wide v5, p1, Lcom/google/android/gms/cast/internal/zzy;->a:D

    cmpl-double v1, v3, v5

    if-nez v1, :cond_41

    iget-boolean v1, p0, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    iget-boolean v3, p1, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    if-ne v1, v3, :cond_41

    iget v1, p0, Lcom/google/android/gms/cast/internal/zzy;->c:I

    iget v3, p1, Lcom/google/android/gms/cast/internal/zzy;->c:I

    if-ne v1, v3, :cond_41

    iget-object v1, p0, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    iget-object v3, p1, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    iget v1, p0, Lcom/google/android/gms/cast/internal/zzy;->e:I

    iget v3, p1, Lcom/google/android/gms/cast/internal/zzy;->e:I

    if-ne v1, v3, :cond_41

    iget-object v1, p0, Lcom/google/android/gms/cast/internal/zzy;->f:Lcom/google/android/gms/cast/zzar;

    invoke-static {v1, v1}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41

    iget-wide v3, p0, Lcom/google/android/gms/cast/internal/zzy;->g:D

    iget-wide v5, p1, Lcom/google/android/gms/cast/internal/zzy;->g:D

    cmpl-double p1, v3, v5

    if-nez p1, :cond_41

    return v0

    :cond_41
    return v2
.end method

.method public final hashCode()I
    .registers 8

    iget-wide v0, p0, Lcom/google/android/gms/cast/internal/zzy;->a:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget-boolean v1, p0, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/cast/internal/zzy;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/google/android/gms/cast/internal/zzy;->e:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-wide v4, p0, Lcom/google/android/gms/cast/internal/zzy;->g:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/4 v5, 0x7

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    aput-object v1, v5, v0

    const/4 v0, 0x4

    aput-object v3, v5, v0

    const/4 v0, 0x5

    iget-object v1, p0, Lcom/google/android/gms/cast/internal/zzy;->f:Lcom/google/android/gms/cast/zzar;

    aput-object v1, v5, v0

    const/4 v0, 0x6

    aput-object v4, v5, v0

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 8

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x2

    const/16 v2, 0x8

    invoke-static {p1, v1, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-wide v3, p0, Lcom/google/android/gms/cast/internal/zzy;->a:D

    invoke-virtual {p1, v3, v4}, Landroid/os/Parcel;->writeDouble(D)V

    const/4 v1, 0x3

    const/4 v3, 0x4

    invoke-static {p1, v1, v3}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean v1, p0, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, v3, v3}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/internal/zzy;->c:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, 0x5

    iget-object v4, p0, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    invoke-static {p1, v1, v4, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 v1, 0x6

    invoke-static {p1, v1, v3}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/internal/zzy;->e:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, 0x7

    iget-object v3, p0, Lcom/google/android/gms/cast/internal/zzy;->f:Lcom/google/android/gms/cast/zzar;

    invoke-static {p1, v1, v3, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    invoke-static {p1, v2, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-wide v1, p0, Lcom/google/android/gms/cast/internal/zzy;->g:D

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeDouble(D)V

    invoke-static {p1, v0}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method
