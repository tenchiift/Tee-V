###### Class ze.b (ze.b)
.class public final Lze/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljb/a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljb/a;

    const-string v1, "CORE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljb/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/b;->a:Ljb/a;

    return-void
.end method
