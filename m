Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266742;
	b=JCwWSup0hJnXU7OL0XfnN1ZEi99bGkZHEk+CoXt1OhCkwmTcPluNbScBJb0uCHOeB8b0
	 YLZLYLi1d6UEZBoqpKjMsKFOzl+3AX79JANsZ0ESp3efGIxSGp1NqVXZXEC6HCQwEJQmM
	 l+MEi2AmGmr3ILjWfssVrmHWWK+RTNrdcq0tlGLL9cWYMaEx8XpYCDk7abEUh5CwvI/RX
	 /FhY1014v5TkIWBQ3uJF7kq+n/nNEgG2A+NjLXnohveUN4pysTKvoyJVMxjD3MemY0nSP
	 NnXjo5+6J8QuBh1p0j5uSpe+1js9Ehf1NcTJ+nM14wJl/35m932HSNMbI6g4w6QWTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X5dQfVhGjv2u82tMBdGyfZbpyEmq4r3ERW/zCvFr74o=;
	b=gJ8S6KJzLp054Yty7fE6Be4T1wWkUN4wS4j31f/DNPNyNMgwg0uEiYb28iAENIeA5Hiw
	 Vxda6AyAYZtsuM7HwGYKnB11buokSjReisrWBPfNbbGfmtTaF2gcyY2M+H6SNFYQuT9fl
	 jSpZDqydwD9Ips34l6B8iLU+6QJl9EL/JLLENW4TaMkqf4/KRExRUID6nnRvQJ275IJW5
	 6D1BquTeBdf5X6X58Nm96VwNTDvA5E3j5oXrjLnZGpkVtLjgPY4QEzuFT7d3Zl6xCK5BX
	 aMfAVqw6u9MPJRbeKEtjZ+YWExqIZn3Gb6EZyYoG1CRkrfzwYPQgf5HYA+LfsbbHD4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQRVW1pE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B29606A33B
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQRVW1pE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E10F1F01566;
	Mon, 14 Dec 2026 16:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266742;
	bh=X5dQfVhGjv2u82tMBdGyfZbpyEmq4r3ERW/zCvFr74o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jQRVW1pEdNCEHgmfiYuLUlagyRJDJuQVOKwN9gHG/IOvdu8dQuIMBk24vhCdUJQ22
	 OMgFdfQ3LgetNDwRCcCN45bYzzhtbIclOfpyZLG96LKCNCJ9f586IJS2IRoldhXxk2
	 CzhmIsC4ctWXCpPsqncGgFOL4AsT0H7QsvkVDdW+KshpcBUkN3P5vLBO9qm03cz7Tc
	 HxIXSZ1QYWyOdFrFmMKb668Pg8L2600ikwvn6gQgvUE63G0f3LYYzs/8mS/y5CVqhJ
	 /uK9QQ+kM1pjma0elebQqUJkOZZGmbevEJW6RDnugu6TR+61PsYHCZ7qYFzaz9gZrf
	 ydbjhqEcg9Caw==
Message-ID: <sashiko-outbox-269042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/15] rv: Support embedded target types in
 per-object DA storage
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <23fabf92c423ed5a0ca01e205420cd25eddd70a3.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <23fabf92c423ed5a0ca01e205420cd25eddd70a3.1797263673.git.wen.yang@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:45:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rv: da_create_storage() publishes storage before copying
  embedded target
- [Medium] rv: da_get_target_by_id() returns unpinned embedded target
  after RCU unlock
- [Medium] rv: lockless TOCTOU writer race in da_fill_empty_storage()
  embedded copy
--

commit 67acc672aa5b8d2542b3f0c01eba43f72160c407
Author: Wen Yang <wen.yang@linux.dev>

rv: Support embedded target types in per-object DA storage

This commit adds DA_OBJ_EMBEDDED_TYPE for RV_MON_PER_OBJ monitors so a
monitor-owned target struct can be embedded directly in struct
da_monitor_storage and copied in when storage is populated.

> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index 4dc002b97d593..705cabc70ccb9 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h

[ ... ]

> @@ -565,7 +621,7 @@ static inline struct da_monitor *da_create_storage(da=
_id_type id,
>  	if (!mon_storage)
>  		return NULL;
> =20
> -	mon_storage->target =3D target;
> +	da_storage_set_target(mon_storage, target);
>  	return &mon_storage->rv.da_mon;
>  }

[Severity: Medium]
Can concurrent readers observe an unfilled embedded target here?

da_create_empty_storage() publishes mon_storage into da_monitor_ht via
hash_add_rcu() before returning, so da_storage_set_target() runs after
publication.  This also contradicts the commit message and the comment on
da_get_target(), which state that only manual-allocation monitors publish
unfilled storage.

CPU0                              CPU1
da_create_storage()
  da_create_empty_storage()
    hash_add_rcu(...)
                                  da_handle_start_event()
                                    da_get_monitor()  /* finds entry */
                                    da_create_storage()  /* returns da_mon =
*/
                                    da_monitor_init_hook()
                                      da_get_target()  <-- returns NULL
  da_storage_set_target()
    memcpy(...)
    smp_store_release(&filled, true)

Under DA_ALLOC_AUTO, a monitor hook that expects storage to be populated
before publication can hit a NULL pointer dereference.  Allocating
mon_storage, setting mon_storage->id, and calling da_storage_set_target()
before hash_add_rcu() (as da_create_pool_storage() does) would close this
window.

[ ... ]

> @@ -634,8 +696,14 @@ static inline struct da_monitor *da_fill_empty_stora=
ge(da_id_type id,
>  						       monitor_target target,
>  						       struct da_monitor *da_mon)
>  {
> -	if (unlikely(da_mon && !da_get_target(da_mon)))
> -		container_of(da_mon, struct da_monitor_storage, rv.da_mon)->target =3D=
 target;
> +	struct da_monitor_storage *mon_storage;
> +
> +	if (unlikely(!da_mon))
> +		return da_mon;
> +
> +	mon_storage =3D container_of(da_mon, struct da_monitor_storage, rv.da_m=
on);
> +	if (da_storage_is_empty(mon_storage))
> +		da_storage_set_target(mon_storage, target);
>  	return da_mon;
>  }

[Severity: Medium]
Can two concurrent start events race in da_storage_set_target() and corrupt
mon_storage->target?

Under DA_ALLOC_MANUAL, da_handle_start_event() calls da_fill_empty_storage()
holding only guard(rcu)().  The acquire/release on mon_storage->filled orde=
rs
one writer against readers, but does not stop a second writer from passing
da_storage_is_empty().

CPU0                              CPU1
da_fill_empty_storage()           da_fill_empty_storage()
  da_storage_is_empty() =3D=3D true
                                    da_storage_is_empty() =3D=3D true
  da_storage_set_target()
    memcpy(&target, ...)
    smp_store_release(&filled, true)
  /* hooks read/update target */
                                    da_storage_set_target()
                                      memcpy(&target, ...)  <-- data race

The lagging memcpy() can tear or overwrite mon_storage->target while CPU0
and concurrent readers are already using it.  Either atomic writer exclusion
(such as an empty -> filling -> filled cmpxchg state transition) or an
explicit caller serialization requirement is needed here.

[ ... ]

> @@ -651,7 +719,7 @@ static inline monitor_target da_get_target_by_id(da_i=
d_type id)
> =20
>  	if (unlikely(!mon_storage))
>  		return NULL;
> -	return mon_storage->target;
> +	return TARGET_PTR(mon_storage);
>  }

[Severity: Medium]
Does da_get_target_by_id() return a dangling pointer into mon_storage for
embedded targets?

Under DA_OBJ_EMBEDDED_TYPE, TARGET_PTR(mon_storage) evaluates to
&mon_storage->target, whose lifetime is tied to the RCU-managed struct
da_monitor_storage.  Because da_get_target_by_id() acquires and drops
guard(rcu)() internally, the returned pointer is unpinned on return.

CPU0                              CPU1
da_get_target_by_id()
  guard(rcu)()
  __da_get_mon_storage()
  return &mon_storage->target
  /* rcu_read_unlock() */
                                  da_destroy_storage()
                                    hash_del_rcu(&mon_storage->node)
                                    call_rcu(&mon_storage->rcu, ...)
                                  /* grace period -> kfree / mempool_free */
*target  <-- use-after-free

Without an outer RCU read-side lock, a concurrent da_destroy_storage() can
free mon_storage or return it to da_monitor_pool (where it is zeroed and
reused), leaving the caller with a use-after-free.  For embedded targets,
da_get_target_by_id() should either be disallowed, require and assert an
enclosing RCU read lock, or copy the target into a caller-supplied buffer
inside the RCU critical section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D9
