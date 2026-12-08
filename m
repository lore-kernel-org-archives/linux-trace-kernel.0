Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708460;
	b=an+fd73JstuDpFROs0QRp9qpojoFtCGMUdUFmLounygQnoM1xOBQ1+RJWDEtOJF3UOgz
	 P8kLfpYKXuL7pVvboKiwELIjry29ZWY935o3bRPzxFOEZeeYPbyx/xMAHLo+qjGKTeKoS
	 a5gqdQWvo56GoJLhRCCyj3ApoXGgMLbi7r8vhsaxwafwDkS5NdrP0LP2eTaNjzCtHB9cN
	 8zFKEaJYukyVGaSicEMmFf/Eh73QL5VF5Apej93T3bF+SPshgusINyUh1izraKYAk9rlX
	 t6H5DZUVtdBLswLaaz/dZ4S+tiKs8xCWmghRS98Uxtw4K4C4jaCKe74sXGDVP7qZq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zw/DOghmnU5N44q48WN5qK9/LXOSRBcEKfDqMIOvXqU=;
	b=Y31o62IeTt3rIeMYWH6cTywujKfZeWTT8VoN4LxrxftQD55nfsQ4Dq2N9b/fR+unbVrY
	 klusIoSucr3LLgh1TqUXiBTmYIYlEfn7cQcxErOPYOlabF/j2sZGsFsaC07ICtlBHQj8R
	 UaLpciYnxGiaZIgOPhmcdrtFgy1zUVzFBAcCqYYT8YvrSazWKNRI3eWxhz+LX8d+XJjTy
	 mIRbcSNgMSmH60oZu2JUlRb4VRg4un2IcKj89WVx4+l1qBpnmnz8pG2nVsJFrkExMHXgc
	 Gu3fe2mQUy5bGSP23kL6pOOFHtgY1ijfVBmE+cYOQmCN9NMXDgv7VvdTbAJ96L2peEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kUMlN/pH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F788606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUMlN/pH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597081F0092B;
	Tue,  8 Dec 2026 05:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708460;
	bh=Zw/DOghmnU5N44q48WN5qK9/LXOSRBcEKfDqMIOvXqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUMlN/pHcZ3DVaaPzlonyGMiN1m8mx6FikXHm8kzYPwlljiesRfcw6UQH6OH/BLl9
	 j2hO3IZcTc6iL8TQAiXLohN2R3kPI5QDsJnZPOTJ1R95+mo8V8F9jk38KP7u1DbCvw
	 QR6657ja3ogpUU+1lpuXe9seECuD+i0asmpDK4bAs98mKCCLWu1k3rBGMO78n1rDaR
	 kCmTAkDu6IhqqPl0497LyYRBQWkw06wvmd6mFOq7z9RO5EnCETB5hiuOYu7XSDASLr
	 sNuwYhDrVU7z9MNm9VUX70cetQ8MZjmJLD+XQY/zOwUsWM21VxDaUbtxDTvlhvSrqH
	 i8K1zBJAjaddw==
Message-ID: <sashiko-outbox-255814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/5] tracing: Use the stackmap from the ftrace stack
 recording path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Pengfei" <ljdlns1987@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208035113.853398-3-lipengfei28@xiaomi.com>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com>
 <20261208035113.853398-3-lipengfei28@xiaomi.com>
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
Date: Tue, 08 Dec 2026 05:40:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: double-count dropped events on reserve failure in
  record_stackmap()
- [Medium] tracing: shared cmpxchg and false sharing in
  ftrace_stackmap_get_cookie()
--

commit cbe1f6491a201e745cac09ee829397642111f9e8
Author: Pengfei Li <lipengfei28@xiaomi.com>

tracing: Use the stackmap from the ftrace stack recording path

This commit wires the stackmap into __ftrace_trace_stack() under a new
stackmap trace option, recording a TRACE_STACK_ID cookie event instead of t=
he
full stack when possible.  It also adds tracefs setup, output formatting for
TRACE_STACK_ID, and a "free" command on the stack_map file.

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index fa65ef8d7fbea..ced7c65943a95 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c

[ ... ]

> @@ -2137,6 +2139,101 @@ struct ftrace_stacks {
>  static DEFINE_PER_CPU(struct ftrace_stacks, ftrace_stacks);
>  static DEFINE_PER_CPU(int, ftrace_stack_reserve);
> =20
> +#ifdef CONFIG_FTRACE_STACKMAP

[ ... ]

> +/* Returns true if the stack was handled through the stack map. */
> +static inline bool
> +record_stackmap(struct trace_array *tr, struct trace_buffer *buffer,
> +		struct ftrace_stack *fstack, unsigned int nr_entries,
> +		unsigned int trace_ctx)
> +{
> +	struct ring_buffer_event *event;
> +	struct stack_id_entry *entry;
> +	u64 cookie;
> +
> +	if (!(tr->trace_flags & TRACE_ITER(STACKMAP)))
> +		return false;
> +
> +	/* Reset and free use synchronize_rcu(), which does not wait for this. =
*/
> +	if (unlikely(!rcu_is_watching()))
> +		return true;
> +
> +	if (!nr_entries || nr_entries > FTRACE_STACKMAP_MAX_DEPTH)
> +		return false;
> +
> +	event =3D __trace_buffer_lock_reserve(buffer, TRACE_STACK_ID,
> +					    sizeof(*entry), trace_ctx);
> +	if (!event)
> +		return false;

[Severity: Medium]
Does returning false here double-count dropped events in the ring buffer?

When __trace_buffer_lock_reserve() fails on a full non-overwrite buffer,
rb_move_tail() increments cpu_buffer->dropped_events (or commit_overrun).
Returning false lets __ftrace_trace_stack() fall through to a second
__trace_buffer_lock_reserve() for TRACE_STACK.

Since nr_entries >=3D 1, the TRACE_STACK entry is at least as large as
TRACE_STACK_ID, so the second reservation fails for the same reason and
increments the counter again for one stack trace.  Returning true when
!event avoids the redundant reservation and keeps drop accounting accurate.

> +
> +	if (!ftrace_stackmap_get_cookie(tr, fstack->calls, nr_entries, &cookie)=
) {
> +		__trace_event_discard_commit(buffer, event);
> +		return false;
> +	}

[Severity: Medium]
Can wiring ftrace_stackmap_get_cookie() into __ftrace_trace_stack() cause
cross-CPU cmpxchg contention and cacheline false sharing on recurring stack=
s?

Before this commit, __ftrace_trace_stack() was entirely CPU-local.  On every
lookup hit, ftrace_stackmap_get_cookie() calls
atomic_add_unless(&val->ref_count, 1, INT_MAX), which on x86 and arm64
expands to a full-ordering raw_atomic_try_cmpxchg() loop on a shared counte=
r.

In struct stackmap_elt, ref_count shares a 64-byte cacheline with
read-mostly nr and leading ips[], and the struct stride is not
cacheline-aligned.  Every hit dirties the cacheline read by other CPUs,
causing cacheline ping-pong and degrading multi-CPU throughput and latency.

Since val->ref_count is only printed as a hit count in stackmap_seq_show()
rather than managing object lifetime, dropping the shared cmpxchg on lookup
hits or using a per-CPU counter would preserve multi-CPU scalability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035113.8533=
98-1-lipengfei28@xiaomi.com?part=3D2
