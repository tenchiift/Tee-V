###### Class com.google.android.gms.internal.cast.w4 (com.google.android.gms.internal.cast.w4)
.class public final Lcom/google/android/gms/internal/cast/w4;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/m6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/m6<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final zze:Lcom/google/android/gms/internal/cast/w4;


# instance fields
.field private zzf:I

.field private zzg:I

.field private zzh:I

.field private zzi:Lcom/google/android/gms/internal/cast/l6;

.field private zzj:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/r1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/w4;->zzb:Lcom/google/android/gms/internal/cast/m6;

    new-instance v0, Lcom/google/android/gms/internal/cast/w4;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/w4;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/w4;->zze:Lcom/google/android/gms/internal/cast/w4;

    const-class v1, Lcom/google/android/gms/internal/cast/w4;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/cast/j6;->d:Lcom/google/android/gms/internal/cast/j6;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/w4;->zzi:Lcom/google/android/gms/internal/cast/l6;

    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 9

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_5b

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
    sget-object p1, Lcom/google/android/gms/internal/cast/w4;->zze:Lcom/google/android/gms/internal/cast/w4;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/x3;

    sget-object p2, Lcom/google/android/gms/internal/cast/w4;->zze:Lcom/google/android/gms/internal/cast/w4;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/w4;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/w4;-><init>()V

    return-object p1

    :cond_24
    const/16 p1, 0x9

    new-array p1, p1, [Ljava/lang/Object;

    const-string v4, "zzf"

    const/4 v5, 0x0

    aput-object v4, p1, v5

    const-string v4, "zzg"

    aput-object v4, p1, p2

    sget-object p2, Lcom/google/android/gms/internal/cast/o1;->c:Lcom/google/android/gms/internal/cast/o1;

    aput-object p2, p1, v3

    const-string p2, "zzh"

    aput-object p2, p1, v2

    sget-object p2, Lcom/google/android/gms/internal/cast/f1;->b:Lcom/google/android/gms/internal/cast/f1;

    aput-object p2, p1, v1

    const-string p2, "zzi"

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/n1;->c:Lcom/google/android/gms/internal/cast/n1;

    const/4 v0, 0x6

    aput-object p2, p1, v0

    const-string p2, "zzj"

    const/4 v0, 0x7

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/u1;->a:Lcom/google/android/gms/internal/cast/u1;

    const/16 v0, 0x8

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/w4;->zze:Lcom/google/android/gms/internal/cast/w4;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u0004\u0000\u0001\u0001\u0005\u0004\u0000\u0001\u0000\u0001\u100c\u0000\u0002\u100c\u0001\u0003\u001e\u0005\u100c\u0002"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_5b
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
