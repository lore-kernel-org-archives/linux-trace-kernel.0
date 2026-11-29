Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959497;
	b=duxjF6PUdREoNF+0r0cJRNJH8ksRDTWNDZVhzhumgScdSbSir/6SY/6pYbyMW/GBXPb+
	 PvZu7GdOulzTl+0Hyy2LX2ehbHhCDNf4/KNWsSr9J29758qsd9JgNncPuDpdWl3RIIth8
	 m8PJAYfy3viQUS0ACpYRhpwl9I7SZVvkPMwrnJWdukIIIz3scMAe87LgOJkzCKkvSBa/f
	 6552q8VF57pkuctjRKCUsqprHnmRv/4nA39YNLC2NjThjN7JIKWqZylPfqUjFoE22MjTA
	 v8jvA4IDxACHuQzBMWWu/I3POkJZasuij/0fkExAWIYw5AuQ+sm6cIfw+zAoSgpLYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=x+CzqN+VShvl/K8XKE30HHcaCkHNiNflWSavncxQpck=;
	b=A7TyHVhkB5q8Bynd+OVDu4fcZJXsDJyQMyB16cbazLz76FnzzNebzyKgjpy0ogUHHf8N
	 LbJbwDfKIiZjH4sUe7wG6l+YEqrZnLy427M4AmANEYj5MtW3rcSXBhAVhnx9qNxFUK8xt
	 mSOhd+DzYcOaWecTIbq4IiJChUwj9fj7w6Mwl6nhabpEmtYrTUf6+GgKdB7G32rdY8M/6
	 83Hoh1eBfvS8/bug+HsgwmJ/eNYp9/VlHucUZjcqyzUhZj5v58Hc+gTdMh9JliRITAOBw
	 SJljUp3805ZKiwrvjJEnTzCKJY4hIPa9NFeRoUp7PpGrZEfKnA/SMOXEHXNThP2rkig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxfyfW7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8F8606A31C
	for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxfyfW7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9391F00896;
	Sun, 29 Nov 2026 13:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795959497;
	bh=x+CzqN+VShvl/K8XKE30HHcaCkHNiNflWSavncxQpck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxfyfW7tVqwt/Fynpd8uxLX5lOec+YQ46YgEDoW4IpNljx7BMZcJeVT0GX6YOfzli
	 c1xFVfsYFgMCEB/NW4pIvBkNSRDSc1NAsp6oTxXeRMAKahEoZ1LFvNL7TS19w3Cr62
	 21eBWESsdWajCm0Yeu1409x70UNBHwBvNdOMk58DV5+SzfeLGe5w3TUQdrJdMQbFAH
	 rbF3ZQ8eJni8fn7VfvpUXJ7YIZ0jhYh9zYgKdo9Y5o5fQT//d3Xeal4V0Nfwzw03fq
	 8mU4whC5x4B5XRBANtx0IWh4sSjXy9lXvm0AEqz8eTeHAmc2ezSWMsLaMGPwc9Bq1H
	 q1/qKQ/MlgZbQ==
Message-ID: <sashiko-outbox-239638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Check for overflow in buffer_subbuf_size_kb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaewon Jung" <jaewon8868@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261129132918.852689-1-jaewon8868@gmail.com>
References: <20261129132918.852689-1-jaewon8868@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:38:16 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: incomplete overflow check in
  buffer_subbuf_size_write()
--

commit 0482e7d96c18826f9dfdfebb60a0d8b69cd9465c
Author: Jaewon Jung <jaewon8868@gmail.com>

tracing: Check for overflow in buffer_subbuf_size_kb

This commit checks whether val exceeds ULONG_MAX / 1024 before multiplying
by 1024 in buffer_subbuf_size_write().

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 926a2eb247dfe..14b846b4136bd 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -8337,6 +8337,9 @@ buffer_subbuf_size_write(struct file *filp, const c=
har __user *ubuf,
>  	if (ret)
>  		return ret;
> =20
> +	/* Reject values that would overflow when converted to bytes. */
> +	if (val > ULONG_MAX / 1024)
> +		return -EINVAL;
>  	val *=3D 1024; /* value passed in is in KB */
> =20
>  	pages =3D DIV_ROUND_UP(val, PAGE_SIZE);

[Severity: Medium]
Can a large val still bypass the order check or overflow in DIV_ROUND_UP()?

On 64-bit systems, val is an unsigned long while pages is a 32-bit int, so
DIV_ROUND_UP(val, PAGE_SIZE) truncates to 32 bits.  A value such as
0x400000004 KB (on 4 KB pages) passes val > ULONG_MAX / 1024 and yields
0x100000001 pages, which truncates to pages =3D 1 (order =3D 0) and sets an
unintended sub-buffer size.  In addition, val =3D=3D ULONG_MAX / 1024 passes
this check, and val + PAGE_SIZE - 1 inside DIV_ROUND_UP() then overflows
unsigned long.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129132918.8526=
89-1-jaewon8868@gmail.com?part=3D1
