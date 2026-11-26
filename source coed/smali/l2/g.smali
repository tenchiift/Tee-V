###### Class l2.g (l2.g)
.class public final Ll2/g;
.super Ljava/lang/Object;

# interfaces
.implements Lz1/b$c;


# instance fields
.field public final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2/g;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(Lz1/b$b;)Lz1/b;
    .registers 6

    iget-object v0, p1, Lz1/b$b;->b:Ljava/lang/String;

    iget-object p1, p1, Lz1/b$b;->c:Lz1/b$a;

    if-eqz p1, :cond_34

    iget-object v1, p0, Ll2/g;->a:Landroid/content/Context;

    if-eqz v1, :cond_2c

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_24

    new-instance v2, Lz1/b$b;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v0, p1, v3}, Lz1/b$b;-><init>(Landroid/content/Context;Ljava/lang/String;Lz1/b$a;Z)V

    new-instance p1, La2/b;

    iget-object v0, v2, Lz1/b$b;->c:Lz1/b$a;

    iget-boolean v1, v2, Lz1/b$b;->d:Z

    iget-object v3, v2, Lz1/b$b;->a:Landroid/content/Context;

    iget-object v2, v2, Lz1/b$b;->b:Ljava/lang/String;

    invoke-direct {p1, v3, v2, v0, v1}, La2/b;-><init>(Landroid/content/Context;Ljava/lang/String;Lz1/b$a;Z)V

    return-object p1

    :cond_24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Must set a non-null database name to a configuration that uses the no backup directory."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Must set a non-null context to create the configuration."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_34
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Must set a callback to create the configuration."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
