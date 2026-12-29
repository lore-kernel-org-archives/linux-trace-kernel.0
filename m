Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564254;
	b=AA3x7k4bqHT44P+Nb/jk/elmIx8U9dbayxBLKfqU0DenCPmz65DuesH2WL9Im6spash2
	 vsUCFWYv6TZ2IF1yibZThsAGfE9rWZTlU/PHscLLjDidOm10i/N68IZnN2saiEwiLHOYT
	 6UueBP42XztNRWTGl3UDRHHiSFO/yZOlOr+GwJJAJejg8mm/5Cmaohip7H0DVOsPVWBA1
	 bHoQPIq9BboVRc14uMIhjekuOQFUrhGFqQsweHKf3dp+1N6zLQXEDjnrU+azKry01WOQU
	 FA97zNA/6/Sput/mNdvXma01erGedcA83GOh8Sb772qQJ/anxdnTaSWrHDHAYyhwrxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VnqA99v/DK+7BoM4QO8xGtxIpln7YM80smBefdYJpM0=;
	b=G9EfncA6IdwNtSaPhDK7k2e7g/W0GRPG9sHmQT+hBh5g9b5a8BKGbmoqLeN08pOgBkh1
	 Nq89anvn2nfBh046fzg/tkZjoEZ1NYWph3EL8mFjOCFNqVWyh+DdBe+GfCu9vIZeXZmML
	 7hv8tR4wc9DRFjhYcxrE8hyUV8qXqNdHk/slrhR3LJJPfgpptk0PTUM76YrGoWGvvUTqx
	 P3VRF3Rh2rKbGvg24Cragzo6D30yTzu9BbmCPkuhtRbakWa1iEbcIW6U4vgi2YQZwUzrK
	 WzrszfrOC/7GbUyoCD5pxxRV+o9HUk+QR5ErY9Jh7gF0DADrD2QlyWJfSMZ2AliesfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBBiQ0ER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEC6606A31F;
	Tue, 29 Dec 2026 17:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBBiQ0ER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 621761F000D9;
	Tue, 29 Dec 2026 17:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564253;
	bh=VnqA99v/DK+7BoM4QO8xGtxIpln7YM80smBefdYJpM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VBBiQ0ER0Hw7Zm93TIMP+Qp2gefO+D1ji2gSL+vo2TagwsfAfF0AzJX8YBQSXtRzz
	 hdSrFn28B+MpebGHZKGKyVPJnc5uMCDmfufBkHyHltxW6mEm6E6/QNsLgdsX+eQDcS
	 /QK1E0lkwt6+lqk5M5U/9ocCQSlL07p5+0jiHIVOcHLpLX0OxrkJDa+/XH5VqciJj1
	 uS0Tu8Gh1uzpR+GhJxYVAUFpx3GHqnkLNqkRqTbwQhZR3T2ovlYd8GcZiupDpAkKdB
	 LblxPt3v1Ud4T7O5997ruzkN8V+7GaBsOLQSe7qEmPRGb4k6yhEZjfKmdf4RQVOYqU
	 M3l7cZ/jwj3JQ==
Message-ID: <sashiko-outbox-291898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/26] tracing/fprobe: Fix module COMING/LIVE races in
 tracepoint_user lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-9-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-9-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:10:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing/fprobe: full tracepoint rescan on every
  MODULE_STATE_LIVE event
- [Low] tracing/fprobe: tracepoint_user_find_get() can return unpinned
  module IP
--

commit 97726ae27fa28d1bd4ab58fde05ac0957b1b27ed
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup

This commit inserts or looks up tracepoint_user under tracepoint_user_mutex
before searching modules, skips coming modules in find_tracepoint(), and
binds remaining unregistered tprobes on MODULE_STATE_LIVE.

> diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
> index 35915fdb2a5c6..51a6748bdb3b0 100644
> --- a/kernel/trace/trace_fprobe.c
> +++ b/kernel/trace/trace_fprobe.c

[ ... ]

> +found:
> +	/*
> +	 * Search outside tracepoint_user_mutex to preserve lock order:
> +	 * tracepoint_module_list_mutex -> tracepoint_user_mutex.
> +	 * Coming modules are skipped here and bound on MODULE_STATE_LIVE.
> +	 */
> +	tpoint =3D find_tracepoint(name, &mod);
> +	if (tpoint) {
> +		ret =3D 0;
> +		mutex_lock(&tracepoint_user_mutex);
> +		if (!tuser->tpoint)
> +			ret =3D tracepoint_user_register_again(tuser, tpoint);
> +		if (!ret)
> +			*pip =3D tracepoint_user_ip(tuser);
> +		mutex_unlock(&tracepoint_user_mutex);
> +		if (ret) {
> +			tracepoint_user_put(tuser);
> +			return ERR_PTR(ret);
> +		}
> +	}
> =20
> +	*pmod =3D no_free_ptr(mod);
>  	return tuser;
>  }

[Severity: Low]
Can tracepoint_user_find_get() return an unpinned module IP in *pip here
when tuser->tpoint was already bound to a different module than tpoint?

Non-exported tracepoint names are not globally unique across modules or
between built-in code and modules.  If a coming module M1 binds
tuser->tpoint while tracepoint_user_mutex is dropped, find_tracepoint()
skips M1 and can return a same-named tracepoint from built-in code or a
live module M2:

CPU0 (enable tprobe)              CPU1 (load module M1)
tracepoint_user_find_get()
  insert tuser, unlock mutex
                                  __tracepoint_probe_module_cb(COMING)
                                    tuser->tpoint =3D M1's tp
  find_tracepoint() -> M2's tp
    pins M2 in mod
  lock(&tracepoint_user_mutex)
  *pip =3D tracepoint_user_ip(tuser)  <-- M1's unpinned IP, mod =3D=3D M2

__register_tracepoint_fprobe() then registers tf->fp on M1's unpinned
probestub while holding a reference to M2 (or NULL), breaking the
live-and-pinned IP guarantee and allowing M1 to unload with tf->fp still
registered if another colliding module rebinds tuser->tpoint before
__tprobe_event_module_cb(MODULE_STATE_GOING) runs.

Checking tuser->tpoint =3D=3D tpoint under tracepoint_user_mutex before set=
ting
*pip and transferring mod to *pmod would keep the IP and module pin in sync.

[ ... ]

> @@ -1121,6 +1135,24 @@ static struct notifier_block tracepoint_module_nb =
=3D {
>  	.notifier_call =3D __tracepoint_probe_module_cb,
>  };
> =20
> +static unsigned long tprobe_bind_live_module(struct tracepoint_user *tus=
er,
> +					     struct module *mod)
> +{
> +	struct module *pin_mod __free(module_put) =3D NULL;
> +	struct tracepoint *tpoint;
> +	unsigned long ip =3D 0;
> +
> +	tpoint =3D find_tracepoint(tuser->name, &pin_mod);
> +	if (tpoint && pin_mod =3D=3D mod) {
> +		mutex_lock(&tracepoint_user_mutex);
> +		if (!tuser->tpoint)
> +			WARN_ON_ONCE(tracepoint_user_register_again(tuser, tpoint));
> +		ip =3D tracepoint_user_ip(tuser);
> +		mutex_unlock(&tracepoint_user_mutex);
> +	}
> +	return ip;
> +}
> +
>  /* module callback for tprobe events */
>  static int __tprobe_event_module_cb(struct notifier_block *self,
>  				     unsigned long val, void *data)
> @@ -1129,7 +1161,8 @@ static int __tprobe_event_module_cb(struct notifier=
_block *self,
>  	struct dyn_event *pos;
>  	struct module *mod =3D data;
> =20
> -	if (val !=3D MODULE_STATE_GOING && val !=3D MODULE_STATE_COMING)
> +	if (val !=3D MODULE_STATE_GOING && val !=3D MODULE_STATE_COMING &&
> +	    val !=3D MODULE_STATE_LIVE)
>  		return NOTIFY_DONE;
> =20
>  	mutex_lock(&event_mutex);
> @@ -1149,6 +1182,13 @@ static int __tprobe_event_module_cb(struct notifie=
r_block *self,
>  		    !trace_fprobe_is_registered(tf) &&
>  		    within_module(ip, mod)) {
>  			WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
> +		} else if (val =3D=3D MODULE_STATE_LIVE &&
> +			   !trace_fprobe_is_registered(tf)) {
> +			/* Bind tusers added while this module was still coming. */
> +			if (!ip)
> +				ip =3D tprobe_bind_live_module(tf->tuser, mod);
> +			if (within_module(ip, mod))
> +				WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
>  		} else if (val =3D=3D MODULE_STATE_GOING &&
>  			   /*
>  			    * tracepoint_user_within_module() does not work here because

[Severity: Medium]
Does tprobe_bind_live_module() rescan all built-in and module tracepoints
on every MODULE_STATE_LIVE notification when deferred tprobes are pending?

__tprobe_event_module_cb() calls tprobe_bind_live_module() under
event_mutex for each unregistered tprobe with ip =3D=3D 0, even when
mod->num_tracepoints is zero.

find_tracepoint() then walks every built-in kernel tracepoint and acquires
tracepoint_module_list_mutex to scan every tracepoint of every loaded
module without early exit, only to discard matches where pin_mod !=3D mod.

With deferred tprobes enabled across many module loads, this does quadratic
O(M^2) string comparisons while holding global event_mutex and
tracepoint_module_list_mutex, stalling concurrent trace event operations.

Returning early when !mod->num_tracepoints and searching only mod's own
tracepoints would avoid the full rescan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D8
