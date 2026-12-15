Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349725;
	b=AReG6iUfTy3qRsdpy1zOzcAxskI+SF4RnRV69AoKCCKgSlmVD29P0JhwZ02h/C7T5Vfh
	 btwcDqs+bSLvHkn1RtC5C/H8M3jX/1313NNeVa5E7DrvoJm6jjtAkHfX7DPG1/h8jU9Us
	 N+PQzyg9AelMnDV98AZMaBNoUw50LeOOIoozH8r9zxPmiw1teNwRDXQYC5q1+49BkkGYI
	 RU5P9jRFnqW1ezqiAeZIczMmdE/UfsVQPD3OtEu/oadT61nmreO0XZNMpx8S2CM0NAdVt
	 qqVb+TbmKtFbCyOON/fMtbzqvhfdCRQZYRcl/PzARGXW8ksjhyvM+RWPH+vPAcnjFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ET/bHNEz7tXYXprZLNeMPRXgJp2f/J02iMO+3p4z+XM=;
	b=gk4IzYdvhbzBTWmQwjCj+oKmasezi2wjfOhBt5To/ufaSYOvhpnfWAvIUqj5GmgwV1Yp
	 fxKLS2ocRx4PGRwEjsfES6oEhicEuCR4cNPHY7XYlljlTT7JpRwZJGycamfPE8luUx19O
	 7pwsrtyx0db/Ubg0Dw0CnsCKE3/s3/qyqGNKyT73FIZKl9LFP8xU0tFgU0zQQL/TG/5Dm
	 IoAIe+B7Tjksz4K5RdJwnejebJoZBXSz0tgCTDFCXHf1a1XYjPIkqUGPudjpK8azhhhDr
	 k3N5psK4Co4TxN0JIEm+0D3UHzUNF+1Lae/XlopNjndeiH2JIWSHC0mAL2H3R3geVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/ZZ7X64";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11523606A32E
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/ZZ7X64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957ED1F00936;
	Tue, 15 Dec 2026 15:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349724;
	bh=ET/bHNEz7tXYXprZLNeMPRXgJp2f/J02iMO+3p4z+XM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B/ZZ7X64eCHnaPpjHwFVTBFhQZMo9rMQkOAkdoPUZtFrzTCy3wTieGuVAVv4xD15d
	 IZG8Ivg4HDMpKOPyyFC28odCTjJKyq4QejnidO6mBmNHAZcYuVOGbuYgB3AJ9v7rXJ
	 TVk357JihSVuNOSz7uGWufs1aOsXLWSCWyFUbryNZ3RtOmT7OO/LOIOpptFbI6zetY
	 mqgOqADb4qCo2iYj3fLUi+vUDf/Xh3LVK/WykjIudU9aRbISzSRDFHRq7ONTeCmM1V
	 ApdcEE0bUzcmEEcQEqAiBVvD22iARecNH9SGL92nhKSgJE1rSQlkX5FPZmqoK6jRfv
	 PgT+UnjQx/Bdg==
Message-ID: <sashiko-outbox-271005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/5] tracepoint: Add tracepoint_batch API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v1-3-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
 <20261215-tracepoint-batch-v1-3-ba652060c3f6@gmail.com>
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
Date: Tue, 15 Dec 2026 15:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracepoint: tracepoint_batch_begin() lacks locking and lifetime
  docs
--

commit 49b66694ca285c548b0934893e8a07f1d6b06b31
Author: Jim Cromie <jim.cromie@gmail.com>

tracepoint: Add tracepoint_batch API

This commit adds tracepoint_batch_begin(), tracepoint_batch_end(), and the
tracepoint_batch lock guard to stage tracepoint transitions and flush
static_call and static_key updates in batches.

> diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
> index dffef52a807bc..d984914cbd0b6 100644
> --- a/kernel/tracepoint.c
> +++ b/kernel/tracepoint.c

[ ... ]

> +void tracepoint_batch_begin(void)
> +{
> +	if (READ_ONCE(tp_batch_owner) =3D=3D current) {
> +		lockdep_assert_held(&tracepoints_mutex);
> +		tp_batch_depth++;
> +		return;
> +	}
> +
> +	mutex_lock(&tracepoints_mutex);
> +	tp_batch_depth =3D 1;
> +	WRITE_ONCE(tp_batch_owner, current);
> +}
> +
> +void tracepoint_batch_end(void)
> +{
> +	lockdep_assert_held(&tracepoints_mutex);
> +	if (WARN_ON_ONCE(READ_ONCE(tp_batch_owner) !=3D current))
> +		return;
> +	if (--tp_batch_depth)
> +		return;
> +
> +	__tracepoint_batch_finish();
> +	WRITE_ONCE(tp_batch_owner, NULL);
> +	mutex_unlock(&tracepoints_mutex);
> +}

[Severity: Low]
Should tracepoint_batch_begin() and tracepoint_batch_end() have kernel-doc
comments documenting their locking and probe-lifetime contracts?

Other public APIs in kernel/tracepoint.c and static_key_batch_begin() in
kernel/jump_label.c document their rules, whereas this new API has three
non-obvious constraints that future callers could easily violate:

- tracepoint_batch_begin() holds tracepoints_mutex until the outermost
  tracepoint_batch_end(), so callers must not take locks ordered outside
  tracepoints_mutex (such as syscall_trace_lock or mmap_lock) or nest
  inside static_key_batch.

- Staged additions and removals return 0 before updating tp->key and
  tp->funcs, so callers cannot rely on static_key_enabled(&tp->key) or
  tp->funcs until after tracepoint_batch_end().

- On final probe removal, the probe remains live until flush or
  tracepoint_batch_end(), so callers must not call
  tracepoint_synchronize_unregister() or free probe data before the batch
  ends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v1-0-ba652060c3f6@gmail.com?part=3D3
