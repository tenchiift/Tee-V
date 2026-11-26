###### Class i7.d (i7.d)
.class public final Li7/d;
.super Lr7/c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lr7/c<",
        "Lr7/a$c$c;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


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

    new-instance v0, Li7/a1;

    invoke-direct {v0}, Lr7/a$a;-><init>()V

    new-instance v1, Lr7/a;

    const-string v2, "CastRemoteDisplay.API"

    sget-object v3, Lo7/i;->b:Lr7/a$f;

    invoke-direct {v1, v2, v0, v3}, Lr7/a;-><init>(Ljava/lang/String;Lr7/a$a;Lr7/a$f;)V

    sput-object v1, Li7/d;->j:Lr7/a;

    return-void
.end method
