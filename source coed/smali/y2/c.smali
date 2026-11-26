###### Class y2.c (y2.c)
.class public interface abstract Ly2/c;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/g$b;


# static fields
.field public static final a:Ly2/c$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ly2/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ly2/c;->a:Ly2/c$a;

    return-void
.end method

###### Class y2.c.a (y2.c$a)
.class public final Ly2/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Ly2/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final synthetic a()V
    .registers 1

    return-void
.end method

.method public final synthetic onSuccess()V
    .registers 1

    return-void
.end method
