###### Class com.applovin.impl.communicator.a (com.applovin.impl.communicator.a)
.class public final synthetic Lcom/applovin/impl/communicator/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2

    invoke-static {p1}, Lcom/applovin/impl/communicator/MessagingServiceImpl;->e(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    return-object p1
.end method
