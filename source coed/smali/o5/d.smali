###### Class o5.d (o5.d)
.class public abstract Lo5/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ll5/w;


# direct methods
.method public constructor <init>(Ll5/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo5/d;->a:Ll5/w;

    return-void
.end method

###### Class o5.d.a (o5.d$a)
.class public final Lo5/d$a;
.super Lc5/c1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    return-void
.end method
