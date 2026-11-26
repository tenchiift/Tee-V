###### Class h3.i (h3.i)
.class public final Lh3/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lh3/i;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lh3/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lh3/i;->a:Lh3/i;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "coil.request.NullRequestData"

    return-object v0
.end method
