Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217326;
	b=5EHu01qUenDNbmSsq0JPhmh1XlmYjOTD/2/rjoXHc5NkEp3QFGjY1hnXcWXxBjPWqKhr
	 r9QDlU18MDpsAAwsWQO3nZKYLZQke7P7qSMqYtDiVpYz3FbKL+1V2vBF9eigjri8xNFCD
	 JifDhPewBeqAMncL94vY9IzoOuYFeZS5jWRfUKnyAU7w9UYdJ+lmylJbzdLU+YDoc+pSm
	 PW1vWIK4p/0NUw9ZV17ogGkhFz6tk0NC7hUD/ALYN3vyuEUPrQXkzyRA02VrsbOaI5wNJ
	 1zpuue2z6ypn1H19daynYKCiLa6cznmOaRG88J6bx5GmeQwDPzA01Je97LiGn4/9Ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iv7cRVUe5EQ87Dm3D9JHXHBeX2OHfo9iFJyD6ZqORDI=;
	b=VCS7OlH7nLcais0va4TnKM1DGaD4n33gboIi/FjhjA389tK9CrndAYV1s6aSXp0f9/8Y
	 NGhwR6mwyDQ/In0sm0Kk3T3IPvAJ6HaS5/9GmvGoMP/q5cJid5adN9K9kHElW257HjxgY
	 /IKTo856EwhCX6vnKSmWG0Wcd6DTA9/2yuH4OqAyqwwCAt6jIvQgDrhFi7bovvwxQzzZz
	 grAMJ4ronBfLQWucHJuUA4lN/xSOMF+9X3e2qEpuVQksWnD70equvrnq9k1q5UyuekCaH
	 3Yt1r0N9YaK1dWNurKLEc6vHSuJ/FFkmR58rsoY5y/WEfUCeIuDHuJCKifY0OiXYT4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PECmK1H8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2676B606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PECmK1H8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F35A1F00936;
	Mon, 14 Dec 2026 03:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217325;
	bh=Iv7cRVUe5EQ87Dm3D9JHXHBeX2OHfo9iFJyD6ZqORDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PECmK1H848NhXpATuV4ifrKsGu2lsf/A38DP1EDrIbea3CJPWINkxK89/9ayS28Y1
	 A1lTfqbTbQJ/2CMTVNQ/vpZ+fNG5B5+xOo5UF54zwrJQdixYbk4jn2yKNLXKiDDqYD
	 HiJAdvcoIxvMcTq8nvj/3jIxT/vwNpGN6R/QIFNvAbNctIPC02edcW6GFoyafH2kBL
	 OuxKXf5CoUkbeO5HPq5k98YDtY3NFss8/otW42DgE/0WPmA66KxPBUK0hXYg//EHUp
	 OXiYo5FJ36isx1B1N+hDFosv+Cuz1MRoQCUlvkgi+VVL8TEsqYGNDxij90I50IDKHL
	 ARhuEe1Ms9l9A==
Message-ID: <sashiko-outbox-267719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] rv: Update monitors through a quiesce helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Li" <liwei1412@hotmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <CY8PR19MB7009FABB2E87B185BDD93B5DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009FABB2E87B185BDD93B5DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 03:02:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] rv: partial container update and ignored error in
  rv_update_container()
- [Medium] rv: unconditional disable in rv_update_single() resets
  monitors on no-op
- [Low] rv: rv_update_container() runs per-child grace periods under
  rv_interface_lock
- [Low] rv: unnecessary single-caller rv_update_monitor() callback
  abstraction
--

commit 5d479cbd65eabf76cecd9c5670c35f349b568e2b
Author: Wei Li <liwei391@huawei.com>

rv: Update monitors through a quiesce helper

This commit introduces rv_update_monitor() to disable, update, and
re-enable monitors while preserving each monitor's enabled state, and
converts monitor_swap_reactors() to use it.

> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
> index 9a5d430348a6d..569cf3077ab99 100644
> --- a/kernel/trace/rv/rv.c
> +++ b/kernel/trace/rv/rv.c
> @@ -290,6 +290,19 @@ static int rv_enable_single(struct rv_monitor *mon)
>  	return retval;
>  }
> =20
> +static int rv_update_single(struct rv_monitor *mon, rvmon_update_fn_t up=
date, void *data)
> +{
> +	int retval =3D 0;
> +	int enabled;
> +
> +	enabled =3D __rv_disable_monitor(mon, true);
> +	update(mon, data);
> +	if (enabled)
> +		retval =3D rv_enable_single(mon);
> +
> +	return retval;
> +}

[Severity: Medium]
Does rv_update_single() now tear down active monitors on a no-op reactor
write?

Before this patch, monitor_swap_reactors_single() returned early when
mon->reactor =3D=3D reactor without disabling the monitor.

Because __rv_disable_monitor(mon, true) now runs before update(), writing
the already-active reactor name resets live monitor state (for example
da_monitor_destroy() clears automata and edge stats) and waits on
tracepoint_synchronize_unregister().

[ ... ]

> @@ -322,6 +335,22 @@ static int rv_enable_container(struct rv_monitor *mo=
n)
>  	return retval;
>  }
> =20
> +static int rv_update_container(struct rv_monitor *mon, rvmon_update_fn_t=
 update, void *data)
> +{
> +	struct rv_monitor *p =3D mon;
> +	int retval =3D 0;
> +
> +	list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +		if (retval || p->parent !=3D mon)
> +			break;
> +		retval =3D rv_update_single(p, update, data);
> +	}
> +	if (retval)
> +		rv_disable_container(mon);
> +	update(mon, data);
> +	return retval;
> +}

[Severity: Medium]
Can rv_update_container() leave a container with mixed reactors when
re-enabling a child fails?

If a child's enable() callback fails (for example enable_nomiss()
returning -ENOMEM), breaking out of the loop skips update() for the
remaining children while rv_disable_container() disables all children
and update(mon, data) still runs on the parent.

Earlier children and the parent then point to the new reactor while later
children keep the old one, so monitor_reactor_in_use() reports both
reactors as active.

Also, monitor_swap_reactors() discards the error returned by
rv_update_monitor(), so monitor_reactors_write() still returns count to
userspace on failure.

[Severity: Low]
Calling rv_update_single() per child runs
tracepoint_synchronize_unregister() once for every enabled child while
holding the global rv_interface_lock, stalling concurrent RV tracefs
operations.

Could rv_update_container() batch the child disables into a single
tracepoint_synchronize_unregister() grace period as
rv_disable_container() does?

[ ... ]

> @@ -356,6 +385,26 @@ int rv_enable_monitor(struct rv_monitor *mon)
>  	return retval;
>  }
> =20
> +/**
> + * rv_update_monitor - update and reenable a given runtime monitor
> + * @mon: Pointer to the monitor definition structure.
> + * @update: Pointer to the monitor update callback.
> + * @data: Context data passed to the update().
> + *
> + * Returns 0 on success, error otherwise.
> + */
> +int rv_update_monitor(struct rv_monitor *mon, rvmon_update_fn_t update, =
void *data)
> +{
> +	int retval;
> +
> +	if (rv_is_container_monitor(mon))
> +		retval =3D rv_update_container(mon, update, data);
> +	else
> +		retval =3D rv_update_single(mon, update, data);
> +
> +	return retval;
> +}

[Severity: Low]
As reported by Gabriele Monaco on v1 [1], is the generic
rv_update_monitor() callback abstraction with void *data needed when
monitor_swap_reactors() is the only caller?

rv_disable_monitor(), rv_enable_monitor(), rv_is_container_monitor(), and
rv_monitors_list are already exposed in kernel/trace/rv/rv.h.  Handling
the reactor swap directly in kernel/trace/rv/rv_reactors.c would avoid
this plumbing and let unchanged monitors skip quiescing.

[1] https://lore.kernel.org/r/adf958e52bab320a5568ae5786435979d9a904a1.came=
l@redhat.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CY8PR19MB70093467AB=
AEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com?part=3D2
