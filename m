Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601268;
	b=1/5hFogenDkdWMpn8CA96ReHJaxj482n+qp8l1YSh5u8X1d8khq8OQCm0INK0//1rhM8
	 S3pyEr2K+Igk7454hiqodLOpC3ck49uwdGShg3RtJ8HJsHVTf7i1Rsam8JWddrDZWmMBa
	 ZkvkpMoPi5l0v/lpsHDSXRQ0LbI0/hJoCP0zMe79MRVFFupNKmymWkYLO4nyEveVYnpJz
	 3vdnIS98DjFq4tRWmrW02MpXx5z1Q+AGJTjjww2SfiIDiXAlNxranrxgTa/TqBohHU0EW
	 umWvXUScilK9/PxtrDsroxV3wtRury2Sy/Jo7oLk56WMjPMCDJ/gDJlZZ00o293C7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a7z0Mzfr1ia9Zfy3J/aembbzA7GhjlJ4rFZTTvLwikw=;
	b=cx+zUy7A88Tm/sX4fp1hvWLZz5Rw72NvlAYVU4Ykg+Jvk1fcBykY5LCiOGutuqDABAdT
	 o0o+i5t5U7E2hTJybqWr51bgy3+R5qyDLZAQwTQeHJEVCGKAsNJXZtiK8iLN2ibxZPTzB
	 P+oReLFrMI3jPlFdLINhRwoWl4yHhwePdhQQPUKyVn2gaWdcuvkplfWO8rDoMuxtct2zP
	 X8ZF1q05wYU74zcFkIYFbK6/9FyiEsxD2PA5Z7Q1g6V+fgQXzl1XtkQjzt3IVbGVZJ/LE
	 M0Jwp52l8+2MC8vP7L/iHPkapsSxQwgtOoTlBcGPpfJdSUuT5rOPagbsjEFD9GiaTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeTgGq3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCB2606A33C;
	Sun,  6 Dec 2026 23:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeTgGq3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6B91F0092B;
	Sun,  6 Dec 2026 23:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796601267;
	bh=a7z0Mzfr1ia9Zfy3J/aembbzA7GhjlJ4rFZTTvLwikw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AeTgGq3Yj78wYrvMVlQAVBIyXnfFaWfr/am7CCbvmNXqe9ZJ49PfwgV4qlYARLL5f
	 Ddwznac+FKoijL3Fi6QghhvRGIpUy+IpB+mQ7N897yGedh+XDgbYMn+7g4bZwAy8AU
	 h00XqdosO2NPSYHVJU8IOdoUGTYDjEHdxXbkgRHFD9oMX5EWvjmtsHlnYt/05Zi/z8
	 NtXljJvBK0K8JUnA9AzPPtKgvXjL8I2y4cBBC+LGhAhi3YzAGVsbtS00/PZQo2DIRO
	 lCKohKptf6TG1pJtQL06O2DrGsTCzkzex/F0KIQh+RB+sVIk0t0yDosRddLRYOayg+
	 ee7rfAqHGPXZw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: oleg@redhat.com, peterz@infradead.org, andrii@kernel.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] uprobes: avoid postponing return-probe SRCU lease expiration
Date: Mon, 07 Dec 2026 08:54:23 +0900
Message-ID: <undine-1796601263924623035-7ee9be744ff0bc87@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261124091252.567037-1-thnkslprpt@gmail.com>
References: <20261124091252.567037-1-thnkslprpt@gmail.com>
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

On Tue, 24 Nov 2026 11:12:52 +0200, Avi Weiss <thnkslprpt@gmail.com> wrote:
> prepare_uretprobe() reprograms the per-task return-instance timer on every
> successfully installed return probe. If a traced outer function remains
> active while nested traced calls arrive more frequently than the timeout,
> the shared timer keeps moving forward and the outer instance can hold its
> SRCU read-side lease indefinitely. This delays unrelated synchronous uprobe
> unregister operations that wait for the same SRCU grace period.
> 
> Keep the first pending expiry by arming the per-task timer only when it is
> not pending. prepare_uretprobe() is the only rearming producer for the
> current task's timer. Order return-instance publication before the pending
> check, and order the timer core's detach before the callback reads the
> return-instance list. These full barriers prevent both sides from missing
> an instance at the expiry boundary.
> 
> Fixes: dd1a7567784e ("uprobes: SRCU-protect uretprobe lifetime (with timeout)")
> Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>

This looks good to me. Let me pick this to probes/fixes.

Thank you,

> ---
> v2:
>  - use timer_pending() and add_timer() for the per-task single producer
>  - explain the actual store/load ordering for the full barriers
> 
>  kernel/events/uprobes.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index caf444762a27..838e0080ae1b 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2052,6 +2052,13 @@ static void ri_timer(struct timer_list *timer)
>  	 */
>  	raw_write_seqcount_begin(&utask->ri_seqcount);
>  
> +	/*
> +	 * expire_timers() calls detach_timer() before invoking us.
> +	 * Order its pending-state store before loading return_instances.
> +	 * A publisher that saw the timer pending must be visible here.
> +	 */
> +	smp_mb();
> +
>  	for_each_ret_instance_rcu(ri, utask->return_instances)
>  		hprobe_expire(&ri->hprobe, false);
>  
> @@ -2304,7 +2311,16 @@ static void prepare_uretprobe(struct uprobe *uprobe, struct pt_regs *regs,
>  	ri->next = utask->return_instances;
>  	rcu_assign_pointer(utask->return_instances, ri);
>  
> -	mod_timer(&utask->ri_timer, jiffies + RI_TIMER_PERIOD);
> +	/*
> +	 * Order the return-instance store before timer_pending() loads
> +	 * the pending state. Either the callback sees this instance or
> +	 * we rearm the timer.
> +	 */
> +	smp_mb();
> +	if (!timer_pending(&utask->ri_timer)) {
> +		utask->ri_timer.expires = jiffies + RI_TIMER_PERIOD;
> +		add_timer(&utask->ri_timer);
> +	}
>  
>  	return;
>  free:
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
