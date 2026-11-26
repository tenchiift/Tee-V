###### Class ld.f (ld.f)
.class public final Lld/f;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z

.field public final c:Lkd/r;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLkd/r;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lld/f;->a:Ljava/lang/String;

    iput-boolean p2, p0, Lld/f;->b:Z

    iput-object p3, p0, Lld/f;->c:Lkd/r;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lld/f;->b:Z

    return v0
.end method

.method public final b()Lkd/r;
    .registers 2

    iget-object v0, p0, Lld/f;->c:Lkd/r;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/f;->a:Ljava/lang/String;

    return-object v0
.end method

###### Class ld.f.a (ld.f$a)
.class public final Lld/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Z

.field public c:Ljava/lang/String;

.field public d:Lkd/r;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
