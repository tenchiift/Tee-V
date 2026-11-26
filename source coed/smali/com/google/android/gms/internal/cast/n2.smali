###### Class com.google.android.gms.internal.cast.n2 (com.google.android.gms.internal.cast.n2)
.class public final Lcom/google/android/gms/internal/cast/n2;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/n2;


# instance fields
.field private zze:I

.field private zzf:Ljava/lang/String;

.field private zzg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/n2;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/n2;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/n2;->zzb:Lcom/google/android/gms/internal/cast/n2;

    const-class v1, Lcom/google/android/gms/internal/cast/n2;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/n2;->zzf:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/n2;->zzg:Ljava/lang/String;

    return-void
.end method

.method public static i()Lcom/google/android/gms/internal/cast/m2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/n2;->zzb:Lcom/google/android/gms/internal/cast/n2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/i6;->f()Lcom/google/android/gms/internal/cast/g6;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/m2;

    return-object v0
.end method

.method public static synthetic j()Lcom/google/android/gms/internal/cast/n2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/n2;->zzb:Lcom/google/android/gms/internal/cast/n2;

    return-object v0
.end method

.method public static synthetic k(Lcom/google/android/gms/internal/cast/n2;Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lcom/google/android/gms/internal/cast/n2;->zze:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/cast/n2;->zze:I

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n2;->zzf:Ljava/lang/String;

    return-void
.end method

.method public static synthetic l(Lcom/google/android/gms/internal/cast/n2;Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lcom/google/android/gms/internal/cast/n2;->zze:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/google/android/gms/internal/cast/n2;->zze:I

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/n2;->zzg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 6

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_3d

    const/4 v0, 0x3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_24

    if-eq p1, v0, :cond_1e

    const/4 p2, 0x4

    if-eq p1, p2, :cond_16

    const/4 p2, 0x5

    if-eq p1, p2, :cond_13

    const/4 p1, 0x0

    return-object p1

    :cond_13
    sget-object p1, Lcom/google/android/gms/internal/cast/n2;->zzb:Lcom/google/android/gms/internal/cast/n2;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/m2;

    sget-object p2, Lcom/google/android/gms/internal/cast/n2;->zzb:Lcom/google/android/gms/internal/cast/n2;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/n2;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/n2;-><init>()V

    return-object p1

    :cond_24
    new-array p1, v0, [Ljava/lang/Object;

    const-string v0, "zze"

    const/4 v2, 0x0

    aput-object v0, p1, v2

    const-string v0, "zzf"

    aput-object v0, p1, p2

    const-string p2, "zzg"

    aput-object p2, p1, v1

    sget-object p2, Lcom/google/android/gms/internal/cast/n2;->zzb:Lcom/google/android/gms/internal/cast/n2;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_3d
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
