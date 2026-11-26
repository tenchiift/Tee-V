###### Class j7.h0 (j7.h0)
.class public final Lj7/h0;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lo7/b;


# instance fields
.field public final a:Lj7/m;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "DiscoveryManager"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj7/h0;->b:Lo7/b;

    return-void
.end method

.method public constructor <init>(Lj7/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj7/h0;->a:Lj7/m;

    return-void
.end method
