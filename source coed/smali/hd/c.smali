###### Class hd.c (hd.c)
.class public final Lhd/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;

.field public static final b:Led/z;

.field public static final c:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "STATE_REG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lhd/c;->a:Led/z;

    new-instance v0, Led/z;

    const-string v1, "STATE_COMPLETED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lhd/c;->b:Led/z;

    new-instance v0, Led/z;

    const-string v1, "STATE_CANCELLED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lhd/c;->c:Led/z;

    return-void
.end method
