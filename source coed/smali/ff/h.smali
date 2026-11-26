###### Class ff.h (ff.h)
.class public final Lff/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Lff/i;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lff/i;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "POST"

    iput-object v0, p0, Lff/h;->a:Ljava/lang/String;

    iput-object p1, p0, Lff/h;->b:Ljava/lang/String;

    iput-object p2, p0, Lff/h;->c:Lff/i;

    return-void
.end method
