###### Class com.google.android.gms.internal.cast.l2 (com.google.android.gms.internal.cast.l2)
.class public final Lcom/google/android/gms/internal/cast/l2;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/l2;


# instance fields
.field private zze:I

.field private zzf:I

.field private zzg:Z

.field private zzh:I

.field private zzi:Z

.field private zzj:Lcom/google/android/gms/internal/cast/o6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/o6<",
            "Lcom/google/android/gms/internal/cast/i4;",
            ">;"
        }
    .end annotation
.end field

.field private zzk:Lcom/google/android/gms/internal/cast/o6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/o6<",
            "Lcom/google/android/gms/internal/cast/i4;",
            ">;"
        }
    .end annotation
.end field

.field private zzl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/l2;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/l2;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/l2;->zzb:Lcom/google/android/gms/internal/cast/l2;

    const-class v1, Lcom/google/android/gms/internal/cast/l2;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/cast/r7;->d:Lcom/google/android/gms/internal/cast/r7;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/l2;->zzj:Lcom/google/android/gms/internal/cast/o6;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/l2;->zzk:Lcom/google/android/gms/internal/cast/o6;

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/l2;->zzl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 9

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_6b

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
    sget-object p1, Lcom/google/android/gms/internal/cast/l2;->zzb:Lcom/google/android/gms/internal/cast/l2;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/k2;

    sget-object p2, Lcom/google/android/gms/internal/cast/l2;->zzb:Lcom/google/android/gms/internal/cast/l2;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/l2;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/l2;-><init>()V

    return-object p1

    :cond_24
    const/16 p1, 0xc

    new-array p1, p1, [Ljava/lang/Object;

    const-string v4, "zze"

    const/4 v5, 0x0

    aput-object v4, p1, v5

    const-string v4, "zzf"

    aput-object v4, p1, p2

    sget-object p2, Lcom/google/android/gms/internal/cast/n1;->a:Lcom/google/android/gms/internal/cast/n1;

    aput-object p2, p1, v3

    const-string p2, "zzg"

    aput-object p2, p1, v2

    const-string p2, "zzh"

    aput-object p2, p1, v1

    sget-object p2, Lcom/google/android/gms/internal/cast/f1;->b:Lcom/google/android/gms/internal/cast/f1;

    aput-object p2, p1, v0

    const-string p2, "zzi"

    const/4 v0, 0x6

    aput-object p2, p1, v0

    const-string p2, "zzj"

    const/4 v0, 0x7

    aput-object p2, p1, v0

    const/16 p2, 0x8

    const-class v0, Lcom/google/android/gms/internal/cast/i4;

    aput-object v0, p1, p2

    const-string p2, "zzk"

    const/16 v1, 0x9

    aput-object p2, p1, v1

    const/16 p2, 0xa

    aput-object v0, p1, p2

    const-string p2, "zzl"

    const/16 v0, 0xb

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/l2;->zzb:Lcom/google/android/gms/internal/cast/l2;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u0007\u0000\u0001\u0001\t\u0007\u0000\u0002\u0000\u0001\u100c\u0000\u0002\u1007\u0001\u0003\u100c\u0002\u0004\u1007\u0003\u0007\u001b\u0008\u001b\t\u1008\u0004"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_6b
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
