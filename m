Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939279;
	b=ZQ4/9NlaCYAP5BOLIYY+AjlHbCzQDb+D3DX6ws/tMw2v+0ZJvw5+kHwJ8xwWMcHVcGLO
	 qU1jET4+p8nE16SrcNAyfOyZmY2a5pUdLQo1DNdk7OI5W/6eKbQsFa+PwQDY9RW3Mb8kC
	 lFVNVnc7t3EHiPsJHHFQVAbfxoCGR0s5oSkh0jWEdFSKbSJCmfW1AMwa8/8NSuDyK2kPt
	 p583OnE0SpYmCrfdHYMAqGGIIXTfnK6698ynVIRoGF3CIrGAKeApaRj7i16ojfv+cxn8h
	 IFt/Tr6Rjcx45V5nALm0mRzcmUO4Cg98WuH+LtuWFFK34WqK5pAvF7RxWi9N04Djlug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939279;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
	b=VUGLyvx918fsNG394Qz4/0xDtTaCIrdtnfFjlWvvzeyhjh5SKObZ9LW77skvxLbt2CqX
	 eLUsEyfQTapkdO9f8gqr1c9nUORLlEN3Cl8DFeTCVYde/cNlwE3nGZmhO5l5jK8KHjQAZ
	 z7sm9Lm0APs8HvvokD628hPrupThBDkM2mBrs4UvTvmrGueBFGTaSykQ7EqE3O0hjKjhU
	 A9M7PCroe9r5teCmvXdOlOxSaXa+Byfnxu3NTwLkYGP0AydFei3EVxhEeRU7nqj/hSAkt
	 vNk8lbrRnGgwa01ppuTsRzT7ypc6BzjSWrW4seFLdABfM2GasOPSynh799zJEqxsJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUgGIKF7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3FD606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cUgGIKF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797939277;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
	b=cUgGIKF7NhTyy+B6Q7Wlr5nKhRrt7j40DncMSAoVhE53Ly++VMt61BNev+SlSG7v6N5Crx
	DaazzfBejVms0qPdUVzLodXPSGyYbzfjP4ZbKPDPq9DH+8ERMFbpyoC77/xIjIszQVkqzC
	J8DIla8/KWHFfKF4KlDRM5PFFwkGTk0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-446-tPfB9wIvMS-DjRuZkCSqHg-1; Tue, 22 Dec 2026 11:34:35 +0000
X-MC-Unique: tPfB9wIvMS-DjRuZkCSqHg-1
X-Mimecast-MFC-AGG-ID: tPfB9wIvMS-DjRuZkCSqHg_1797939274
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso4080935e9.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:34:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939274; x=1798544074;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaPi0KKrgolAQ8E8E7fQr8nBf1JsyVEvJBlEtPjCpzo=;
        b=x1pEckihQMMgBZJC+ZSWjJ5O3aZUF/1B75gWlIFa9PeoZjOcOE1M+CtVcqWr9F2vUa
         ShXyYXUMXGlp7uASy1FytOq4o8Me4LTfaRyX/+Cf/fQQhdFtRg3kjH+em8rrxz0NmmwH
         NvmjzVk//Ja45Ahfu8J9+9b+rB9jId2q1LNRHkA/gAjgD4rGBOl57aGQNArUoUP/BhFh
         mZBY/oDpJ7//BEm8IhQaTWLCmmIs5NBUJyhoy/xgA82umXwcFmagmJJ3QjzGW2IpjsNg
         dRPjy3U/riPPWERSh9JkgD1mByJf96jxeu8J2OI5kXObiHzlML7AKigCqJupXxnGlAf8
         EEpQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ0rLu/w6WW06qhWD+bG70SNvj9NU9FkeAr080lYXnb7JMfL8Ec7/mIeVLz9hITC/O70K7cd4Xwc59hWZvNAfz3+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiN3VGhmT9AblQVC4wv9BdubhaXhgy4aJMglCqqjTeB+PLBUIF
	FMyltn57Pqf3WajG0xKu8Z0GlaNwuGfsuSc3KGpuExn3M8HWs53G/E0vZywA73V2RyGfvcAdk8z
	21Ae/vPy3UCXDeHPKr/RIb202FWFGj2hOgQno9hlbJOmwxeBPbKC1/4PGGv1XXGL0RlynriHf4A
	==
X-Gm-Gg: AZFdTZduiM2hXjVlG2Xm7pcpu4Tl6Pj3fFNtZHj4/3Kzyskyevdlrdnbwk+NPCKXz7T
	u6aCxP4eUQE5ug4eHRGbAkZ8llsoeRk6oYugnX6/ykSODVlrHHa4ZC/PeqEY8CESD0GHjDtTkFg
	PyapPHQdWY4lc4GSegxQ5blhH0wvdQnISzInE8x3/y4px+MyxVOHwjGSqNzv1blZ2jm2QB5QJw3
	hN5o1PyqdUw9MKlXhrMn34svzXkRZkRR4EyAaKVMcKQXcWl+aYCxTXb+vcUUw8/gbF3kb19wMXb
	IUCs1TL8CPdP0rkPPClWlUPCCV9RIk9tsP3mxHj0Lj2+RdIwhb2XPzFR3A18dzHgwEcc/5riIly
	qDzon42DqPPTfzY2BlifuosJ7UlPWNPHf4PPv5MCNFjdqu9Ru7D0UYci/5A==
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr25258825e9.32.1797939274226;
        Tue, 22 Dec 2026 03:34:34 -0800 (PST)
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr25258295e9.32.1797939273871;
        Tue, 22 Dec 2026 03:34:33 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm286684825e9.11.2026.12.22.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:34:33 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: xyangxi5@gmail.com
Cc: rostedt@goodmis.org, namcao@linutronix.de, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, "Wen
 Yang" <wen.yang@linux.dev>
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in
 da_destroy_storage()
Message-ID: <hylki-bIJBkKiQ-iyJ06okn0@redhat.com>
In-Reply-To: <20261222102227.2480342-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 11:34:32 +0000
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2CtPiwLPVtxxz2QoNeqShhjAcFkw5a3IO4B21GNRmtU_1797939274
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 22 Dec 2026 at 11:22, Yangxi Xiang wrote:

> In per-object RV monitors, da_destroy_storage() cancels the=20
> hybrid-automata
> (HA) timer via da_monitor_reset_hook() before unlinking the entry with
> hash_del_rcu() and freeing it with kfree_rcu(). Under=20
> CONFIG_PREEMPT_RCU,
> the exiting task can be preempted between da_monitor_reset_hook() and
> hash_del_rcu(), and even if reordered, concurrent tracepoint readers=20
> that
> already looked up mon_storage under RCU before hash_del_rcu() can=20
> still
> re-arm the timer via mod_timer() or hrtimer_start() after
> da_monitor_reset_hook(). As a result, kfree_rcu() can free mon_storage
> while its timer is still armed, leading to timer list corruption and
> use-after-free (reported under CONFIG_DEBUG_OBJECTS_TIMERS as):
>
>   [   10.928302] ODEBUG: free active (active state 0) object:=20
> 0000000082af4b76 object type: timer_list hint:=20
> ha_monitor_timer_callback+0x0/0x4e0
>   [   10.928426] WARNING: lib/debugobjects.c:629 at=20
> debug_print_object+0xd6/0x120
>   [   10.961700] Call Trace:
>   [   10.962269]  <IRQ>
>   [   10.963898]  debug_check_no_obj_freed+0x38f/0x3f0
>   [   10.969212]  __rcu_free_sheaf_prepare+0x160/0x250
>   [   10.972055]  rcu_free_sheaf+0x1f/0x100
>   [   10.973675]  rcu_core+0x4e7/0x1390
>

Thanks for the patch, I believe that's the same issue addressed by [1].

Also from a quick look, you seem to be doing something strange, why=20
would you call
kfree_rcu() from an rcu callback instead of serialising everything=20
together?

What you do seems to be working by chance because rcu_barrier() waits=20
for long,
there's no need to delay the reset to an RCU callback unless you do a=20
synchronous
cancel, which is what [1] does.

Or am I missing the point of your submission?

Thanks,
Gabriele

[1] -=20
https://lore.kernel.org/lkml/e55a9daee462611cc1261e067473edd0cfd175d3.17972=
63673.git.wen.yang@linux.dev

> Unlink mon_storage with hash_del_rcu() first, cancel any pending timer
> with da_monitor_reset_hook() (leaving monitoring set so a subsequent
> da_monitor_reset() will not skip cancelling a re-armed timer), and=20
> defer
> final teardown via call_rcu() to da_free_storage_rcu(). Once the RCU
> grace period elapses, no reader can look up mon_storage or re-arm the
> timer; da_free_storage_rcu() then calls da_monitor_reset() and frees
> mon_storage with kfree_rcu() so any in-flight timer callback completes
> before the memory is freed. In da_monitor_destroy(), call=20
> rcu_barrier()
> after tracepoint_synchronize_unregister() and before=20
> da_monitor_sync_hook()
> so pending da_free_storage_rcu() callbacks complete before waiting for
> in-flight timer callbacks.
>
> Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in=20
> DA/HA")
> Fixes: 74e17bd6fc8e ("rv: Ensure synchronous cleanup for HA monitors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  include/rv/da_monitor.h | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index 6fc5ef8..51241f3 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h
> @@ -543,6 +543,15 @@ static inline monitor_target=20
> da_get_target_by_id(da_id_type id)
>       return mon_storage->target;
>  }
>
> +static void da_free_storage_rcu(struct rcu_head *rcu)
> +{
> +     struct da_monitor_storage *mon_storage;
> +
> +     mon_storage =3D container_of(rcu, struct da_monitor_storage, rcu);
> +     da_monitor_reset(&mon_storage->rv.da_mon);
> +     kfree_rcu(mon_storage, rcu);
> +}
> +
>  /*
>   * da_destroy_storage - destroy the per-object storage
>   *
> @@ -562,9 +571,9 @@ static inline void da_destroy_storage(da_id_type=20
> id)
>
>       if (!mon_storage)
>               return;
> -     da_monitor_reset_hook(&mon_storage->rv.da_mon);
>       hash_del_rcu(&mon_storage->node);
> -     kfree_rcu(mon_storage, rcu);
> +     da_monitor_reset_hook(&mon_storage->rv.da_mon);
> +     call_rcu(&mon_storage->rcu, da_free_storage_rcu);
>  }
>
>  static void __da_monitor_reset_all(void (*reset)(struct da_monitor=20
> *))
> @@ -600,6 +609,7 @@ static inline void da_monitor_destroy(void)
>       int bkt;
>
>       tracepoint_synchronize_unregister();
> +     rcu_barrier();
>       da_monitor_reset_all();
>       da_monitor_sync_hook();
>       /*
> --
> 2.34.1
