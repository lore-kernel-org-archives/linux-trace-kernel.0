Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348865;
	b=rwcscVnpmeGmVAKfwzWOFyqAVlZFkYrdlsdbK2qyxwRZeD3y5y5EJ+uTRoOYoDXtHNUs
	 2dTrioh9AciyjfTx8GutG3h8jHojCwyJqVtsrbRoNBJXhreWzfRiTO+ROzkNdz9XWo85T
	 uzM7Ail4jwXaec5fKDYgnYQA1HPAxTwYxGOz7U9nljr6Zjq5RNx4HRGQcWpLQiUqDC1d0
	 j1gU9cXzAs1O42OLcqJspRVEXk4V10RTdP+8wyhLfInL943AooagH6xvUKx09Ezze+KCV
	 58eik8d/Mtr2R5cWUYUAsxvRWR0jQt+ZArBS9tM8vgIsSC1/EnPNVbdaoLZ2PlX2FeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d9OuvFsvi1r37wjHxsf0XvRg8gymrltGtieG3t3MVhE=;
	b=tcpEcWmV0o0IbhPZ9mLnQHiyt2h+x3DCu+cgmvqCzDurDxGSnsq9emN3PSxZFCv9bGK9
	 j+nBZdi45rnGf7TSHU/158NM3A/OPANONVWYoMU3qZ8xNd9BXxdK8QOe+cQlfO1Ffa7fW
	 zyqLiGpkodmRjyOG3xC2mPtF/odBQWwp7DIcn/vLj9RfVfjT+so1m00dE23jxsoczafrB
	 YrkrcPIDYgkHk/Prk8FFfyfPH9QbQgv8WkmczsZE171LwH+T14wYGL/cI2xsIHCi+76Go
	 DEqIcOVZWSWLUvfEzlA3KAWUNcRtM1q0VI9w58xvHZ3aAOGvI2CO5RWguHCHvaCz34g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWwZLqAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC18B606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWwZLqAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29981F01564;
	Tue, 15 Dec 2026 15:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348864;
	bh=d9OuvFsvi1r37wjHxsf0XvRg8gymrltGtieG3t3MVhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWwZLqAeL01CPYgI4wL51KAb0uKvqt1zAsVceXIvImR4dZuOr62mSk8K792uj65hZ
	 LVqUq4+opGOHw9SstDjNr7gpGNsc69F6z81aRhD+LdOZINQDKrH5jZes3Q/os8U/Pa
	 We1FbWr0cNPWLLTH0kv2z0Oj8jdzmhIcCKzVPtxzhiDL83eCGmGhzkSdGu/OT97kef
	 fa30uSghQ5s0BblKTcfRmwUMrbc6ly41uEcw44MdUqwO4bbXb8L1DchktsTGdXBMRI
	 m7sWrXALsuNnPkKDyRDN/Zaw4ziKHSxt1l2Rdpo2laqfU2w1co9wHhoiMb9GLQ/zIo
	 71mDmDv3cRikQ==
Message-ID: <sashiko-outbox-270974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/5] static_call: Add static_call_batch API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v1-2-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
 <20261215-tracepoint-batch-v1-2-ba652060c3f6@gmail.com>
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
Date: Tue, 15 Dec 2026 15:34:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] static_call: unsynchronized text_poke_array sharing with
  jump_label_batch
- [High] static_call: mid-key flush evicts key in __static_call_update()
--

commit dcec78c9c8fc76d51227a5e52cbf32dfcdd04d03
Author: Jim Cromie <jim.cromie@gmail.com>

static_call: Add static_call_batch API

This commit adds static_call_batch_begin/end() and a static_call_batch
lock guard so inline static_call updates and module initialization can
coalesce text pokes into a single apply step.  It also tracks queued keys
in static_call_queue[] to flush before revisiting a key within the same
batch.

> diff --git a/kernel/static_call_inline.c b/kernel/static_call_inline.c
> index 2b6a0d99cdbec..7e47d7d3b611e 100644
> --- a/kernel/static_call_inline.c
> +++ b/kernel/static_call_inline.c

[ ... ]

> @@ -41,6 +42,98 @@ static void static_call_unlock(void)
>  	mutex_unlock(&static_call_mutex);
>  }

[ ... ]

> +static void static_call_transform_queue(void *site, void *tramp, void *f=
unc, bool tail)
> +{
> +	if (!arch_static_call_transform_queue(site, tramp, func, tail)) {
> +		/*
> +		 * Queue is full: Apply the current queue and try again.
> +		 */
> +		static_call_pokes_queued =3D true;
> +		__static_call_finish();
> +		WARN_ON_ONCE(!arch_static_call_transform_queue(site, tramp, func, tail=
));
> +	}
> +	static_call_pokes_queued =3D true;
> +}
> +#endif
> +
> +static struct task_struct *batch_owner;
> +static unsigned int batch_depth;
> +
> +void static_call_batch_begin(void)
> +{
> +	if (READ_ONCE(batch_owner) =3D=3D current) {
> +		lockdep_assert_cpus_held();
> +		lockdep_assert_held(&static_call_mutex);
> +		batch_depth++;
> +		return;
> +	}
> +
> +	cpus_read_lock();
> +	static_call_lock();
> +	batch_depth =3D 1;
> +	WRITE_ONCE(batch_owner, current);
> +}

[Severity: High]
Can static_call_batch race with jump_label on the global text_poke_array?

On x86, static_call and jump_label share the global 256-entry
text_poke_array and release text_mutex after each queue or apply call.

static_call_batch_begin() holds static_call_mutex while
__jump_label_update() holds jump_label_mutex under shared cpus_read_lock(),
so nothing serializes the two subsystems across a batch:

CPU0                                CPU1
static_call_batch_begin()
  cpus_read_lock()
  mutex_lock(&static_call_mutex)
                                    cpus_read_lock()
                                    mutex_lock(&jump_label_mutex)
static_call_transform_queue()
  arch_static_call_transform_queue()
    /* text_poke_array full */
  __static_call_finish()
    mutex_lock(&text_mutex)
    smp_text_poke_batch_finish()
    mutex_unlock(&text_mutex)
                                    __jump_label_update()
                                      /* fills text_poke_array */
  arch_static_call_transform_queue()
    /* returns false */             <-- WARN_ON_ONCE, poke dropped

When the single retry fails, the text patch for that trampoline or
callsite is permanently dropped, leaving it calling a stale target.  In
the symmetric case, static_call_batch refilling text_poke_array during
__jump_label_update()'s flush-and-retry window hits BUG_ON() and panics.

Leaving pokes queued with text_mutex unlocked also allows concurrent
jump_label, ftrace, kprobes, or BPF patching to prematurely flush an
in-progress batch.  Serializing ownership of text_poke_array across the
batch lifecycle, or using separate poke buffers, would avoid this race.

[ ... ]

> @@ -136,22 +229,24 @@ void __static_call_update(struct static_call_key *k=
ey, void *tramp, void *func)
>  	struct static_call_site *site, *stop;
>  	struct static_call_mod *site_mod, first;
> =20
> -	cpus_read_lock();
> -	static_call_lock();
> +	guard(static_call_batch)();
> =20
>  	if (key->func =3D=3D func)
> -		goto done;
> +		return;
> +
> +	static_call_flush_key(key);
> +	static_call_queue_key(key);
> =20
>  	key->func =3D func;
> =20
> -	arch_static_call_transform(NULL, tramp, func, false);
> +	static_call_transform_queue(NULL, tramp, func, false);
> =20
>  	/*
>  	 * If uninitialized, we'll not update the callsites, but they still
>  	 * point to the trampoline and we just patched that.
>  	 */
>  	if (WARN_ON_ONCE(!static_call_initialized))
> -		goto done;
> +		return;

[Severity: High]
Can a mid-key text_poke_array flush evict key from static_call_queue[]
before all of its callsites are queued?

static_call_queue_key(key) runs before static_call_transform_queue()
queues the trampoline and callsites.  If text_poke_array fills up during
an A -> B update, __static_call_finish() zeroes static_call_nr_queued and
evicts key, while the remaining B pokes are queued without re-adding it.

If the same batch later reverts key from B to A, static_call_flush_key()
misses key and skips flushing.  For post-overflow sites whose live text is
still A, __static_call_transform() hits memcmp(insn, code, size) =3D=3D 0 a=
nd
leaves the pending B poke in text_poke_array.

At static_call_batch_end(), those stale B pokes overwrite the
post-overflow sites while key->func is A, leaving split-brain dispatch
that later static_call_update(key, A) calls never repair because
key->func =3D=3D func returns early.

Moving static_call_queue_key(key) after all static_call_transform_queue()
calls (including before the !static_call_initialized early return) would
keep key tracked across mid-update flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v1-0-ba652060c3f6@gmail.com?part=3D2
