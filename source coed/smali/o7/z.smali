###### Class o7.z (o7.z)
.class public final Lo7/z;
.super Lr7/c;


# static fields
.field public static final j:Lr7/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a<",
            "Lr7/a$c$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lr7/a$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lo7/v;

    invoke-direct {v1}, Lr7/a$a;-><init>()V

    new-instance v2, Lr7/a;

    const-string v3, "CastApi.API"

    invoke-direct {v2, v3, v1, v0}, Lr7/a;-><init>(Ljava/lang/String;Lr7/a$a;Lr7/a$f;)V

    sput-object v2, Lo7/z;->j:Lr7/a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    sget-object v0, Lr7/a$c;->a:Lr7/a$c$c;

    sget-object v1, Lr7/c$a;->c:Lr7/c$a;

    sget-object v2, Lo7/z;->j:Lr7/a;

    invoke-direct {p0, p1, v2, v0, v1}, Lr7/c;-><init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V

    return-void
.end method
