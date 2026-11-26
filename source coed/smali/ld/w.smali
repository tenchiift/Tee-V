###### Class ld.w (ld.w)
.class public final Lld/w;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/m;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lld/w;->a:I

    iput p2, p0, Lld/w;->b:I

    iput-object p3, p0, Lld/w;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getHeight()I
    .registers 2

    iget v0, p0, Lld/w;->a:I

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/w;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final getWidth()I
    .registers 2

    iget v0, p0, Lld/w;->b:I

    return v0
.end method

###### Class ld.w.a (ld.w$a)
.class public final Lld/w$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:I

.field public d:I

.field public e:Ljava/lang/String;
