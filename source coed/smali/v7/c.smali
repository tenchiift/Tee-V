###### Class v7.c (v7.c)
.class public final Lv7/c;
.super Lr7/c;


# static fields
.field public static final j:Lr7/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a<",
            "Lt7/i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lr7/a$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lv7/b;

    invoke-direct {v1}, Lr7/a$a;-><init>()V

    new-instance v2, Lr7/a;

    const-string v3, "ClientTelemetry.API"

    invoke-direct {v2, v3, v1, v0}, Lr7/a;-><init>(Ljava/lang/String;Lr7/a$a;Lr7/a$f;)V

    sput-object v2, Lv7/c;->j:Lr7/a;

    return-void
.end method
