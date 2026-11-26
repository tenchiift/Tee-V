###### Class he.a (he.a)
.class public abstract Lhe/a;
.super Ljava/lang/Object;

# interfaces
.implements Lhe/d;


# static fields
.field public static final c:Ljava/util/logging/Logger;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lhe/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lhe/a;->c:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhe/a;->a:Ljava/lang/String;

    iput p2, p0, Lhe/a;->b:I

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lhe/d;

    iget v0, p0, Lhe/a;->b:I

    invoke-interface {p1}, Lhe/d;->getPriority()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lhe/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final getPriority()I
    .registers 2

    iget v0, p0, Lhe/a;->b:I

    return v0
.end method
