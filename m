Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721571;
	b=KjZu2WCZblLAAYoChf4M4jiEl26a5LS42etSN5nDzU6nl0hfT30bvGdrEcpJmoVquidj
	 gNhzRGBuJLlmDTvnm6GP7YnDeKh5L4OyU1h0wd07pV6OmnJX0PMRR3hUbYz+HwUtwgE2i
	 jUiUFh0TsvE9b/zxhxBqdlWm4VbOAzaZogYoer4N5bpan38PF9/wjgSO5lHt0auWopWBt
	 19jpxHsLmXmW7tHUFPhTVWV6tY5x3U8M30vYLwjRuY0WTQgk1Gpb3yb7AqVYWFM6kyUrD
	 /6//8KTHKXKkJ1nd3Bd5lXQscCbsEDW3GF9OqS86a0O1+4l/uDKDcuhZyHoZ9vCobqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E8XXS3gcRB/CFDnCDDaeFxy8FrIjJpMLebA9ZSdPhqY=;
	b=EJkkNxDkETgw1tPSThIa0Vg/afGnCiChi/XRANc2/nmv3GZv0IxYuslt7/NEEZoXeYNh
	 c0YRIGLDVOhMNvohcT3HQBcEmlz9tcixAQx2QdNIRXjUYc3+C4gIv268Ub9/nF2Ds2Si9
	 IIxA2PGxkJp24qjpofc3+sCEH2VClP8zGS4NJKziGGkI7Ni93ypYs8LE0LjziJlL68jkO
	 LWQNdg9utx2FRLt0BlZQT8SP/DWnqR4kegfDNhAXx0fB7//C27kuAklZ1C+ht0sLQRERg
	 Gv7jl2nBZt9jwJGQIg8OB5OMFgY9W7TW01I6K0DwgDCfack0znNhcIAqW2bJofATllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6K5xnFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8FC606A31F;
	Thu, 31 Dec 2026 12:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6K5xnFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05D211F000DA;
	Thu, 31 Dec 2026 12:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721571;
	bh=E8XXS3gcRB/CFDnCDDaeFxy8FrIjJpMLebA9ZSdPhqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a6K5xnFy0nenyRUySC6Oh+eriDwkBDAMAdhp/aWNt3Oms9+jR1yoHcvZ8EGo9hqE3
	 f7EOLF/kYbEIggPXm7M0v76T/kxOscsCUx7dnPR4dXHAAGE89BhYjAfyYvaxZEOrtt
	 q/my0wloL3g7YMD40OfdfGGa7RQqHIUVnXSu+v0RVrw057rJuZ+pp2f+vtojCWWVIL
	 0aPkSPzDBApy9WD3CcFDKiTkT7BlPBLYy8Q+zZrrR3ZsAlz/2Ae4+FpjODZdRt0p2W
	 OjrDimUGMOuzODT5B4KQWq5h07m/KFkyQafxf5uC/OjENq9+URx8wF1c+hmWMzDZLW
	 fqYXIU122wvQA==
Message-ID: <sashiko-outbox-293953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/26] fprobe: Separate ftrace and fgraph IP lists on
 module unload
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261231121228.93954-4-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
 <20261231121228.93954-4-mhiramat@kernel.org>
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
Date: Thu, 31 Dec 2026 12:52:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: redundant filter-hash updates on retry in
  fprobe_module_callback()
--

commit e29eb1b0baa5758045049c7428a41573060c97b9
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Separate ftrace and fgraph IP lists on module unload

This commit tracks entry-only (ftrace) and exit-handler (fgraph) module
IPs in separate address lists during module unload and removes them from
each ftrace_ops filter hash separately.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 5d7ca66021fc2..3acd33e8f9e8b 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -754,26 +750,33 @@ static int fprobe_module_callback(struct notifier_b=
lock *nb,

[ ... ]

>  	mutex_lock(&fprobe_mutex);
>  again:
>  	retry =3D false;
> -	alist.index =3D 0;
> +	fgraph_alist.index =3D 0;
> +	ftrace_alist.index =3D 0;
>  	rhltable_walk_enter(&fprobe_ip_table, &iter);
>  	do {
>  		rhashtable_walk_start(&iter);
> =20
>  		while ((node =3D rhashtable_walk_next(&iter)) && !IS_ERR(node))
> -			if (fprobe_remove_node_in_module(mod, node, &alist) < 0) {
> +			if (fprobe_remove_node_in_module(mod, node,
> +							 &ftrace_alist,
> +							 &fgraph_alist) < 0) {
>  				retry =3D true;
>  				break;
>  			}
> @@ -781,8 +784,9 @@ static int fprobe_module_callback(struct notifier_blo=
ck *nb,
>  		rhashtable_walk_stop(&iter);
>  	} while (node =3D=3D ERR_PTR(-EAGAIN) && !retry);
>  	rhashtable_walk_exit(&iter);
> -	/* Remove any ips from hash table(s) */
> -	fprobe_remove_ips(alist.addrs, alist.index);
> +	/* Remove each ops's ips separately from its ftrace filter hash. */
> +	fprobe_graph_remove_ips(fgraph_alist.addrs, fgraph_alist.index);
> +	fprobe_ftrace_remove_ips(ftrace_alist.addrs, ftrace_alist.index);

[Severity: Low]
Should this flush both fgraph_alist and ftrace_alist on every retry pass,
even when only one list is full?

When an unloading module has more than FPROBE_IPS_BATCH_INIT probes of one
type interleaved with a few probes of the other type, and probes of both
types remain active elsewhere, every -ENOSPC retry flushes and resets the
partially filled list too.

Each non-empty flush runs ftrace_set_filter_ips() ->
ftrace_run_modify_code(), triggering redundant filter-hash copies and
cross-CPU text-patching passes under ftrace_lock.

Initializing both indices before the again label and flushing each list
only when it fills, its probe count hits zero, or !retry would avoid the
extra passes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231121228.9395=
4-1-mhiramat@kernel.org?part=3D3
