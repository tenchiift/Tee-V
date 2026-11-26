###### Class k1.b (k1.b)
.class public final Lk1/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lk1/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lk1/b$a;->a:Lk1/b$a;

    sput-object v0, Lk1/b;->a:Lk1/b$a;

    return-void
.end method

.method public static a(Landroidx/fragment/app/c;)Lk1/b$a;
    .registers 2

    :goto_0
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Landroidx/fragment/app/c;->q()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    :cond_b
    iget-object p0, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    goto :goto_0

    :cond_e
    sget-object p0, Lk1/b;->a:Lk1/b$a;

    return-object p0
.end method

.method public static b(Lk1/e;)V
    .registers 2

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p0, p0, Lk1/e;->a:Landroidx/fragment/app/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_c
    return-void
.end method

.method public static final c(Landroidx/fragment/app/c;Ljava/lang/String;)V
    .registers 5

    new-instance v0, Lk1/a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attempting to reuse fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with previous ID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lk1/e;-><init>(Landroidx/fragment/app/c;Ljava/lang/String;)V

    invoke-static {v0}, Lk1/b;->b(Lk1/e;)V

    invoke-static {p0}, Lk1/b;->a(Landroidx/fragment/app/c;)Lk1/b$a;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

###### Class k1.b.a (k1.b$a)
.class public final Lk1/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final a:Lk1/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lk1/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lk1/b$a;->a:Lk1/b$a;

    return-void
.end method
