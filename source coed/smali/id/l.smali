###### Class id.l (id.l)
.class public final Lid/l;
.super Ljava/lang/Object;


# static fields
.field public static final a:I

.field public static final b:Led/z;

.field public static final c:Led/z;

.field public static final d:Led/z;

.field public static final e:Led/z;

.field public static final f:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x64

    const/16 v1, 0xc

    const-string v2, "kotlinx.coroutines.semaphore.maxSpinCycles"

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v0

    sput v0, Lid/l;->a:I

    new-instance v0, Led/z;

    const-string v2, "PERMIT"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lid/l;->b:Led/z;

    new-instance v0, Led/z;

    const-string v2, "TAKEN"

    invoke-direct {v0, v2, v3}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lid/l;->c:Led/z;

    new-instance v0, Led/z;

    const-string v2, "BROKEN"

    invoke-direct {v0, v2, v3}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lid/l;->d:Led/z;

    new-instance v0, Led/z;

    const-string v2, "CANCELLED"

    invoke-direct {v0, v2, v3}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lid/l;->e:Led/z;

    const-string v0, "kotlinx.coroutines.semaphore.segmentSize"

    const/16 v2, 0x10

    invoke-static {v2, v1, v0}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v0

    sput v0, Lid/l;->f:I

    return-void
.end method
