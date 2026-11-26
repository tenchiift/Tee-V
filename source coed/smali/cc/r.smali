###### Class cc.r (cc.r)
.class public final Lcc/r;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/r;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcc/r;

    invoke-direct {v0}, Lcc/r;-><init>()V

    sput-object v0, Lcc/r;->a:Lcc/r;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "kotlin.Unit"

    return-object v0
.end method
