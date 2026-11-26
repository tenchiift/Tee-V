###### Class com.google.android.gms.internal.cast.p2 (com.google.android.gms.internal.cast.p2)
.class public final Lcom/google/android/gms/internal/cast/p2;
.super Lcom/google/android/gms/internal/cast/i6;

# interfaces
.implements Lcom/google/android/gms/internal/cast/j7;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/cast/p2;


# instance fields
.field private zze:I

.field private zzf:Lcom/google/android/gms/internal/cast/f3;

.field private zzg:Z

.field private zzh:J

.field private zzi:I

.field private zzj:I

.field private zzk:I

.field private zzl:I

.field private zzm:I

.field private zzn:Lcom/google/android/gms/internal/cast/m4;

.field private zzo:I

.field private zzp:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/p2;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/p2;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    const-class v1, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/cast/i6;->d(Ljava/lang/Class;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/i6;-><init>()V

    return-void
.end method

.method public static i()Lcom/google/android/gms/internal/cast/o2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/i6;->f()Lcom/google/android/gms/internal/cast/g6;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/o2;

    return-object v0
.end method

.method public static j(Lcom/google/android/gms/internal/cast/p2;)Lcom/google/android/gms/internal/cast/o2;
    .registers 2

    sget-object v0, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/i6;->f()Lcom/google/android/gms/internal/cast/g6;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/cast/g6;->c(Lcom/google/android/gms/internal/cast/i6;)V

    check-cast v0, Lcom/google/android/gms/internal/cast/o2;

    return-object v0
.end method

.method public static synthetic k()Lcom/google/android/gms/internal/cast/p2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    return-object v0
.end method

.method public static l()Lcom/google/android/gms/internal/cast/p2;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    return-object v0
.end method

.method public static synthetic o(Lcom/google/android/gms/internal/cast/p2;Lcom/google/android/gms/internal/cast/f3;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/p2;->zzf:Lcom/google/android/gms/internal/cast/f3;

    iget p1, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    return-void
.end method

.method public static synthetic p(Lcom/google/android/gms/internal/cast/p2;Z)V
    .registers 3

    iget v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    iput-boolean p1, p0, Lcom/google/android/gms/internal/cast/p2;->zzg:Z

    return-void
.end method

.method public static synthetic q(Lcom/google/android/gms/internal/cast/p2;J)V
    .registers 4

    iget v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    iput-wide p1, p0, Lcom/google/android/gms/internal/cast/p2;->zzh:J

    return-void
.end method

.method public static synthetic r(Lcom/google/android/gms/internal/cast/p2;I)V
    .registers 3

    iget v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    iput p1, p0, Lcom/google/android/gms/internal/cast/p2;->zzl:I

    return-void
.end method

.method public static synthetic s(Lcom/google/android/gms/internal/cast/p2;I)V
    .registers 3

    iget v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    iput p1, p0, Lcom/google/android/gms/internal/cast/p2;->zzm:I

    return-void
.end method

.method public static synthetic t(Lcom/google/android/gms/internal/cast/p2;I)V
    .registers 3

    iget v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Lcom/google/android/gms/internal/cast/p2;->zze:I

    iput p1, p0, Lcom/google/android/gms/internal/cast/p2;->zzp:I

    return-void
.end method


# virtual methods
.method public final e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;
    .registers 9

    add-int/lit8 p1, p1, -0x1

    const/4 p2, 0x1

    if-eqz p1, :cond_7f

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
    sget-object p1, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    return-object p1

    :cond_16
    new-instance p1, Lcom/google/android/gms/internal/cast/o2;

    sget-object p2, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/cast/g6;-><init>(Lcom/google/android/gms/internal/cast/i6;)V

    return-object p1

    :cond_1e
    new-instance p1, Lcom/google/android/gms/internal/cast/p2;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/p2;-><init>()V

    return-object p1

    :cond_24
    const/16 p1, 0xf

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

    const-string p2, "zzi"

    aput-object p2, p1, v1

    const-string p2, "zzj"

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/p1;->a:Lcom/google/android/gms/internal/cast/p1;

    const/4 v0, 0x6

    aput-object p2, p1, v0

    const-string p2, "zzk"

    const/4 v0, 0x7

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/o1;->a:Lcom/google/android/gms/internal/cast/o1;

    const/16 v0, 0x8

    aput-object p2, p1, v0

    const-string p2, "zzl"

    const/16 v0, 0x9

    aput-object p2, p1, v0

    const-string p2, "zzm"

    const/16 v0, 0xa

    aput-object p2, p1, v0

    const-string p2, "zzn"

    const/16 v0, 0xb

    aput-object p2, p1, v0

    const-string p2, "zzo"

    const/16 v0, 0xc

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/g1;->b:Lcom/google/android/gms/internal/cast/g1;

    const/16 v0, 0xd

    aput-object p2, p1, v0

    const-string p2, "zzp"

    const/16 v0, 0xe

    aput-object p2, p1, v0

    sget-object p2, Lcom/google/android/gms/internal/cast/p2;->zzb:Lcom/google/android/gms/internal/cast/p2;

    new-instance v0, Lcom/google/android/gms/internal/cast/s7;

    const-string v1, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u1007\u0001\u0003\u1005\u0002\u0004\u1006\u0003\u0005\u100c\u0004\u0006\u100c\u0005\u0007\u1004\u0006\u0008\u1004\u0007\t\u1009\u0008\n\u100c\t\u000b\u1004\n"

    invoke-direct {v0, p2, v1, p1}, Lcom/google/android/gms/internal/cast/s7;-><init>(Lcom/google/android/gms/internal/cast/i7;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_7f
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
