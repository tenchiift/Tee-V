###### Class j4.d (j4.d)
.class public abstract Lj4/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Li4/m;

.field public b:J


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj4/d;->a:Li4/m;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lj4/d;->b:J

    return-void
.end method

###### Class j4.d.a (j4.d$a)
.class public final Lj4/d$a;
.super Lc4/b0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
