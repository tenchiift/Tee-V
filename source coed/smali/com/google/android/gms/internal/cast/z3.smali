###### Class com.google.android.gms.internal.cast.z3 (com.google.android.gms.internal.cast.z3)
.class public final Lcom/google/android/gms/internal/cast/z3;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/z3;


# instance fields
.field private zze:I

.field private zzf:I

.field private zzg:I

.field private zzh:I

.field private zzi:B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/z3;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/z3;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/z3;->zzb:Lcom/google/android/gms/internal/cast/z3;

    const-class v1, Lcom/google/android/gms/internal/cast/z3;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/cast/z3;->zzi:B

    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 9

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_4f

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eq p1, v5, :cond_2a

    if-eq p1, v4, :cond_24

    if-eq p1, v3, :cond_1c

    if-eq p1, v2, :cond_19

    if-nez p2, :cond_15

    const/4 v0, 0x0

    :cond_15
    iput-byte v0, p0, Lcom/google/android/gms/internal/cast/z3;->zzi:B

    const/4 p1, 0x0

    return-object p1

    :cond_19
    sget-object p1, Lcom/google/android/gms/internal/cast/z3;->zzb:Lcom/google/android/gms/internal/cast/z3;

    return-object p1

    :cond_1c
    new-instance p1, Lcom/google/android/gms/internal/cast/e2;

    sget-object p2, Lcom/google/android/gms/internal/cast/z3;->zzb:Lcom/google/android/gms/internal/cast/z3;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_24
    new-instance p1, Lcom/google/android/gms/internal/cast/z3;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/z3;-><init>()V

    return-object p1

    :cond_2a
    const/4 p1, 0x6

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "zze"

    aput-object p2, p1, v1

    const-string p2, "zzf"

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/p1;->b:Lcom/google/android/gms/internal/cast/p1;

    aput-object p2, p1, v5

    const-string p2, "zzg"

    aput-object p2, p1, v4

    const-string p2, "zzh"

    aput-object p2, p1, v3

    sget-object p2, Lcom/google/android/gms/internal/cast/q1;->c:Lcom/google/android/gms/internal/cast/q1;

    aput-object p2, p1, v2

    sget-object p2, Lcom/google/android/gms/internal/cast/z3;->zzb:Lcom/google/android/gms/internal/cast/z3;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0001\u0001\u150c\u0000\u0002\u1004\u0001\u0003\u100c\u0002"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_4f
    iget-byte p1, p0, Lcom/google/android/gms/internal/cast/z3;->zzi:B

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
