Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782030;
	b=cTGPPv0HZxo8xdJpja0aCRrqUR40QIWZrzEZzBvCvKUpOvOe8yZ/a+oTu1kxOrAJIPnD
	 PlY4TcA60VtODbLK4VNkRmvepLn1evWZmCBwuV6oSZVV71ZLRsZsOyTIDRyDZusu53yrv
	 S2wgAODiMsqEqv/tuNJaxuGrZI3p/5wmU5xIdj6tKMAjrkoLo7kgYaW452G+F49sws7xJ
	 W6csCF4ehsxV310FDkDKPdwWLd9lh/2wFCy2kcKAosa79ioUDePBKlwyZuICpQT3TcpHw
	 6aQckcDJQtzg8vHqXtCKW3KbnbgLEVFPi37A8iKaN1B96iu97FB7QGj/9UhUtNFyDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gKiyEe6qSZ5PBdA17jn/5OsCsA+Db+HBEv66ziOHow8=;
	b=e0pPwF9hemZi7L+cLvT+a9bw8Skoxu0eUJBBdY1t0HHRnYwMW21LrL1PdeiQI9RITlz1
	 glPZyo28PJm9tTdxtXSPOMANnPm95kUwCnmpZMA7whKLvCwZuP7l2sdY//WznXRRRPvD2
	 NcFFylZowlZNvoEWIyNiDrp3vP1wwQhGY2XogqTNXGvcMFW72c7aWqOAbQGPGNOHQK9VZ
	 iLzdQJYGn9BlBuD0A3TF9xIwrqhf4zvj0AZ4bfiTvfCHi3aCg1I6TaXmjpE2ZcITNGl+N
	 OucJMqw8dLUDbFnf3ONcTDLH5GEoPNI6Y6YnAQr6bBfvwTTyjxvFpkHZMpoUTEc39iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kklcIUNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1404606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kklcIUNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846431F0092B;
	Wed,  9 Dec 2026 02:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796782029;
	bh=gKiyEe6qSZ5PBdA17jn/5OsCsA+Db+HBEv66ziOHow8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kklcIUNpl/m/PtBy4WDT3j//RTeb2PPB7+pP9pfPQ3R7gNxVWKH5M1BGqO7Da/sPq
	 R7q5AZcJownud2ocp019XHbnW8pcDIlWpeKma6O+7TZ309+VN4+miN0J/0RziBeB/4
	 G7s+QNlg+AyscAis27s+Q8Krv6qqVaf/m3YfrgYBznqdSu+bmM0iuNDSwjqoaxsBUn
	 eDQa9p2L3qzXByNYu8OUB43uc6PbL0MUCQKDWNNP7tRESy+uQcwr11og9mxABN0k1s
	 XZvaxWQ5LK/G1ST4JxR3ZsRGkNjJrowIUO5pOo5TMTG7pyD42LXPLkIxAqZs8uICxw
	 z/CJbTSBcI7ng==
Message-ID: <sashiko-outbox-257834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] kprobes: Clear KPROBE_FLAG_DISABLED in
 enable_kprobe() when disarmed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209014332.61784-4-mhiramat@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org>
 <20261209014332.61784-4-mhiramat@kernel.org>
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
Date: Wed, 09 Dec 2026 02:07:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kprobes: enable_kprobe() can fire unoptimizing optprobe while
  disarmed
--

commit 819ab650471313d93395fa33fce4548569b72bf5
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed

This commit clears KPROBE_FLAG_DISABLED on the target kprobe or its
aggregator in enable_kprobe() even when kprobes_all_disarmed is set,
gating only arm_kprobe() on !kprobes_all_disarmed.

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> index 53bc009cd00af..01a71d5d5f031 100644
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -2835,13 +2835,15 @@ int enable_kprobe(struct kprobe *kp)
>  	if (p !=3D kp)
>  		kp->flags &=3D ~KPROBE_FLAG_DISABLED;
> =20
> -	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
> +	if (kprobe_disabled(p)) {
>  		p->flags &=3D ~KPROBE_FLAG_DISABLED;
> -		ret =3D arm_kprobe(p);
> -		if (ret) {
> -			p->flags |=3D KPROBE_FLAG_DISABLED;
> -			if (p !=3D kp)
> -				kp->flags |=3D KPROBE_FLAG_DISABLED;
> +		if (!kprobes_all_disarmed) {
> +			ret =3D arm_kprobe(p);
> +			if (ret) {
> +				p->flags |=3D KPROBE_FLAG_DISABLED;
> +				if (p !=3D kp)
> +					kp->flags |=3D KPROBE_FLAG_DISABLED;
> +			}
>  		}
>  	}
>  	return ret;

[Severity: Low]
Can clearing KPROBE_FLAG_DISABLED here allow a disabled optprobe on
unoptimizing_list to fire while kprobes_all_disarmed is true?

When disable_kprobe() disables an optimized kprobe, unoptimize_kprobe()
queues it on unoptimizing_list and leaves the jump live in kernel text,
relying on kprobe_disabled(&op->kp) in optimized_callback() to suppress
opt_pre_handler().

CPU0                                CPU1
disarm_all_kprobes()
  lock(&kprobe_mutex)
  kprobes_all_disarmed =3D true
  /* skips p: kprobe_disabled(p) */
  wait_for_kprobe_optimizer_locked()
    unlock(&kprobe_mutex)
                                    enable_kprobe(kp)
                                      lock(&kprobe_mutex)
                                      p->flags &=3D ~KPROBE_FLAG_DISABLED
                                      unlock(&kprobe_mutex)
                                    <executes p->addr>
                                      optimized_callback()
                                        opt_pre_handler()
                                          <-- fires while disarmed

Until kprobe_optimizer() finishes do_unoptimize_kprobes() and disarms p,
any CPU executing p->addr can run kp->pre_handler() even though
kprobes_all_disarmed is true and enable_kprobe() did not arm it.

Forcibly unoptimizing and disarming p when kprobes_all_disarmed and
kprobe_queued_unopt(p) are both true in enable_kprobe() (or in
disarm_all_kprobes()) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209014332.6178=
4-1-mhiramat@kernel.org?part=3D3
