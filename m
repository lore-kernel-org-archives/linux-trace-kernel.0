Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993927;
	b=UmW/aow2s2E1ujx+reQGSqz45ypSZgG4a7yQgJz+SJUfAKAvwz6Q7uqOJ3DRPSsvtpFF
	 wEGhAutQOki9WfXxatXTqN18qrCi6EYKQwsPotpuQxr+anoVMc3rQ4MpuHyfFjAeDKPjX
	 S+8wF54WN7o7ixg9KT2twGTbHu3v4dgKsAkqvjG9FOd+djMiMCRgO4bIXMw2BBeDmYQCk
	 lSPKMLTwFubUK1prPwZqyhLSYFobz7WBXdcTJE6Rz8p5pwbZgLNEKUWhsPo7QqUN7Kn8A
	 VzrI8o/dfqgXgkHXZ5CyeDrh3JsRygtYfhChRvTySmNiCBMQMurSvDpjLnqZbaBjHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3kidrzUAfVud8ihy1UwTpHMfUIwgV34x3VWSnAUgHHE=;
	b=Gm15wSC8N6e8PX9B7C7E/UpEgs9pmOMor1g2IQDYSLdaWx3rGcFzw4pETKiPFkRHNM8W
	 jVFuM/TTIIeBx/ogLfj7UCWO8Qs/3uoug/cHag+kT9+FNhzdZIt3C04Gbb0y8ByofMOvB
	 lbAG8VW201IJmIbs0RkY5re96kQ8MhS0QUGHOL2QqLGihjeDtWJnuDHCy/xjt8cU3F2OB
	 LMvuxGCUbMBSIqSc4NjBFJOb/kEEGV/1xuSkBhScXOakbB+slyXD4nSAy7cVXgWRihtbR
	 vU0qCwd3xWRhFYJVlJF+Re1lPNrX7pxhxfj8mB4AZTdIni4mG4M1TzunZEZM/dwXBrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPvv9SU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A25606A334
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPvv9SU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9D81F000D9;
	Wed, 23 Dec 2026 02:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993927;
	bh=3kidrzUAfVud8ihy1UwTpHMfUIwgV34x3VWSnAUgHHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FyPvv9SUa58+xRZnrygR8D6tr/QzjKR3ue8kXZg0LdnSvl0BYB1wlzoXSMNwoTf9F
	 3uJXHJfGPlAxjF/BbmfQdn1D6EyMnZSbggRnNX6i8rVBxP/iZ4F2t3g7NFKxMwWIzN
	 VzlLqjVQfwL5EziWCHW6CFryRz249lcvP0lq1gdJFWnF0CTs78UxRNQp8pWmDGjs30
	 RbBqhSv8tyiKM/6UDmzJigmCiDNp4kc+z2P92ASiKVzwoyc8yZgFjQo3tx2q+NA7Rc
	 Oy7FSjkTiBFK2VU44o/8+q517gGeEA2nStKjlp34DEAlH5MXAf8sPc4Hibee4i4JPF
	 bYzkobX2F8HXg==
Message-ID: <sashiko-outbox-285287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] tracing: Drop the grace period before resetting
 a ring buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
 <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>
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
Date: Wed, 23 Dec 2026 02:45:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing: redundant record disable wrapper in tracing_reset_cpu()
--

commit 775e9429f7bc959508e307ae16c87cca6a99dc8c
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

tracing: Drop the grace period before resetting a ring buffer

This patch removes the outer synchronize_rcu() calls from
tracing_reset_cpu(), tracing_reset_online_cpus(), and
tracing_reset_all_cpus(), and moves the buf->time_start update after the
ring buffer reset.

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

[Severity: Low]
Can the ring_buffer_record_disable() and ring_buffer_record_enable()
wrapper in tracing_reset_cpu() be dropped now too?

Unlike tracing_reset_online_cpus() and tracing_reset_all_cpus(),
tracing_reset_cpu() does not update buf->time_start after the reset, and
ring_buffer_reset_cpu() already disables recording under buffer->mutex
via rb_reset_begin() and rb_reset_end().

Keeping the outer wrapper still disables recording across all CPUs while
waiting on buffer->mutex, or when cpu is not in buffer->cpumask and
ring_buffer_reset_cpu() returns immediately.

Disabling recording before acquiring buffer->mutex can also cause a
concurrent ring_buffer_resize() to see record_disabled set and run an
extra synchronize_rcu() and rb_check_pages() pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-feat-trace=
-reset-gp-v3-0-c9d213a6d8af@linux.dev?part=3D2
