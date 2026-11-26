###### Class mf.b (mf.b)
.class public final Lmf/b;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lxc/g;


# instance fields
.field public final a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lxc/g;

    const-string v1, "main-([0-9]+)\\.txt"

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, Lmf/b;->b:Lxc/g;

    return-void
.end method

.method public constructor <init>(ILandroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmf/b;->a:Landroid/content/Context;

    const/4 p2, 0x1

    const/16 v0, 0x64

    invoke-static {p1, p2, v0}, Luc/j;->q(III)I

    return-void
.end method

###### Class mf.b.a (mf.b$a)
.class public final Lmf/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmf/b$a;->a:J

    iput-object p3, p0, Lmf/b$a;->b:Ljava/lang/String;

    return-void
.end method
