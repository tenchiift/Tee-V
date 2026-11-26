###### Class r0.c (r0.c)
.class public final Lr0/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lr0/c$d;

.field public static final b:Lr0/c$d;

.field public static final c:Lr0/c$d;

.field public static final d:Lr0/c$d;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lr0/c$d;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lr0/c$d;-><init>(Lr0/c$a;Z)V

    sput-object v0, Lr0/c;->a:Lr0/c$d;

    new-instance v0, Lr0/c$d;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lr0/c$d;-><init>(Lr0/c$a;Z)V

    sput-object v0, Lr0/c;->b:Lr0/c$d;

    new-instance v0, Lr0/c$d;

    sget-object v1, Lr0/c$a;->a:Lr0/c$a;

    invoke-direct {v0, v1, v2}, Lr0/c$d;-><init>(Lr0/c$a;Z)V

    sput-object v0, Lr0/c;->c:Lr0/c$d;

    new-instance v0, Lr0/c$d;

    invoke-direct {v0, v1, v3}, Lr0/c$d;-><init>(Lr0/c$a;Z)V

    sput-object v0, Lr0/c;->d:Lr0/c$d;

    return-void
.end method

###### Class r0.c.a (r0.c$a)
.class public final Lr0/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr0/c$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Lr0/c$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr0/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr0/c$a;->a:Lr0/c$a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/CharSequence;I)I
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x2

    :goto_4
    if-ge v2, p2, :cond_24

    if-ne v3, v1, :cond_24

    invoke-interface {p1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v3

    sget-object v4, Lr0/c;->a:Lr0/c$d;

    const/4 v4, 0x1

    if-eqz v3, :cond_20

    if-eq v3, v4, :cond_1e

    if-eq v3, v1, :cond_1e

    packed-switch v3, :pswitch_data_26

    const/4 v3, 0x2

    goto :goto_21

    :cond_1e
    :pswitch_1e
    const/4 v3, 0x0

    goto :goto_21

    :cond_20
    :pswitch_20
    const/4 v3, 0x1

    :goto_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_24
    return v3

    nop

    :pswitch_data_26
    .packed-switch 0xe
        :pswitch_20
        :pswitch_20
        :pswitch_1e
        :pswitch_1e
    .end packed-switch
.end method

###### Class r0.c.b (r0.c$b)
.class public interface abstract Lr0/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/CharSequence;I)I
.end method

###### Class r0.c.AbstractC0323c (r0.c$c)
.class public abstract Lr0/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# instance fields
.field public final a:Lr0/c$b;


# direct methods
.method public constructor <init>(Lr0/c$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr0/c$c;->a:Lr0/c$b;

    return-void
.end method


# virtual methods
.method public abstract a()Z
.end method

.method public final b(Ljava/lang/CharSequence;I)Z
    .registers 4

    if-eqz p1, :cond_25

    if-ltz p2, :cond_25

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sub-int/2addr v0, p2

    if-ltz v0, :cond_25

    iget-object v0, p0, Lr0/c$c;->a:Lr0/c$b;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lr0/c$c;->a()Z

    move-result p1

    return p1

    :cond_14
    invoke-interface {v0, p1, p2}, Lr0/c$b;->a(Ljava/lang/CharSequence;I)I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_24

    if-eq p1, p2, :cond_22

    invoke-virtual {p0}, Lr0/c$c;->a()Z

    move-result p1

    return p1

    :cond_22
    const/4 p1, 0x0

    return p1

    :cond_24
    return p2

    :cond_25
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

###### Class r0.c.d (r0.c$d)
.class public final Lr0/c$d;
.super Lr0/c$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final b:Z


# direct methods
.method public constructor <init>(Lr0/c$a;Z)V
    .registers 3

    invoke-direct {p0, p1}, Lr0/c$c;-><init>(Lr0/c$b;)V

    iput-boolean p2, p0, Lr0/c$d;->b:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lr0/c$d;->b:Z

    return v0
.end method
