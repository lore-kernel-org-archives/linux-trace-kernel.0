Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744836;
	b=gkgDLfoOZeWbqoX/XEZDC1ZyD07tlvIv6PyivlaC1Knz19YFv8nDytEZDheW3bWAzu9f
	 +p+2T883b8bfZZsM074DOmSDUwDpDbMVcg46RpTFARvq4gzIY/kiySuRh+xhKdgFrlqsp
	 Qwg3X8pq5hnDicri3yJE325RkI+Vat3b4rksp5xlPqHOEoDIImWt/pQRzp4taRgayv8OW
	 J5dOzCn9y/AloI0YcVo2vyOwn34S3hWrziKEpaZE0l0afZ+pdWLlAwQPTGrH+5RERCsYo
	 fJiF5PGwWpsbVbdTSWk2pRsdMJ9Gtkb7k8sbgjRe8dq4Z24bZncvRfG5pNQrHozUV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yD69fuT+uAQOPzfQP70fwFeJ3Sq7JBBN9Djse559f7o=;
	b=1gUfgEFvncoCscUSMes4OQJf41Hg4XmbQiUtk7nvZepxxQ5mB0mvptAdckjYQK0PoLCz
	 olsbYELMJZ+miyMPd2FAeACEPkENG8qFjb6CasI75e2563RK1wgA7CMVLcw6LJrRARmDD
	 yZ04ApQJci/cUZDRWY4l9V8hANMTHZTzFvlmG3rlXy7a8knyr5INvINKdubvI4p3Z3sAv
	 FZMQtG4KEZ3SDLf5ZxoWyxvm8IChrd7pT75wiyfnsAJT1IPP5qyg3hb/mcqdQAlt37qPO
	 6nm4SDEdAQ9bfX4Zp4vobCOwGAYopKYVG/EYuGv++mO9EiPG7xAczLSDtWif8JCoEQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4guYFvT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A22A606A31D;
	Tue,  8 Dec 2026 15:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4guYFvT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854891F0092B;
	Tue,  8 Dec 2026 15:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744836;
	bh=yD69fuT+uAQOPzfQP70fwFeJ3Sq7JBBN9Djse559f7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C4guYFvTFRW2hu8bmgtPEgYyujgMWK0YW7GxGq47tuUVtwA6eADlxGcXCQX6+3x0Q
	 kv27Y3GEeSKaNPG+xhDLxo1aTgywR7U0QW8Fbbizs6duUV/7V3JM7dgUTcsqO+wC58
	 T4GmKpTmctI3K5+qc9Z1iUcMuMXB31QZSPOZvPihmqt6saP6WHw6QhX+BNulZKNDRL
	 qGiHgsWEdW33MFM+8oiQTnk8/b+7PLhjoJIEWOBOIFoyeRdp+zt3tgYFywZ1uMAS6Z
	 QmxRv1VDcquTjadem3wZTImb38xIE6TOmHrazaguwtZTHhKxQUe0Mvo9zPku3jAIYS
	 qJagVJWQKbrSw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Jiri Olsa <jolsa@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, x86@kernel.org, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 03/31] kprobes: Add enable_kprobes to enable multiple kprobes at once
Date: Wed, 09 Dec 2026 00:47:11 +0900
Message-ID: <undine-1796744831961907579-207b5deedc0b9477@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202123035.10335-4-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-4-jolsa@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed,  2 Dec 2026 13:30:07 +0100, Jiri Olsa <jolsa@kernel.org> wrote:
> [...]
> CONFIG_KPROBE_HASH_BITS=10 it is 33x for 1000 kprobes, but only
> 2.7x for 20000 and 1.3x for 50000, where the hash chain walks take
> most of the time.
>

Nice improvement! 
Basically, looks OK to me. But I have some comments below.

> [1] https://lore.kernel.org/bpf/20261109195827.1091410-1-jolsa@kernel.org/
>
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> [...]

> diff --git a/kernel/kprobes.c b/kernel/kprobes.c
> --- a/kernel/kprobes.c
> +++ b/kernel/kprobes.c
> @@ -417,6 +417,20 @@ static inline void copy_kprobe(struct kprobe *ap, struct kprobe *p)
> +/*
> + * Architectures can put the breakpoint without waiting for other CPUs
> + * in arch_arm_kprobe_nosync() and do the wait for all the breakpoints
> + * at once in arch_arm_kprobes_sync().

This is not a good function naming. This seems like "sync version of
arch_arm_kprobe()". But actually it is "sync the previous no-sync version
of arch_arm_kprobe()". Thus it should be renamed to
"arch_sync_kprobe_arming()".

> + */
> +void __weak arch_arm_kprobe_nosync(struct kprobe *p)
> +{
> @@ -1499,17 +1518,27 @@ static int prepare_kprobe(struct kprobe *p)
> + * CPUs and the caller needs to call arch_arm_kprobes_sync() afterwards.
> + * It makes no difference for ftrace based kprobes.
> + */
> +static int arm_kprobe_sync(struct kprobe *kp, bool sync)

Also, this is not a good naming. This leads misunderstanding that
"arm_kprobe() is async, arm_kprobe_sync() is sync" and "why need @sync for
arm_kprobe_sync()??".
You can make it "do_arm_kprobe(struct kprobe *p, bool sync)" for internal
use. And make wrappers "arm_kprobe()" and "arm_kprobe_nosync()".

>  {
>  	if (unlikely(kprobe_ftrace(kp)))
>  		return arm_kprobe_ftrace(kp);
> @@ -2803,8 +2835,44 @@ int enable_kprobe(struct kprobe *kp)
> +	for (i = 0; i < num; i++) {
> +		ret = __enable_kprobe(kps[i], false);
> +		if (ret)
> +			break;

If this loop handes massive multiple kprobes, this loop can still take long
time. Maybe you should call `cond_resched()` in this loop to avoid lockup
detection.

> +	}
> +
> +	/* Sync also on error, some breakpoints might be already installed. */

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
