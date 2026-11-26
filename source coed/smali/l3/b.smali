###### Class l3.b (l3.b)
.class public final Ll3/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll3/c;


# instance fields
.field public final a:Lj3/a;

.field public final b:Lh3/h;


# direct methods
.method public constructor <init>(Lj3/a;Lh3/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll3/b;->a:Lj3/a;

    iput-object p2, p0, Ll3/b;->b:Lh3/h;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Ll3/b;->b:Lh3/h;

    instance-of v1, v0, Lh3/p;

    iget-object v2, p0, Ll3/b;->a:Lj3/a;

    if-eqz v1, :cond_10

    check-cast v0, Lh3/p;

    iget-object v0, v0, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    invoke-interface {v2, v0}, Lj3/b;->d(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_10
    instance-of v1, v0, Lh3/e;

    if-eqz v1, :cond_1c

    check-cast v0, Lh3/e;

    iget-object v0, v0, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    invoke-interface {v2, v0}, Lj3/b;->h(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_1c
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

###### Class l3.b.a (l3.b$a)
.class public final Ll3/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll3/c$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final a(Lj3/a;Lh3/h;)Ll3/c;
    .registers 4

    new-instance v0, Ll3/b;

    invoke-direct {v0, p1, p2}, Ll3/b;-><init>(Lj3/a;Lh3/h;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    instance-of p1, p1, Ll3/b$a;

    return p1
.end method

.method public final hashCode()I
    .registers 2

    const-class v0, Ll3/b$a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
