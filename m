Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927676;
	b=ODJNXRl0LyYh2O3Ep8egstqhHmkgFZtaR3+AV4ZVzBn6J+Q3TUGxePr4XL+LPQqTa69j
	 3j2dkDnZ+bsB8d8JyxQlhT4XFcleACbg305ew25LuVTvOqovFaCW2w+ZZTJJLDJIanORr
	 dVyiKAly6NfJVi7F9aCnxLSUSvbIxkmvTjOL0JPDSfjcDA1ZYSYZGTp+HuKKDHaie5CE5
	 pIFUw/cPMmTu73KnkrOELDMeYWYYuFom0yUk+vYi7cgn7IySmfwVAVRbJ3XxEG8NYtxDi
	 08fEN6nsxyfbauGujWbtlUefXsrxaBiORIROGm7lY+/2JxEcC29Fh+ekulkn967FkVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VCeE3d+bi7umfHbh7yqN9HrGqXyb5JW1K6pkx6wcBn4=;
	b=cIvDQE55yiY4Om5ys8H292tWak9+/vrvzgi4+n3+TQZbuutheJ/dPkOysVSistlhGOzo
	 8/IjPFV6ubtddYNZ9DeRozsipo4duichpO8d6s6QyjbdZk6Mbj2mnYfqt1JHT0Z+dOneV
	 aPUrob9qonushaOQWMB08md/QPsUNOAE/uzQ5GUUtMz10sectxlG3Ew06sWPbEYYZcmRD
	 5k0pqAmRC+CS1th7cAQuNzeSDkbVaFVLoc6DdIlFc0KCCH9xovfgk9gBqtXwdKoyrFWPr
	 +GJyPTBLThsz7xFMnA2oGtfCF+pxee0oplVusVg+vn/7hdCi/j4uPgdiqvhETkYOR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpwXtPBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3812D606A31A;
	Thu, 10 Dec 2026 18:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpwXtPBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5E61F0092B;
	Thu, 10 Dec 2026 18:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927676;
	bh=VCeE3d+bi7umfHbh7yqN9HrGqXyb5JW1K6pkx6wcBn4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dpwXtPBOQzGJ5bXgTrOE1bwKJaoVoWLhDwcIjzczNK0XuL6CWQermjm2lmUxpxSf/
	 JnSjBXV1emFKyH3Y2jLz9SZicgT5QK55s/SfsazVbxjRL0c/EA0t9dssl4olFZbZT3
	 VmBYiAAsTiboSAiosiE3/lvWo4YRHVzK9FJCKIoN6HGvhjEkNbR/HhjyUaq+9R9S0h
	 c1tXnsDGlEq1AN7EPnBJKFUHcON3Tjh5UqdLjre8WJQXrEZUvpjJ6sOW586hHAUmFp
	 i2m8OehlPnnO64nLMU0g4HVXElJUsOil9QdP4NTVZdouKcxi4dyL9btqTHiL1uKybq
	 0v5OiOOGVcXPw==
Message-ID: <sashiko-outbox-261856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] tracing: Skip get_lock_parent_ip() for untraced
 preempt toggles
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261210181625.434538-4-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
 <20261210181625.434538-4-s921975628@gmail.com>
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
Date: Thu, 10 Dec 2026 18:34:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: tracer_*_on_active() ignore trace_type and
  opposite-tracer state
- [Low] softirq: unused-but-set parent_ip in __local_bh_disable_ip()
--

commit 10480aaa5f937081184e7cf08c008f4efa0e2d23
Author: Yiwei Lin <s921975628@gmail.com>

tracing: Skip get_lock_parent_ip() for untraced preempt toggles

This commit adds trace_preempt_on_active() and trace_preempt_off_active()
helpers so preempt and BH toggle paths skip get_lock_parent_ip() when no
tracepoint or preempt latency tracer is active.

[ ... ]

> diff --git a/kernel/softirq.c b/kernel/softirq.c
> index 7fc2200392cdf..f4f61505c70aa 100644
> --- a/kernel/softirq.c
> +++ b/kernel/softirq.c
> @@ -414,10 +414,15 @@ void __local_bh_disable_ip(unsigned long ip, unsign=
ed int cnt)
>  	raw_local_irq_restore(flags);
> =20
>  	if (preempt_count() =3D=3D cnt) {
> +		unsigned long parent_ip;
> +
> +		if (!IS_ENABLED(CONFIG_DEBUG_PREEMPT) && !trace_preempt_off_active())
> +			return;
> +		parent_ip =3D get_lock_parent_ip();
>  #ifdef CONFIG_DEBUG_PREEMPT
> -		current->preempt_disable_ip =3D get_lock_parent_ip();
> +		current->preempt_disable_ip =3D parent_ip;
>  #endif
> -		trace_preempt_off(CALLER_ADDR0, get_lock_parent_ip());
> +		trace_preempt_off(CALLER_ADDR0, parent_ip);
>  	}
>  }
>  EXPORT_SYMBOL(__local_bh_disable_ip);

[Severity: Low]
Does parent_ip trigger a -Wunused-but-set-variable warning when
CONFIG_TRACE_IRQFLAGS is enabled without CONFIG_DEBUG_PREEMPT or
CONFIG_TRACE_PREEMPT_TOGGLE?

When both are disabled, current->preempt_disable_ip is compiled out and
trace_preempt_off() expands to do { } while (0), leaving parent_ip set
but unread.  That warns under W=3D1 and fails the build with
CONFIG_WERROR=3Dy.

[ ... ]

> diff --git a/kernel/trace/trace_irqsoff.c b/kernel/trace/trace_irqsoff.c
> index 4b81ababfec62..1bc26b3d744c8 100644
> --- a/kernel/trace/trace_irqsoff.c
> +++ b/kernel/trace/trace_irqsoff.c
> @@ -705,6 +705,16 @@ void tracer_preempt_off(unsigned long a0, unsigned l=
ong a1)
>  		start_critical_timing(a0, a1);
>  }
> =20
> +bool tracer_preempt_on_active(void)
> +{
> +	return this_cpu_read(tracing_cpu);
> +}
> +
> +bool tracer_preempt_off_active(void)
> +{
> +	return READ_ONCE(tracer_enabled) & TRACER_PREEMPT_OFF;
> +}

[Severity: Medium]
Can tracer_preempt_on_active() return false positives because tracing_cpu
is shared with irqsoff and preemptirqsoff?

When irqsoff or preemptirqsoff is timing an IRQ-disabled section,
tracing_cpu is 1, so every outermost preempt or BH re-enable such as
__local_bh_enable() still runs get_lock_parent_ip() before
tracer_preempt_on() discards it via preempt_trace() and !irq_trace().

That puts the stack walk directly inside the timed section and inflates
measured latencies.  tracer_hardirqs_on_active() from commit "tracing:
Skip CALLER_ADDR1 for untraced irq toggles" has the same issue in reverse
for spin_unlock_irqrestore() under preemptoff or preemptirqsoff.

Checking trace_type and the opposite-tracer condition alongside
tracing_cpu in both helpers would avoid these wasted stack walks while
still closing sections that were already started.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210181625.4345=
38-1-s921975628@gmail.com?part=3D3
