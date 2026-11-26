###### Class zc.z0 (zc.z0)
.class public final Lzc/z0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;

.field public static final b:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "REMOVED_TASK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/z0;->a:Led/z;

    new-instance v0, Led/z;

    const-string v1, "CLOSED_EMPTY"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/z0;->b:Led/z;

    return-void
.end method
