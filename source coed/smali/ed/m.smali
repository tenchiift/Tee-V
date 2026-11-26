###### Class ed.m (ed.m)
.class public final Led/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "CONDITION_FALSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Led/m;->a:Led/z;

    return-void
.end method
