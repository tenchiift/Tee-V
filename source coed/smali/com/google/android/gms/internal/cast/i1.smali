###### Class com.google.android.gms.internal.cast.i1 (com.google.android.gms.internal.cast.i1)
.class public final Lcom/google/android/gms/internal/cast/i1;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/i1;


# instance fields
.field private zze:I

.field private zzf:I

.field private zzg:I

.field private zzh:I

.field private zzi:I

.field private zzj:I

.field private zzk:I

.field private zzl:I

.field private zzm:I

.field private zzn:I

.field private zzo:I

.field private zzp:I

.field private zzq:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/i1;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/i1;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/i1;->zzb:Lcom/google/android/gms/internal/cast/i1;

    const-class v1, Lcom/google/android/gms/internal/cast/i1;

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
    .registers 9

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_97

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
    sget-object p1, Lcom/google/android/gms/internal/cast/i1;->zzb:Lcom/google/android/gms/internal/cast/i1;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/d1;

    sget-object p2, Lcom/google/android/gms/internal/cast/i1;->zzb:Lcom/google/android/gms/internal/cast/i1;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/i1;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/i1;-><init>()V

    return-object p1

    :cond_24
    const/16 p1, 0x13

    new-array p1, p1, [Ljava/lang/Object;

    const-string v4, "zze"

    const/4 v5, 0x0

    aput-object v4, p1, v5

    const-string v4, "zzf"

    aput-object v4, p1, p2

    const-string p2, "zzg"

    aput-object p2, p1, v3

    const-string p2, "zzh"

    aput-object p2, p1, v2

    sget-object p2, Lcom/google/android/gms/internal/cast/e1;->a:Lcom/google/android/gms/internal/cast/e1;

    aput-object p2, p1, v1

    const-string p2, "zzi"

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/f1;->a:Lcom/google/android/gms/internal/cast/f1;

    const/4 v0, 0x6

    aput-object p2, p1, v0

    const-string p2, "zzj"

    const/4 v0, 0x7

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/c1;->a:Lcom/google/android/gms/internal/cast/c1;

    const/16 v0, 0x8

    aput-object p2, p1, v0

    const-string p2, "zzk"

    const/16 v0, 0x9

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/g1;->a:Lcom/google/android/gms/internal/cast/g1;

    const/16 v0, 0xa

    aput-object p2, p1, v0

    const-string p2, "zzl"

    const/16 v0, 0xb

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/h1;->a:Lcom/google/android/gms/internal/cast/h1;

    const/16 v0, 0xc

    aput-object p2, p1, v0

    const-string p2, "zzm"

    const/16 v0, 0xd

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/b1;->a:Lcom/google/android/gms/internal/cast/b1;

    const/16 v0, 0xe

    aput-object p2, p1, v0

    const-string p2, "zzn"

    const/16 v0, 0xf

    aput-object p2, p1, v0

    const-string p2, "zzo"

    const/16 v0, 0x10

    aput-object p2, p1, v0

    const-string p2, "zzp"

    const/16 v0, 0x11

    aput-object p2, p1, v0

    const-string p2, "zzq"

    const/16 v0, 0x12

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/i1;->zzb:Lcom/google/android/gms/internal/cast/i1;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u000c\u0000\u0001\u0001\u000c\u000c\u0000\u0000\u0000\u0001\u1004\u0000\u0002\u1004\u0001\u0003\u100c\u0002\u0004\u100c\u0003\u0005\u100c\u0004\u0006\u100c\u0005\u0007\u100c\u0006\u0008\u100c\u0007\t\u1004\u0008\n\u1004\t\u000b\u1004\n\u000c\u1007\u000b"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_97
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
