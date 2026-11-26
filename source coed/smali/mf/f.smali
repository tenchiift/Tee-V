###### Class mf.f (mf.f)
.class public final Lmf/f;
.super Ljava/lang/Object;

# interfaces
.implements Lze/l;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:I


# direct methods
.method public constructor <init>(Lmf/f$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lmf/q;->a()Z

    move-result p1

    iput-boolean p1, p0, Lmf/f;->a:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lmf/f;->b:Z

    const/16 p1, 0xa

    iput p1, p0, Lmf/f;->c:I

    return-void
.end method


# virtual methods
.method public final a()Ljb/a;
    .registers 2

    sget-object v0, Lmf/j;->a:Ljb/a;

    return-object v0
.end method

###### Class mf.f.a (mf.f$a)
.class public final Lmf/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
