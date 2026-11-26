###### Class i4.l (i4.l)
.class public interface abstract Li4/l;
.super Ljava/lang/Object;


# static fields
.field public static final a:Li4/l$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li4/l$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Li4/l;->a:Li4/l$a;

    return-void
.end method


# virtual methods
.method public abstract c()Z
.end method

.method public abstract h(J)J
.end method

###### Class i4.l.a (i4.l$a)
.class public final Li4/l$a;
.super Ljava/lang/Object;

# interfaces
.implements Li4/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final h(J)J
    .registers 3

    const-wide/16 p1, 0x0

    return-wide p1
.end method
