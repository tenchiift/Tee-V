###### Class cd.t0 (cd.t0)
.class public final Lcd/t0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;

.field public static final b:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lcd/t0;->a:Led/z;

    new-instance v0, Led/z;

    const-string v1, "PENDING"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lcd/t0;->b:Led/z;

    return-void
.end method

.method public static final a(Ljava/lang/Object;)Lcd/s0;
    .registers 2

    new-instance v0, Lcd/s0;

    if-nez p0, :cond_6

    sget-object p0, Ldd/m;->a:Led/z;

    :cond_6
    invoke-direct {v0, p0}, Lcd/s0;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
