Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463309;
	b=dVgSgdPyDPaQkvtZlD35ZrNrolx9XERBkPoeomecM4PHszlgxGxwQIDYMqDQxKUnl6NU
	 Br12wui5pd8u2op7yFwSEM9qnWYsjInxFTJ8EewYv+bd6UxMGGSHRpg0+mLmSApxHu3Q5
	 PCRALpYPqj+EjrNVe5DfD9A6iTggTuUO2tYyRmTZBXAMtuAZKM8aXSGfewogUvZ13hje8
	 vonliuPGReq/7k/QQrUI5GcdBLtTnXIR2RJJ4toc29gZUTuQXLYTnCmDWbUJ50J37GM5v
	 LRdXGVZA6T6CPrbim13Al1yCgKmGNkXFWu/M1ve5zdWyEaLWI7sBLdFWYrDNJmJYvwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BbPvuHqYjHIYZdYUzSK6XXmgDZFDkQXvVbGwETW6pDE=;
	b=OkZ3T2fN0dyCDjH6pX4lDxMFXtP62LFb8emWqVpsuVXl6gXlhOFsqMTXJdkLwtUXuu5B
	 7YbP+MHaF+EZDV2bBoPrWjHsL7DTE9u30DVKqpY6nu0AGE8ds/gJoqoyxDDOyLR9wIipD
	 TQyk52g9jU+JW+qwDVMnmx5+LP7qAZm86yCh/INCBoQdhh48BzQIxfHYOe6qxFVZXGVqc
	 aU8QlsSSNxJAtF+r2HOBFYY6ttjz4CIaHBHoP/06b3iHxSqZktBHLZfpmXenEUYUI95ik
	 Mu0vhC0Am+1kbpvyxsD5fd2l6IT/S6o00kS+/7Qsk7gBACAD536FgCmAo89EzHBb8AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAxx+dPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBD5606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAxx+dPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1E61F000DA;
	Mon, 28 Dec 2026 13:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463309;
	bh=BbPvuHqYjHIYZdYUzSK6XXmgDZFDkQXvVbGwETW6pDE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAxx+dPV0DUdzsGk4rjK1lrQ91RhpWxPwopxBiHu8sSiXv187e3zQ5uP2v38f87f6
	 PhjUckCOiPC8AoyATo13P2CNQKMDIcXayG/vfQp67dKMUt9wiGvJLWosLiZln9a5/K
	 fkkNqmxuGo7rBthSBVPzxv27fZ0RdJ2htDsCZLymgeFEaIr/aCEWyvBN9WW3v/r04X
	 H41iPGVHKfW7gMYP4MOXBMgZG0+VEmYaqUhj1Xv+YPoERKXLmV5iPT/c7ISLImB1PN
	 ftsBIq1+/r+pv1ppbknarGlRPgsNplA7yk6cS0az+LQAiTAT/mUyCyG+rfkhUz1upC
	 l9n9wEyFgRsbQ==
Message-ID: <sashiko-outbox-290425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] rv: Keep nested monitor states on reactor swap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Li" <liwei1412@hotmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <CY8PR19MB7009C66363E52CC23A99E5D5B722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009C66363E52CC23A99E5D5B722A@CY8PR19MB7009.namprd19.prod.outlook.com>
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
Date: Mon, 28 Dec 2026 13:08:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rv: partial reactor swap and inconsistent state on re-enable
  failure
--

commit efcc990788ff2786cb5dba803009e252c3b6ef84
Author: Wei Li <liwei391@huawei.com>

rv: Keep nested monitor states on reactor swap

This commit updates reactor swaps for container monitors so that each nested
monitor is disabled and re-enabled individually instead of re-enabling the
entire container, and propagates re-enable errors back to the writer.

> diff --git a/kernel/trace/rv/rv_reactors.c b/kernel/trace/rv/rv_reactors.c
> index f57965b30de60..7119dd07cb4c4 100644
> --- a/kernel/trace/rv/rv_reactors.c
> +++ b/kernel/trace/rv/rv_reactors.c
> @@ -181,15 +181,14 @@ static const struct seq_operations monitor_reactors=
_seq_ops =3D {
>  	.show	=3D monitor_reactor_show
>  };
> =20
> -static void monitor_swap_reactors_single(struct rv_monitor *mon,
> -					 struct rv_reactor *reactor,
> -					 bool nested)
> +static int monitor_swap_reactors_single(struct rv_monitor *mon,
> +					struct rv_reactor *reactor)
>  {
>  	bool monitor_enabled;
> =20
>  	/* nothing to do */
>  	if (mon->reactor =3D=3D reactor)
> -		return;
> +		return 0;
> =20
>  	monitor_enabled =3D mon->enabled;
>  	if (monitor_enabled)
> @@ -198,28 +197,37 @@ static void monitor_swap_reactors_single(struct rv_=
monitor *mon,
>  	mon->reactor =3D reactor;
>  	mon->react =3D reactor->react;
> =20
> -	/* enable only once if iterating through a container */
> -	if (monitor_enabled && !nested)
> -		rv_enable_monitor(mon);
> +	if (monitor_enabled)
> +		return rv_enable_monitor(mon);
> +
> +	return 0;
>  }
> =20
> -static void monitor_swap_reactors(struct rv_monitor *mon, struct rv_reac=
tor *reactor)
> +static int monitor_swap_reactors(struct rv_monitor *mon, struct rv_react=
or *reactor)
>  {
>  	struct rv_monitor *p =3D mon;
> +	int retval =3D 0;
> +
> +	if (!rv_is_container_monitor(mon))
> +		return monitor_swap_reactors_single(mon, reactor);
> =20
> -	if (rv_is_container_monitor(mon))
> -		list_for_each_entry_continue(p, &rv_monitors_list, list) {
> -			if (p->parent !=3D mon)
> -				break;
> -			monitor_swap_reactors_single(p, reactor, true);
> -		}
>  	/*
> -	 * This call enables and disables the monitor if they were active.
> -	 * In case of a container, we already disabled all and will enable all.
> -	 * All nested monitors are enabled also if they were off, we may refine
> -	 * this logic in the future.
> +	 * Update each nested monitor on its own. Children of a container
> +	 * keep their enabled state.
>  	 */
> -	monitor_swap_reactors_single(mon, reactor, false);
> +	list_for_each_entry_continue(p, &rv_monitors_list, list) {
> +		if (p->parent !=3D mon)
> +			break;
> +		retval =3D monitor_swap_reactors_single(p, reactor);
> +		if (retval)
> +			return retval;
> +	}
> +
> +	/* Nothing to quiesce for the container itself. */
> +	mon->reactor =3D reactor;
> +	mon->react =3D reactor->react;
> +
> +	return 0;
>  }

[Severity: Medium]
Can a re-enable failure here leave a container monitor split across two
reactors and leave the failing child disabled on the new reactor?

Re-enabling a nested monitor can fail with -ENOMEM, for example in
enable_nomiss().  Returning immediately from the loop leaves earlier childr=
en
on the new reactor while skipping remaining children and the container's
mon->reactor update, leaving both reactors reported as active.

In monitor_swap_reactors_single(), mon->reactor and mon->react are already
overwritten before rv_enable_monitor() fails, so retrying the same reactor
write hits the mon->reactor =3D=3D reactor early return and silently succee=
ds
while the monitor stays disabled.

At this commit mon->enabled on the container also stays set when re-enable
fails; commit "rv: Show the mixed enable state of containers" later address=
es
container enabled tracking, while the partial swap and overwritten reactor
pointer remain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CY8PR19MB70093315D7=
763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com?part=3D2
