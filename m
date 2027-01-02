Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887347;
	b=Y24erPcGqjLLv5qRRf3wr2a+06yzP8hK/UkcaBnyb0zV2PuglAWVQbAKtCU6p8RbuCRN
	 joM5cZshdvpgYu6QyaSbp4lRJLnILLxi9SZMfU0GVnof4gMC0mxfzcFXg3+rGygMF6PgI
	 x6zSehH7rWYkrT9lmjIhX0qBMHoCdy2Qs/tma7hR0K5Z8c9bl3UwseG0RGzhsrhMNAZ6n
	 pZ9q0jb99IAbzVqUJ4oOoVgHldHMgXjKWvrftnhHWtklBAnckRNbSTdDVgXTH68/TMrEV
	 ygrZvFph8NF94LZSK5++5fG0JnLfLEamhWd6Hr1U5lWaMQ0quvulDw16cRGjx/wtfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tpgVlOjcJAjjvYpg6QGMJmHlkr4idOMr2bOZUW/8CwU=;
	b=Ilnn0epywuuJnAUeUEvLhQrDyYeePejrtE+YspvC89HEq+6D4nIL/V2oj/rHDfhg5IJv
	 rP253Ogkh6IF4LOADS29x7TuxxbrJFrK0jshhL+L/vVEN/KXVO7Fo9KvSxca4tIWQBP41
	 bRvIAPE76sfCmprafbxtwnsMsgkNVzCaVjOtugN1PbeRabnk6TPn5XBFsEFOsr+NpJiSD
	 mn3/TCnkKKoil7ZPOsBCIcbDKIeECzp4BXlVuPXNCaoSApo1sh95Gb4Y7OcpFFLt9Gcmf
	 aCwfoXarxMg3k7MLxCdr1aBMa4KVrLKxkY2sPFb60KZwM3Gi0GYtzpv8ycoD3psUJXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpyKNFTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C1D606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpyKNFTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1021F000C4;
	Sat,  2 Jan 2027 10:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798887346;
	bh=tpgVlOjcJAjjvYpg6QGMJmHlkr4idOMr2bOZUW/8CwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KpyKNFTlq2S0jPbnA5hbDya4FqGgg15HLEpk/Xz6L/Y5dbJkHpDekrvQhm6GvoBY5
	 eSgqSEHX4ZOj4mxrRqxbrS5C1rlMN/3uHgitsoiIwf3cpixomMxs+3IIfYdvHeld0t
	 mfxVNs+hSICwNN2JHCkbr4fs5X9MhyqJbeGM7DO9qmm/FOyF55My2o8cFbYSrqnObh
	 b8p8LbOrCzZAt6JOMRo/brD3Uhkuoi7gdxrIlx++CZY6iTunwTKFntPRrjrEsdt2nE
	 Z2L9a47kINmCxNljZib5RFK4kzR+RbHSN3maeE1XZ1iMiiLdpqCOWSWHwfe7L2UKn4
	 rzz+6H6vudnxQ==
Message-ID: <sashiko-outbox-295330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Take a snapshot reference per function in
 func:snapshot
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Carlier" <devnexen@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20270102104605.68741-1-devnexen@gmail.com>
References: <20270102104605.68741-1-devnexen@gmail.com>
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
Date: Sat, 02 Jan 2027 10:55:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: ftrace_count_snapshot_free() leaks tr->snapshot refs
  on init failure
- [Low] tracing: ftrace_snapshot_init() lacks UINT_MAX check on
  tr->snapshot
--

commit d90b0e5f91c17285a4786f940e30e06da80f2ef7
Author: David Carlier <devnexen@gmail.com>

tracing: Take a snapshot reference per function in func:snapshot

This commit moves snapshot reference counting for func:snapshot probes
into per-function init and free callbacks so each traced function holds
its own reference, releasing the temporary reference in
ftrace_trace_snapshot_callback() after registration.

> diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
> index 1d1edebf6f3f9..dea4b5a29f5d2 100644
> --- a/kernel/trace/trace_snapshot.c
> +++ b/kernel/trace/trace_snapshot.c
> @@ -897,11 +897,36 @@ ftrace_snapshot_print(struct seq_file *m, unsigned =
long ip,
>  	return 0;
>  }
> =20
> +/*
> + * Each traced function holds its own snapshot reference. The caller of
> + * register_ftrace_function_probe() has the snapshot armed, so it is alr=
eady
> + * allocated and the buffer can not be mapped.
> + */
>  static int
>  ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *t=
r,
>  		     unsigned long ip, void *init_data, void **data)
> +{
> +	spin_lock(&tr->snapshot_trigger_lock);
> +	tr->snapshot++;
> +	spin_unlock(&tr->snapshot_trigger_lock);
> +
> +	return 0;
> +}

[Severity: Low]
Can tr->snapshot overflow UINT_MAX here?

Unlike tracing_arm_snapshot_locked(), ftrace_snapshot_init() increments
tr->snapshot without checking for UINT_MAX.  A wildcard probe such as
*:snapshot calls it for every matched function after tracing_arm_snapshot()
only checked a single increment.

If tr->snapshot wraps to 0, get_snapshot_map() allows mapping
trace_pipe_raw while snapshot probes are active, and later
tracing_disarm_snapshot() calls hit WARN_ON(!tr->snapshot).

If ftrace_snapshot_init() returns -EBUSY at UINT_MAX,
ftrace_count_snapshot_init() would also need to take the snapshot reference
before ftrace_func_mapper_add_ip() (or remove the IP on error) to avoid
leaving an entry in the mapper.

[ ... ]

> @@ -910,12 +935,16 @@ ftrace_snapshot_init(struct ftrace_probe_ops *ops, =
struct trace_array *tr,
>  		*data =3D mapper;
>  	}
> =20
> -	return ftrace_func_mapper_add_ip(mapper, ip, init_data);
> +	ret =3D ftrace_func_mapper_add_ip(mapper, ip, init_data);
> +	if (ret)
> +		return ret;
> +
> +	return ftrace_snapshot_init(ops, tr, ip, init_data, data);
>  }
> =20
>  static void
> -ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *t=
r,
> -		     unsigned long ip, void *data)
> +ftrace_count_snapshot_free(struct ftrace_probe_ops *ops, struct trace_ar=
ray *tr,
> +			   unsigned long ip, void *data)
>  {
>  	struct ftrace_func_mapper *mapper =3D data;
> =20
> @@ -927,18 +956,21 @@ ftrace_snapshot_free(struct ftrace_probe_ops *ops, =
struct trace_array *tr,
>  	}
> =20
>  	ftrace_func_mapper_remove_ip(mapper, ip);
> +	ftrace_snapshot_free(ops, tr, ip, data);
>  }

[Severity: Medium]
Does this leak tr->snapshot references if ftrace_count_snapshot_init()
fails partway through registering a multi-function counted probe?

When ftrace_func_mapper_add_ip() returns -ENOMEM after earlier iterations
succeeded, register_ftrace_function_probe() calls probe_ops->free() once
with ip =3D=3D 0.  ftrace_count_snapshot_free() then frees the mapper and
returns without disarming the references already taken.

ftrace_trace_snapshot_callback() only disarms its own temporary reference,
so those tr->snapshot references leak permanently and later trace_pipe_raw
mmap attempts fail with -EBUSY.

The patch notes mention Sasha Levin's pending "ftrace: Free only the new
functions when ->init() of a probe fails", but without it in this tree or
series (especially with Cc: stable), this introduces a regression on the
error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102104605.6874=
1-1-devnexen@gmail.com?part=3D1
