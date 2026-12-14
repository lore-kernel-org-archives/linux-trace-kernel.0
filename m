Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267293;
	b=jmbl/sAgnF/pmSvK/N7524eUOz9fCIaptPKxX3gbHWyvkqBmjf8gqF+mYXdmvai8NMph
	 atKykSBOFjkWdg3arMH9ms3y1VMTO4XMb8W4zqC3uIuBdZU0gNgloqMtltvciQZggJGyq
	 hyxVCwz1iRwqKkU7Yc1B6IyploxGKz1PQyHL+6uBBJrfaq0ellm95K92CJHJMbNnHLMwD
	 iCzjVETWid6H8N7ZhMBBIgCgJfWf/nAjqZ+MM3nOWBDF4bpsZ33PkTkLqhIeokLbyzb54
	 w2tvr39tg7+FinRA7aNJ2HbQW+Z1KzsvtCHBY+d7VxSdrdFWcES/RHYyjtKdpSaemmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hpDeN/WOzn/1wQX5PMTE6Vs0zsPzqTuewzprz2adC8o=;
	b=eu2FTP4jLBvap3H9BTt2DQXjCjaZVLUbZq4gd4a7lkd64bawu1wCE9wkylkLOQzU2bhh
	 oTTRBEwde7U+ZZYl5M/DvrkNWAi4de0qhUO5BQz+uFkTRruiF1fM09oVyBqOE1UJ1JoTF
	 2D2OoF8Fuyqm55rlx6GvA/U22YwDaCH2LXxgBONAKxBd2/OiEwulr6u/CizvRGWy+cyz2
	 u2a86+HpSzEjQC12VWjR0hSv4hXFd5zU0rPqmm1JwhGOmke1sTL/WAnYj4l/AA4bk4tKk
	 54o1Be86Gh865gYbuyFefkJ+pjz73wC2Fo0NL8/IrxwCoPTvMv+cv8+EQv4w9LhYvpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgG0U877;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDB6606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgG0U877
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF12A1F00936;
	Mon, 14 Dec 2026 16:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267293;
	bh=hpDeN/WOzn/1wQX5PMTE6Vs0zsPzqTuewzprz2adC8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgG0U877uxJPQ2jL2tdsPzm4Ay4SsNwjgLoXUvWnEEfsveZ7ri5txQKBQ1aTd8zSV
	 YNYIlKvltji1pBPoB1NDVJdURZb71lGk/hsrXmL2KQCwrAWnAzDy95gHtnae+nCet+
	 8574QeRzC05+lcXtMFh37ga3HRGFdqeHM+jkrF6JiLimtVvYuxRhmX6t1Rg0KvC/Tz
	 b/OuUy956MRT7+n0cnDu//Gk2exVy/5qskvlgmn96gcKkrfZSEYDHyz3yaGSlfPueE
	 hCuuoqarw0LPAcPupYshUvaZ4YEVCEeNwveygdkL5TWlPvKwPCOkMuA9gA6sbEuAGb
	 WGWpd2yZ8hr9Q==
Message-ID: <sashiko-outbox-269065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/15] rv: Introduce DA_MON_ALLOCATION_STRATEGY
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <1d0ce4cc94f3af719920611cdeebcc49c7baaf66.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <1d0ce4cc94f3af719920611cdeebcc49c7baaf66.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:54:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rv: inaccurate locking and sleeping contract comments for
  DA_ALLOC_POOL
- [Low] rv: DA_ALLOC_POOL omits da_monitor_ht locking contract in API
  docs
--

commit c41c3cac9fd49038a9687b221ffe51156d00fcba
Author: Wen Yang <wen.yang@linux.dev>

rv: Introduce DA_MON_ALLOCATION_STRATEGY

This commit adds a compile-time DA_MON_ALLOCATION_STRATEGY selector
(DA_ALLOC_AUTO, DA_ALLOC_POOL, and DA_ALLOC_MANUAL) for per-object DA
monitors using a pre-allocated mempool for DA_ALLOC_POOL, and converts
nomiss from DA_SKIP_AUTO_ALLOC to DA_ALLOC_MANUAL.

> diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
> index 08a34e71ca839..4dc002b97d593 100644
> --- a/include/rv/da_monitor.h
> +++ b/include/rv/da_monitor.h
> @@ -14,7 +14,45 @@
>  #ifndef _RV_DA_MONITOR_H
>  #define _RV_DA_MONITOR_H
> =20
> +/*
> + * Allocation strategy for RV_MON_PER_OBJ monitors, selected before incl=
uding
> + * this header.  Defining DA_MON_POOL_SIZE N implies DA_ALLOC_POOL.
> + *
> + * DA_ALLOC_AUTO   - kmalloc on demand; unbounded (default).
> + * DA_ALLOC_POOL   - DA_MON_POOL_SIZE pre-allocated slots.  The start ha=
ndler
> + *                   must run in task context; other handlers only call
> + *                   da_handle_event() and never allocate.
> + * DA_ALLOC_MANUAL - caller pre-inserts storage; framework links the tar=
get.
> + */

[Severity: Low]
Should the DA_ALLOC_POOL documentation state that monitors must serialize
storage creation and destruction across all objects?

da_create_pool_storage() notes that the caller holds the monitor's
serialization lock, but monitor authors configure DA_ALLOC_POOL and call
da_handle_start_*() and da_destroy_storage() directly.

The comment on da_destroy_storage() also says lockless calls at sched_exit
are safe once creation cannot recur for that target.  That contradicts the
locking needed for hash_add_rcu() and hash_del_rcu() on da_monitor_ht,
since distinct IDs hashing to the same bucket still race.

[ ... ]

>  /*
> - * Allow the per-object monitors to run allocation manually, necessary i=
f the
> - * start condition is in a context problematic for allocation (e.g. sche=
duling).
> - * In such case, if the storage was pre-allocated without a target, set =
it now.
> + * da_prepare_storage - allocate or link per-object monitor storage.
> + * Only the first start allocates; later starts reuse the existing da_mo=
n.
> + * Runs in the RCU read-side section of da_handle_start_*(), so it must =
not
> + * sleep; DA_ALLOC_POOL and DA_ALLOC_MANUAL qualify.
>   */
> -#ifdef DA_SKIP_AUTO_ALLOC
> -#define da_prepare_storage da_fill_empty_storage
> -#else
> -#define da_prepare_storage da_create_storage
> -#endif /* DA_SKIP_AUTO_ALLOC */
> +static inline struct da_monitor *
> +da_prepare_storage(da_id_type id, monitor_target target,
> +		   struct da_monitor *da_mon)

[Severity: Low]
Are the sleeping and context requirements documented for da_prepare_storage=
()
and DA_ALLOC_POOL accurate?

da_create_pool_storage() calls mempool_alloc_preallocated(), which takes
spinlock_t pool->lock.  On CONFIG_PREEMPT_RT that lock can sleep, and
nesting it under a raw_spinlock_t (such as rq->__lock in sched_switch)
triggers lockdep warnings even on non-RT kernels.

Plain task context is therefore not enough for DA_ALLOC_POOL start
handlers: they need preemptible context with IRQs enabled and no
raw_spinlock_t held.  Meanwhile, da_prepare_storage() omits DA_ALLOC_AUTO
even though da_create_empty_storage() uses non-sleeping kmalloc_nolock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D8
