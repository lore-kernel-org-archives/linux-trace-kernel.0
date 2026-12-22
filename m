Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907753;
	b=acxYvY7kCkpnUMqliteWiyb9DNLl4WB+I6FRaTTwrIMQq/gld6Ex2jh607Tt7Mr2bkfU
	 PHseieLfcFq9vWu4R17io94gP8COVkg8JZ3SjOblKVJp4KnYEEptbrWx11VwLb/p5t32A
	 Frx+jtrFAcVxPre+H4qUSgvs4/E5SMlFQ7rJSiN5pFvLiEsTLo+1W8Or56LbjyoK32e+y
	 mtui9KYdAwlWqEM6xtAMvBXraVNHuDv09CaOP4g/du2bRw+f5L6LPLveGiX+G6oJHbS3f
	 bD71zSXjdqoorIfmZgRurt+UVg1xzllWbCWfjePAxUSPKzrX8v7cmnjiYu1Sy6x+D7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o9/cAIc1zgHjPPshHULP+TU8KhrLUyJ/dfg0Im+znJ8=;
	b=nxYQKAxvGfre82iYltCepFiG6tSIMaU5jx7HXjCEYh5EgqNHTVFl91HqkN5EN8DT5l1X
	 pJL4R/RIE9YjtQIuxWvqPlP1cyG39M27XubTyoe8rXp9+qWFC6mt8AnvEKwb1uLeHMRkB
	 yV34hJyVaYmUp166c8FPXsSoWvkEhHufHg2gDWK/lZTDqOXhPCVTVk0HPllCisVL1Bxol
	 HwfohkYrQJhALrRJwVgafCnBJq9gRhDQlKM1AjvMHxr59tedV2HBsAATdYb1Ch13b+l1u
	 HmKD9akjkIRqaCPWGAnIgcHuQW8vXwg5g23IslYhzjb3s2LYVvUZma+1QnxHA4A+bkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PH8XGdm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F53606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PH8XGdm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5643D1F000D9;
	Tue, 22 Dec 2026 02:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797907752;
	bh=o9/cAIc1zgHjPPshHULP+TU8KhrLUyJ/dfg0Im+znJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PH8XGdm+Tos69gNgXEq7BBQVFY+EAMjT6jRwAr8aa89QkHyAOI//sgmPyhipJ3TQg
	 SqgnB8QsTHxx/cH4k+CXkA0zhhgCnwG9S90BmDRpGToGxXGKZ2S7uJm1gQJBDyoQH1
	 aQJHigVrPay67m3RQcct9G+JEFozsuwcAt9CRQAp7k0X9ellmywyfsPenDcHvhugRr
	 /mvI/mQhzdifLuPtiLsixF1KWASNoEioWklKafK4iYYAh9SgDJLcIrcFki81BdHrv7
	 UaqpNb9OyCTUeG4TOWg/ZJnZ2UOtKv52oofBsrEHYwxIgKdVAbKjEsQDMO9cXTgpAC
	 7EfB79m0Lq3Xw==
Message-ID: <sashiko-outbox-283645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tracing: Drop the grace period before resetting a
 ring buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261221-feat-trace-reset-gp-v2-1-1ec5a783a1ab@linux.dev>
References: <20261221-feat-trace-reset-gp-v2-1-1ec5a783a1ab@linux.dev>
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
Date: Tue, 22 Dec 2026 02:49:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: tracing_reset_online_cpus() races with
  ring_buffer_swap_cpu()
- [Medium] tracing: tracing_reset_cpu() races with
  ring_buffer_swap_cpu() and resize
--

commit b20fd4e99fa4a492169603e64642674af3ea567f
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

tracing: Drop the grace period before resetting a ring buffer

This commit removes the outer synchronize_rcu() from tracing_reset_cpu(),
tracing_reset_online_cpus(), and tracing_reset_all_cpus(), relying on the
synchronize_rcu() inside the ring buffer reset helpers instead, and moves
the time_start update after the reset.

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f3d603b80a6e2..cb66edbe3d2f8 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, in=
t cpu)
>  		return;
> =20
>  	ring_buffer_record_disable(buffer);
> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
>  	ring_buffer_reset_cpu(buffer, cpu);
> =20
>  	ring_buffer_record_enable(buffer);

[Severity: Medium]
Can dropping synchronize_rcu() here let an in-flight ring_buffer_swap_cpu()
swap buffer->buffers[cpu] out from under ring_buffer_reset_cpu()?

Opening per_cpu/cpuN/trace with O_TRUNC runs tracing_reset_cpu() without
trace_types_lock, while update_max_tr_single() runs ring_buffer_swap_cpu()
with IRQs disabled and without buffer->mutex.  The outer synchronize_rcu()
previously drained in-flight swaps once ring_buffer_record_disable() ran.

CPU0 (tracing_reset_cpu)          CPU1 (update_max_tr_single)
ring_buffer_record_disable(B1)
                                  ring_buffer_swap_cpu(B2, B1, cpu)
                                    /* past record_disabled check */
ring_buffer_reset_cpu(B1, cpu)
  cb =3D B1->buffers[cpu]
                                    B1->buffers[cpu] =3D cb2
                                    B2->buffers[cpu] =3D cb
  mutex_lock(&B1->mutex)
  ...
  reset_disabled_cpu_buffer(cb)   <-- resets B2's buffer, B1 un-reset

Worse, if the swap finishes before ring_buffer_reset_cpu() increments
cb->resize_disabled, a concurrent ring_buffer_resize() on B2 can take
B2->mutex, pass rb_resize_disabled(), and populate cb->new_pages.

rb_reset_cpu() then runs INIT_LIST_HEAD(&cb->new_pages) under B1->mutex,
orphaning the allocated pages.  Because rb_insert_pages() does not check
list_empty(), it splices &cb->new_pages itself into the circular page list,
corrupting the ring buffer.

> @@ -1570,13 +1567,10 @@ void tracing_reset_online_cpus(struct array_buffe=
r *buf)
> =20
>  	ring_buffer_record_disable(buffer);
> =20
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> +	ring_buffer_reset_online_cpus(buffer);
> =20
>  	buf->time_start =3D buffer_ftrace_now(buf, buf->cpu);
> =20
> -	ring_buffer_reset_online_cpus(buffer);
> -
>  	ring_buffer_record_enable(buffer);
>  }

[Severity: Medium]
Does removing synchronize_rcu() here also allow ring_buffer_swap_cpu() to
race between the two loops of ring_buffer_reset_online_cpus()?

ring_buffer_reset_online_cpus() reloads buffer->buffers[cpu] on each pass
across its internal synchronize_rcu():

CPU0 (tracing_reset_online_cpus)  CPU1 (update_max_tr_single)
ring_buffer_record_disable(B1)
                                  ring_buffer_swap_cpu(B2, B1, cpu)
                                    /* past record_disabled check */
ring_buffer_reset_online_cpus(B1)
  /* pass 1 */
  cb1 =3D B1->buffers[cpu]
  cb1->resize_disabled +=3D RESET_BIT
  cb1->record_disabled++
  synchronize_rcu()
                                    B1->buffers[cpu] =3D cb2
                                    B2->buffers[cpu] =3D cb1
  /* pass 2 */
  cb =3D B1->buffers[cpu]  /* cb2 */
  if (!(cb->resize_disabled & RESET_BIT))
    continue;                     <-- cb2 skipped, cb1 counters leaked

Because cb2 does not have RESET_BIT set, pass 2 skips it, leaving B1
un-reset with stale events readable via trace_pipe.  Meanwhile cb1
permanently leaks +1 in record_disabled and RESET_BIT in resize_disabled,
breaking future swaps (-EAGAIN), resizes (-EBUSY), and tracing on that CPU.

When array_buffer and snapshot_buffer are reset back to back (as in
tracing_reset_all_online_cpus_unlocked()), the second reset adds RESET_BIT
(1 << 30) to cb1 again, overflowing resize_disabled to 0x80000000 and
clearing bit 30 so pass 2 skips cb1 as well, leaving both buffers un-reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-feat-trace=
-reset-gp-v2-1-1ec5a783a1ab@linux.dev?part=3D1
