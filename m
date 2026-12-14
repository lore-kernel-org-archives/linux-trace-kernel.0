Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252493;
	b=OwlnuyEtPXQog7dgKhTwiNtzSbcruZqT8XQ5ynw80G3Wb9Elxotjwvb48ZDc3EEGt7u2
	 lWF3jGonFaYdJervQcjtszvNaEN2YDjg9ibSSLIaqZh2AC4ZNbPcN8olTMxbBygKTSHcX
	 r2thYFAY5C2ofnYUaz8XdD62bA9yI2htT5ARLLTfyMVho1mFE3CCw0OJ5foKBNpjqNuTc
	 4Vh/Bmbd3XPP9wDywguBo25T5LjrBsQfAle4DAavnT3INPEMSA4LzD8PODM/UXyfatkWn
	 B5x/grYwjh9hzYvjl1BODQjPOnzjiHxJQwQJKb7JB1aVrMxyb3quwfufd+Vm91VmwKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252493;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=///gMnZGoRO/96DVWDzLAs11D+erd6WgjF6eK/oPXLc=;
	b=yxrSPm0YowucaW79HsZ8XB47hQ3lH+OrPHjF84GakG9LiBZzndpS4s8iKZTbZfNSPzta
	 89Qd5pZpCx1ZQq8RLWPdyiMIXTSXCasPYTBxydtFI+akmZnyNYD3oXV6gaiHqWkCG0Oo9
	 FaEiGdcrnAHgK4bSpHAnAz+6p8velZ5TOpfadi5L8XP3lINNPXzRj+v34TyCLRdr8xdyQ
	 0cNh73e9FviaHfvFShLYwN32TjE4TDeJxsROnDic0NaqpQGYLUiQEkhvGNYbTa7oy4FGR
	 NpQt2XjltsEVBjPou24vO6Frye/5XsIR8im4AsalLO0UXhMlOJLLLmQnqSBV72dOsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ea7Cq56Q;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA6D606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ea7Cq56Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797252491;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=///gMnZGoRO/96DVWDzLAs11D+erd6WgjF6eK/oPXLc=;
	b=Ea7Cq56QEr/CQrelFkQ2Lm8M8sLSHYvJjb6FbKgX/aGcCRKZfkQZPgARBC/glxgNl9xteu
	83FZiSQ4lxOw0IShaRtLIwlweo+QeNXsjbbtbW4mTiUjfYJVm84afYRXoEIPvhb0cgWdyG
	2sc5oLI9gVRjANHhByQe4hCChTZT3jU=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-304-nIsT7l2jO3y7P0etZOyVDw-1; Mon, 14 Dec 2026 12:48:09 +0000
X-MC-Unique: nIsT7l2jO3y7P0etZOyVDw-1
X-Mimecast-MFC-AGG-ID: nIsT7l2jO3y7P0etZOyVDw_1797252488
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-49337a224a8so2040917f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:48:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252488; x=1797857288;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=///gMnZGoRO/96DVWDzLAs11D+erd6WgjF6eK/oPXLc=;
        b=MYZDW5zm345JPdlS/Ws1JTgZShTKSf90d86uVr0qSsFqlQmA06Yt8whlXaSOBkVaHI
         FuvnU2iWcH3uGkJOPPuoxKfROT9I9HttbGajpJS6WcJqf/67nWq9Ots8sy+k++e4zEB1
         vjqMAdVGOFD3UpaN2z0CZObprYwQdK2tdg8hdivLI+EsZxJUxKZqoHf8DANyOl5Vl9U6
         MiTiCIHZGl8t07HhURt0ls6kJFqN3z0+W1Msxb19D2J/t3NbwzdqJVoXwWH88CeLkWLX
         D/VxqVpvU6Cp4wjGfoXHTkbO1dvcScIwntf/koT5ds5FpJu7a4pwsP+ZbtTcxD5KPui8
         n9vA==
X-Forwarded-Encrypted: i=1; AL+hErF87TXYpcD05Vk2y3D+MpdSHXyuByVxKJCaKSIdOGVuABZpgH06K/wBfJFd+GcRCaARGontFHIFz7PnHnzA4o3EMw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJOwNPVAHyIX5+aPn5h84d/dVWPcog6ctKehlU7m5cH8zg/sX5
	MlQmnYYa5wSosvzCl73ZQEQ0iQe6A8Iw7i6x0+YdQjDp9AEf+xgfnPaKpjWzLMybVNHuNsI3Ruj
	ZgcRNNZaz/AN1rvavrz0pIjhfIRZhBtP5s3DztJaUUg+xJ1UB+bHIX1cy8gPOdqXpG0dIZh7apQ
	==
X-Gm-Gg: AZFdTZfKmpi0k46NmBCCngxfls6XJ7jKpdGdb5Y8I/puUCaDt9x/eWY4OgZDh3rhZaH
	jcpYulhJ4pH/pgwE+ftatyZGaWNU6LE9AFTbalikEv7rC36iqksPhxzB3GfJJIsM0XLUCD+pM3g
	Vxfs/8oUzn5uCU9eM1J8bm5X7HrE2kGCnUuM/B1M5l/Jxtdc17deYpltU3zlL+xwjsbGHSESd+w
	Yu4IqqPlM5iSagJ3BbUj6BaoollsVf1uv0zyo6lfUA4GZlKqOd2tmNN8Azm98EH8InokapgX2ox
	EIe3xb5IYdETvdHHHSKpdQHx5BlozLiB59YNSSMnwv+/hj8CWnde6Qkn7jxC/Umk35GHHgo01ZP
	TkB1Byhma5gxHocW8IAVepmbNrCzT0x5JwZ0darLewBw2Y8jFBesRS0DcAEZuwwmvbHnGVsBPT3
	qy
X-Received: by 2002:a05:6000:2888:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e4e61055e7mr13588664f8f.48.1797252488145;
        Mon, 14 Dec 2026 04:48:08 -0800 (PST)
X-Received: by 2002:a05:6000:2888:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e4e61055e7mr13588619f8f.48.1797252487632;
        Mon, 14 Dec 2026 04:48:07 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e876376e9esm856393f8f.1.2026.12.14.04.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:48:06 -0800 (PST)
Message-ID: <8e3a3f289d9a3024808a7ba049b09336f4977814.camel@redhat.com>
Subject: Re: [PATCH] rv: Synchronize per-object storage hash table and fix
 exit cleanup
From: Gabriele Monaco <gmonaco@redhat.com>
To: Hu Xinyao <huxinyao@kylinsec.com.cn>, Steven Rostedt
 <rostedt@goodmis.org>
Cc: Nam Cao <namcao@linutronix.de>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 13:48:05 +0100
In-Reply-To: <DD5EA120CBEA8D43+1796182228.53654-1-huxinyao@kylinsec.com.cn>
References: <DD5EA120CBEA8D43+1796182228.53654-1-huxinyao@kylinsec.com.cn>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EgRQYYtdH72bb0TvcfkN-O893qQMcR0UdKBPA5xT9og_1797252488
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-02 at 12:30 +0900, Hu Xinyao wrote:
> The per-object DA monitor helpers in include/rv/da_monitor.h maintain
> da_monitor_ht without writer synchronization and exhibit three lifetime
> and publication hazards in the deadline/nomiss monitor:
>=20
> 1. da_create_empty_storage() publishes mon_storage into da_monitor_ht via
> =C2=A0=C2=A0 hash_add_rcu() while __GFP_ZERO fields mon_storage->id and
> =C2=A0=C2=A0 mon_storage->target are still 0/NULL, before assigning id an=
d
> =C2=A0=C2=A0 target. Concurrent RCU readers walking the same hash bucket =
(where
> =C2=A0=C2=A0 id =3D=3D 0 aliases fair_server_id(0)) can observe the parti=
al entry and
> =C2=A0=C2=A0 dereference a NULL target.
>=20
> 2. Multiple tracepoint handlers (such as nomiss handle_sys_enter(),
> =C2=A0=C2=A0 handle_newtask(), and handle_exit()) insert into and delete =
from
> =C2=A0=C2=A0 da_monitor_ht concurrently across CPUs without mutual exclus=
ion,
> =C2=A0=C2=A0 corrupting bucket hlist pointers or inserting duplicate entr=
ies for
> =C2=A0=C2=A0 the same id.

Yeah that's an issue, thanks for the patch.

However I'm not too fond of adding a global lock over the hashmap. The real
issue is with writer contention over the same hash table buckets (those are
lists), which is fairly rare.

I'm thinking we could use rhashtable which does some locking over buckets,
although it adds some more complexity we may not want for now (e.g. a resiz=
eable
table).

> 3. In deadline.h, handle_exit() only destroys storage when
> =C2=A0=C2=A0 p->policy =3D=3D SCHED_DEADLINE. A task whose sched_setattr(=
) failed
> =C2=A0=C2=A0 after handle_sys_enter() pre-allocated storage, or that swit=
ched
> =C2=A0=C2=A0 back to a non-deadline policy before exiting, leaves mon_sto=
rage in
> =C2=A0=C2=A0 da_monitor_ht with mon_storage->target pointing to the freed
> =C2=A0=C2=A0 &p->dl inside struct task_struct, causing a use-after-free w=
hen the
> =C2=A0=C2=A0 PID is later reused or iterated. Conversely, handle_sys_ente=
r() on an
> =C2=A0=C2=A0 already-exiting target task can allocate storage after handl=
e_exit()
> =C2=A0=C2=A0 has run.

Multiple fixes to unrelated bugs should be in separate patches.

Also, I'm planning this change together with some more robust way to track
changes in scheduler (this sys_entry is rather brittle).
I will send my series some time in the next weeks.

> Serialize da_monitor_ht writers with da_monitor_ht_lock, initialize id
> and target prior to hash_add_rcu(), keep a lockless RCU lookup fast-path
> in da_destroy_storage(), defer resetting/freeing via call_rcu() (with
> rcu_barrier() in da_monitor_destroy()) so in-flight RCU readers cannot
> re-arm HA timers after teardown, clean up storage for any task
> (p->pid > 0) in handle_exit(), and skip PF_EXITING tasks in
> handle_sys_enter().
>=20
> Tested in QEMU with CONFIG_KASAN=3Dy, CONFIG_PROVE_LOCKING=3Dy,
> CONFIG_DEBUG_LIST=3Dy, rv_test_nomiss KUnit, and concurrent
> sched_setattr()/exit stress across unprivileged failures, policy
> transitions back to SCHED_OTHER, and exit races.

Good start, whenever you do something with locking, please test (also) unde=
r
PREEMPT_RT. Standard spinlocks can sleep there, in this you did well with
raw_spinlocks, though.

Thanks,
Gabriele

>=20
> Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in DA/HA")
> Fixes: b133207deb72 ("rv: Add nomiss deadline monitor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
> ---
> =C2=A0include/rv/da_monitor.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 134 +++++++++++++------
> =C2=A0kernel/trace/rv/monitors/deadline/deadline.h |=C2=A0=C2=A0 2 +-
> =C2=A0kernel/trace/rv/monitors/nomiss/nomiss.c=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0=C2=A0 3 +-
> =C2=A03 files changed, 94 insertions(+), 45 deletions(-)
>=20
> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index 6fc5ef8..5c3cc9a 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h
> @@ -22,6 +22,7 @@
> =C2=A0#include <linux/sched.h>
> =C2=A0#include <linux/slab.h>
> =C2=A0#include <linux/hashtable.h>
> +#include <linux/spinlock.h>
> =C2=A0
> =C2=A0/*
> =C2=A0 * Per-cpu variables require a unique name although static in some
> @@ -416,30 +417,77 @@ struct da_monitor_storage {
> =C2=A0#define DA_MONITOR_HT_BITS 10
> =C2=A0#endif
> =C2=A0static DEFINE_HASHTABLE(da_monitor_ht, DA_MONITOR_HT_BITS);
> +static DEFINE_RAW_SPINLOCK(da_monitor_ht_lock);
> =C2=A0
> =C2=A0/*
> - * da_create_empty_storage - pre-allocate an empty storage
> + * __da_get_mon_storage - get the monitor storage from the hash table
> =C2=A0 */
> -static inline struct da_monitor_storage *da_create_empty_storage(da_id_t=
ype
> id)
> +static inline struct da_monitor_storage *__da_get_mon_storage(da_id_type=
 id)
> =C2=A0{
> =C2=A0=09struct da_monitor_storage *mon_storage;
> =C2=A0
> +=09lockdep_assert_in_rcu_read_lock();
> +=09hash_for_each_possible_rcu(da_monitor_ht, mon_storage, node, id) {
> +=09=09if (mon_storage->id =3D=3D id)
> +=09=09=09return mon_storage;
> +=09}
> +
> +=09return NULL;
> +}
> +
> +static inline struct da_monitor_storage *
> +__da_get_mon_storage_locked(da_id_type id)
> +{
> +=09struct da_monitor_storage *mon_storage;
> +
> +=09lockdep_assert_held(&da_monitor_ht_lock);
> +=09hash_for_each_possible(da_monitor_ht, mon_storage, node, id) {
> +=09=09if (mon_storage->id =3D=3D id)
> +=09=09=09return mon_storage;
> +=09}
> +
> +=09return NULL;
> +}
> +
> +static inline struct da_monitor_storage *
> +__da_insert_storage(da_id_type id, monitor_target target)
> +{
> +=09struct da_monitor_storage *mon_storage, *existing;
> +
> =C2=A0=09mon_storage =3D kmalloc_nolock(sizeof(struct da_monitor_storage)=
,
> =C2=A0=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 __GFP_ZERO, NUMA_NO_NODE);
> =C2=A0=09if (!mon_storage)
> =C2=A0=09=09return NULL;
> =C2=A0
> -=09hash_add_rcu(da_monitor_ht, &mon_storage->node, id);
> =C2=A0=09mon_storage->id =3D id;
> +=09mon_storage->target =3D target;
> +
> +=09scoped_guard(raw_spinlock_irqsave, &da_monitor_ht_lock) {
> +=09=09existing =3D __da_get_mon_storage_locked(id);
> +=09=09if (!existing)
> +=09=09=09hash_add_rcu(da_monitor_ht, &mon_storage->node, id);
> +=09=09else if (target)
> +=09=09=09WRITE_ONCE(existing->target, target);
> +=09}
> +
> +=09if (existing) {
> +=09=09kfree_nolock(mon_storage);
> +=09=09return existing;
> +=09}
> +
> =C2=A0=09return mon_storage;
> =C2=A0}
> =C2=A0
> +/*
> + * da_create_empty_storage - pre-allocate an empty storage
> + */
> +static inline struct da_monitor_storage *da_create_empty_storage(da_id_t=
ype
> id)
> +{
> +=09return __da_insert_storage(id, NULL);
> +}
> +
> =C2=A0/*
> =C2=A0 * da_create_storage - create the per-object storage
> - *
> - * The caller is responsible to synchronise writers, either with locks o=
r
> - * implicitly. For instance, if da_create_storage is only called from a
> single
> - * event for target (e.g. sched_switch), it's safe to call this without
> locks.
> =C2=A0 */
> =C2=A0static inline struct da_monitor *da_create_storage(da_id_type id,
> =C2=A0=09=09=09=09=09=09=C2=A0=C2=A0 monitor_target target,
> @@ -450,28 +498,8 @@ static inline struct da_monitor
> *da_create_storage(da_id_type id,
> =C2=A0=09if (da_mon)
> =C2=A0=09=09return da_mon;
> =C2=A0
> -=09mon_storage =3D da_create_empty_storage(id);
> -=09if (!mon_storage)
> -=09=09return NULL;
> -
> -=09mon_storage->target =3D target;
> -=09return &mon_storage->rv.da_mon;
> -}
> -
> -/*
> - * __da_get_mon_storage - get the monitor storage from the hash table
> - */
> -static inline struct da_monitor_storage *__da_get_mon_storage(da_id_type=
 id)
> -{
> -=09struct da_monitor_storage *mon_storage;
> -
> -=09lockdep_assert_in_rcu_read_lock();
> -=09hash_for_each_possible_rcu(da_monitor_ht, mon_storage, node, id) {
> -=09=09if (mon_storage->id =3D=3D id)
> -=09=09=09return mon_storage;
> -=09}
> -
> -=09return NULL;
> +=09mon_storage =3D __da_insert_storage(id, target);
> +=09return mon_storage ? &mon_storage->rv.da_mon : NULL;
> =C2=A0}
> =C2=A0
> =C2=A0/*
> @@ -490,7 +518,8 @@ static struct da_monitor *da_get_monitor(da_id_type i=
d,
> monitor_target target)
> =C2=A0 */
> =C2=A0static inline monitor_target da_get_target(struct da_monitor *da_mo=
n)
> =C2=A0{
> -=09return container_of(da_mon, struct da_monitor_storage, rv.da_mon)-
> >target;
> +=09return READ_ONCE(container_of(da_mon, struct da_monitor_storage,
> +=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rv.da_mon)->target);
> =C2=A0}
> =C2=A0
> =C2=A0/*
> @@ -523,8 +552,13 @@ static inline struct da_monitor
> *da_fill_empty_storage(da_id_type id,
> =C2=A0=09=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 monitor_targ=
et target,
> =C2=A0=09=09=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct da_mo=
nitor
> *da_mon)
> =C2=A0{
> -=09if (unlikely(da_mon && !da_get_target(da_mon)))
> -=09=09container_of(da_mon, struct da_monitor_storage, rv.da_mon)-
> >target =3D target;
> +=09struct da_monitor_storage *mon_storage;
> +
> +=09if (unlikely(da_mon && !da_get_target(da_mon))) {
> +=09=09mon_storage =3D container_of(da_mon, struct da_monitor_storage,
> +=09=09=09=09=09=C2=A0=C2=A0 rv.da_mon);
> +=09=09WRITE_ONCE(mon_storage->target, target);
> +=09}
> =C2=A0=09return da_mon;
> =C2=A0}
> =C2=A0
> @@ -540,31 +574,43 @@ static inline monitor_target
> da_get_target_by_id(da_id_type id)
> =C2=A0
> =C2=A0=09if (unlikely(!mon_storage))
> =C2=A0=09=09return NULL;
> -=09return mon_storage->target;
> +=09return READ_ONCE(mon_storage->target);
> +}
> +
> +static void __maybe_unused da_destroy_storage_rcu(struct rcu_head *rcu)
> +{
> +=09struct da_monitor_storage *mon_storage =3D
> +=09=09container_of(rcu, struct da_monitor_storage, rcu);
> +
> +=09da_monitor_reset(&mon_storage->rv.da_mon);
> +=09kfree_rcu(mon_storage, rcu);
> =C2=A0}
> =C2=A0
> =C2=A0/*
> =C2=A0 * da_destroy_storage - destroy the per-object storage
> =C2=A0 *
> - * The caller is responsible to synchronise writers, either with locks o=
r
> - * implicitly. For instance, if da_destroy_storage is called at sched_ex=
it
> and
> - * da_create_storage can never occur after that, it's safe to call this
> without
> - * locks.
> =C2=A0 * This function includes an RCU read-side critical section to sync=
hronise
> - * against da_monitor_destroy().
> + * against da_monitor_destroy(), and defers resetting/freeing until afte=
r RCU
> + * grace periods so in-flight readers cannot re-arm HA timers after tear=
down.
> =C2=A0 */
> =C2=A0static inline void da_destroy_storage(da_id_type id)
> =C2=A0{
> -=09struct da_monitor_storage *mon_storage;
> +=09struct da_monitor_storage *mon_storage =3D NULL;
> =C2=A0
> =C2=A0=09guard(rcu)();
> -=09mon_storage =3D __da_get_mon_storage(id);
> +=09if (!__da_get_mon_storage(id))
> +=09=09return;
> +
> +=09scoped_guard(raw_spinlock_irqsave, &da_monitor_ht_lock) {
> +=09=09mon_storage =3D __da_get_mon_storage_locked(id);
> +=09=09if (mon_storage)
> +=09=09=09hash_del_rcu(&mon_storage->node);
> +=09}
> =C2=A0
> =C2=A0=09if (!mon_storage)
> =C2=A0=09=09return;
> -=09da_monitor_reset_hook(&mon_storage->rv.da_mon);
> -=09hash_del_rcu(&mon_storage->node);
> -=09kfree_rcu(mon_storage, rcu);
> +
> +=09call_rcu(&mon_storage->rcu, da_destroy_storage_rcu);
> =C2=A0}
> =C2=A0
> =C2=A0static void __da_monitor_reset_all(void (*reset)(struct da_monitor =
*))
> @@ -589,6 +635,7 @@ static inline void da_monitor_reset_state_all(void)
> =C2=A0
> =C2=A0static inline int da_monitor_init(void)
> =C2=A0{
> +=09raw_spin_lock_init(&da_monitor_ht_lock);
> =C2=A0=09hash_init(da_monitor_ht);
> =C2=A0=09return 0;
> =C2=A0}
> @@ -600,6 +647,7 @@ static inline void da_monitor_destroy(void)
> =C2=A0=09int bkt;
> =C2=A0
> =C2=A0=09tracepoint_synchronize_unregister();
> +=09rcu_barrier();
> =C2=A0=09da_monitor_reset_all();
> =C2=A0=09da_monitor_sync_hook();
> =C2=A0=09/*
> diff --git a/kernel/trace/rv/monitors/deadline/deadline.h
> b/kernel/trace/rv/monitors/deadline/deadline.h
> index 78fca87..d7609f2 100644
> --- a/kernel/trace/rv/monitors/deadline/deadline.h
> +++ b/kernel/trace/rv/monitors/deadline/deadline.h
> @@ -196,7 +196,7 @@ static void __maybe_unused handle_newtask(void *data,
> struct task_struct *task,
> =C2=A0
> =C2=A0static void __maybe_unused handle_exit(void *data, struct task_stru=
ct *p,
> bool group_dead)
> =C2=A0{
> -=09if (p->policy =3D=3D SCHED_DEADLINE)
> +=09if (p->pid > 0)
> =C2=A0=09=09da_destroy_storage(get_entity_id(&p->dl, DL_TASK, DL_TASK));
> =C2=A0}
> =C2=A0
> diff --git a/kernel/trace/rv/monitors/nomiss/nomiss.c
> b/kernel/trace/rv/monitors/nomiss/nomiss.c
> index 6e47d37..248cc14 100644
> --- a/kernel/trace/rv/monitors/nomiss/nomiss.c
> +++ b/kernel/trace/rv/monitors/nomiss/nomiss.c
> @@ -194,7 +194,8 @@ static void handle_sys_enter(void *data, struct pt_re=
gs
> *regs, long id)
> =C2=A0=09=09return;
> =C2=A0=09guard(rcu)();
> =C2=A0=09p =3D pid ? find_task_by_vpid(pid) : current;
> -=09if (unlikely(!p) || new_policy =3D=3D p->policy)
> +=09if (unlikely(!p) || (READ_ONCE(p->flags) & PF_EXITING) ||
> +=09=C2=A0=C2=A0=C2=A0 new_policy =3D=3D p->policy)
> =C2=A0=09=09return;
> =C2=A0
> =C2=A0=09if (p->policy =3D=3D SCHED_DEADLINE)
