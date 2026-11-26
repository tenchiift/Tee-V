###### Class com.google.android.gms.internal.cast.h2 (com.google.android.gms.internal.cast.h2)
.class public final Lcom/google/android/gms/internal/cast/h2;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/m6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/m6<",
            "Ljava/lang/Integer;",
            "Lcom/google/android/gms/internal/cast/c2;",
            ">;"
        }
    .end annotation
.end field

.field private static final zze:Lcom/google/android/gms/internal/cast/h2;


# instance fields
.field private zzf:I

.field private zzg:Lcom/google/android/gms/internal/cast/n2;

.field private zzh:Lcom/google/android/gms/internal/cast/c4;

.field private zzi:Lcom/google/android/gms/internal/cast/o6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/o6<",
            "Lcom/google/android/gms/internal/cast/y3;",
            ">;"
        }
    .end annotation
.end field

.field private zzj:Lcom/google/android/gms/internal/cast/l6;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/t1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/h2;->zzb:Lcom/google/android/gms/internal/cast/m6;

    new-instance v0, Lcom/google/android/gms/internal/cast/h2;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/h2;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/h2;->zze:Lcom/google/android/gms/internal/cast/h2;

    const-class v1, Lcom/google/android/gms/internal/cast/h2;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/cast/r7;->d:Lcom/google/android/gms/internal/cast/r7;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/h2;->zzi:Lcom/google/android/gms/internal/cast/o6;

    sget-object v0, Lcom/google/android/gms/internal/cast/j6;->d:Lcom/google/android/gms/internal/cast/j6;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/h2;->zzj:Lcom/google/android/gms/internal/cast/l6;

    return-void
.end method

.method public static i()Lcom/google/android/gms/internal/cast/g2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/h2;->zze:Lcom/google/android/gms/internal/cast/h2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/i6;->f()Lcom/google/android/gms/internal/cast/g6;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/g2;

    return-object v0
.end method

.method public static synthetic j()Lcom/google/android/gms/internal/cast/h2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/h2;->zze:Lcom/google/android/gms/internal/cast/h2;

    return-object v0
.end method

.method public static synthetic k(Lcom/google/android/gms/internal/cast/h2;Lcom/google/android/gms/internal/cast/n2;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/h2;->zzg:Lcom/google/android/gms/internal/cast/n2;

    iget p1, p0, Lcom/google/android/gms/internal/cast/h2;->zzf:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/google/android/gms/internal/cast/h2;->zzf:I

    return-void
.end method

.method public static l(Lcom/google/android/gms/internal/cast/h2;Ljava/util/ArrayList;)V
    .registers 6

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/h2;->zzj:Lcom/google/android/gms/internal/cast/l6;

    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/cast/o5;

    iget-boolean v1, v1, Lcom/google/android/gms/internal/cast/o5;->a:Z

    if-nez v1, :cond_2f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_12

    const/16 v1, 0xa

    goto :goto_13

    :cond_12
    add-int/2addr v1, v1

    :goto_13
    check-cast v0, Lcom/google/android/gms/internal/cast/j6;

    iget v2, v0, Lcom/google/android/gms/internal/cast/j6;->c:I

    if-lt v1, v2, :cond_29

    new-instance v2, Lcom/google/android/gms/internal/cast/j6;

    iget-object v3, v0, Lcom/google/android/gms/internal/cast/j6;->b:[I

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iget v0, v0, Lcom/google/android/gms/internal/cast/j6;->c:I

    invoke-direct {v2, v0, v1}, Lcom/google/android/gms/internal/cast/j6;-><init>(I[I)V

    iput-object v2, p0, Lcom/google/android/gms/internal/cast/h2;->zzj:Lcom/google/android/gms/internal/cast/l6;

    goto :goto_2f

    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_2f
    :goto_2f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_34
    if-ge v1, v0, :cond_48

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lcom/google/android/gms/internal/cast/c2;

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/h2;->zzj:Lcom/google/android/gms/internal/cast/l6;

    iget v2, v2, Lcom/google/android/gms/internal/cast/c2;->a:I

    check-cast v3, Lcom/google/android/gms/internal/cast/j6;

    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/cast/j6;->b(I)V

    goto :goto_34

    :cond_48
    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 9

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_4f

    const/4 v0, 0x5

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_24

    if-eq p1, v2, :cond_1e

    if-eq p1, v1, :cond_16

    if-eq p1, v0, :cond_13

    const/4 p1, 0x0

    return-object p1

    :cond_13
    sget-object p1, Lcom/google/android/gms/internal/cast/h2;->zze:Lcom/google/android/gms/internal/cast/h2;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/g2;

    sget-object p2, Lcom/google/android/gms/internal/cast/h2;->zze:Lcom/google/android/gms/internal/cast/h2;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/h2;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/h2;-><init>()V

    return-object p1

    :cond_24
    const/4 p1, 0x7

    new-array p1, p1, [Ljava/lang/Object;

    const-string v4, "zzf"

    const/4 v5, 0x0

    aput-object v4, p1, v5

    const-string v4, "zzg"

    aput-object v4, p1, p2

    const-string p2, "zzh"

    aput-object p2, p1, v3

    const-string p2, "zzi"

    aput-object p2, p1, v2

    const-class p2, Lcom/google/android/gms/internal/cast/y3;

    aput-object p2, p1, v1

    const-string p2, "zzj"

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/p1;->c:Lcom/google/android/gms/internal/cast/p1;

    const/4 v0, 0x6

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/h2;->zze:Lcom/google/android/gms/internal/cast/h2;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001\u1009\u0000\u0002\u1009\u0001\u0003\u001b\u0004\u001e"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4f
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
