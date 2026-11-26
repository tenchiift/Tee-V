###### Class ed.a (ed.a)
.class public final Led/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "NO_DECISION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Led/a;->a:Led/z;

    return-void
.end method
