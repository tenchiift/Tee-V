###### Class com.google.android.gms.internal.cast.d3 (com.google.android.gms.internal.cast.d3)
.class public final Lcom/google/android/gms/internal/cast/d3;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/d3;


# instance fields
.field private zze:I

.field private zzf:I

.field private zzg:I

.field private zzh:Lcom/google/android/gms/internal/cast/j2;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/d3;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/d3;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/d3;->zzb:Lcom/google/android/gms/internal/cast/d3;

    const-class v1, Lcom/google/android/gms/internal/cast/d3;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 8

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_45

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
    sget-object p1, Lcom/google/android/gms/internal/cast/d3;->zzb:Lcom/google/android/gms/internal/cast/d3;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/b3;

    sget-object p2, Lcom/google/android/gms/internal/cast/d3;->zzb:Lcom/google/android/gms/internal/cast/d3;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/d3;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/d3;-><init>()V

    return-object p1

    :cond_24
    new-array p1, v0, [Ljava/lang/Object;

    const-string v0, "zze"

    const/4 v4, 0x0

    aput-object v0, p1, v4

    const-string v0, "zzf"

    aput-object v0, p1, p2

    sget-object p2, Lcom/google/android/gms/internal/cast/x1;->a:Lcom/google/android/gms/internal/cast/x1;

    aput-object p2, p1, v3

    const-string p2, "zzg"

    aput-object p2, p1, v2

    const-string p2, "zzh"

    aput-object p2, p1, v1

    sget-object p2, Lcom/google/android/gms/internal/cast/d3;->zzb:Lcom/google/android/gms/internal/cast/d3;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u100c\u0000\u0002\u100b\u0001\u0003\u1009\u0002"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_45
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
