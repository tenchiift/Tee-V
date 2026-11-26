###### Class dd.m (dd.m)
.class public final Ldd/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;

.field public static final b:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "NULL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Ldd/m;->a:Led/z;

    new-instance v0, Led/z;

    const-string v1, "UNINITIALIZED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Ldd/m;->b:Led/z;

    return-void
.end method
