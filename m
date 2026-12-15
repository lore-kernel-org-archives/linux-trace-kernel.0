Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360385;
	b=gRJa8zvGaCla2Y7ApTAHLI8hsaZTNOwYrm1DsnqNIWNP1updkuct+atviJBQn32KSsh9
	 aFNKP+Qt2vRu0oH7a7GwB+/Ag9sMjEjkFB+W4fIvQfRFtEGyfxYs9sf0va6bWv+5lvmwq
	 ta9xJ84FhFFRhQI+q3krl7rajtAKHnAMzHy9JckQ94ae7Kp3+zykgIpRNdAFJJ7bsXtBX
	 Ff+YIG2FwhlBdd1RnFTCdXaYNV8eKkXHYX5QYjf4j1LamU8r1wKCctYxCziP4eVUIO+mO
	 2x2WnhAZgpgbgaJ47LUdoRT7PpCouDJim6xzaH3PM5BhWLw8QHIyPq5tmvolaF1+RhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DHJZqMHe9BJ5pqF0DsEQd4vHecdoyDlNT7MOkNUh86k=;
	b=2h1Mo7rmuUQ2P9pfACby5UN3kAvbFWS9YLTAymqEAWPgdUrr7G3Z87IQrzxb7DjF8EhV
	 9gOWu0MdmVvgOokek0dDqF2y+lgXUFNpgg2Z/Izj5/uCtIheiCFVm38dkzrvbxiGqafrP
	 UVjCy2dxcGB+3tZVq8juganJSDRhye05wUtVBkvMzMyqFhYZKUu79FctJAUQu4WjAQfuO
	 YDeLSV29wSQA5gLEFHa8CTPA+9DK177GOGSZzUWassfXQ+rFZQthxEhNzLNtgc/EJTirU
	 vp4Mlj21n2UJsDyIgsRIve/QOhIBr4LPzpZwwZZ8/KX9Ys50T/fzhsB4p2ckA25vEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6fsT9DC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49CB606A324
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6fsT9DC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA331F01564;
	Tue, 15 Dec 2026 18:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360385;
	bh=DHJZqMHe9BJ5pqF0DsEQd4vHecdoyDlNT7MOkNUh86k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D6fsT9DCf12bkzBp6oosD6bNAc3ZXCPq2VGv6AdF1l1c1OalsxCjPEqfv9UINsndk
	 QKsp6LkSlbr5Nu+bLose2Zys92lZWqReGN+It2v1juROg4yRRjN0KgR9a8XYhWaYzi
	 lMwi6HrohM1ZZGhA4BXP5iVihaJV/cyCUd4CZ0FICG+Fl5bPH5SIoBcMP4KhQ1tEBI
	 h9s3Zs94jkJ8KQvhAOrMAYjjVVuDNhf5RGy5P3bxgqQZZ+iUrMEtPsNuByDIfImPVs
	 RspKuileQ/cYcNc42gTLxFgjf5sXFK0MiyCr5Lj91sg496s/V0nAbXz8KsCtFDbIHg
	 pXDJ8azyhgwdQ==
Message-ID: <sashiko-outbox-271255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 4/6] tracing: Batch tracepoint updates across
 mass event enable/disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215-tracepoint-batch-v2-4-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-4-16398b5669ca@gmail.com>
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
Date: Tue, 15 Dec 2026 18:46:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] tracing: tracing_sched_register() mixes guard(tracepoint_batch)
  with goto
- [Low] tracing: mixing guard() with goto unwinding in
  tracing_sched_register()
--

commit 98db1042a3b83ea1bdf10b2a55b36786ec9446fc
Author: Jim Cromie <jim.cromie@gmail.com>

tracing: Batch tracepoint updates across mass event enable/disable

This commit batches tracepoint updates during bulk event enable/disable in
__ftrace_set_clr_event_nolock() and wraps tracing_sched_register() and
tracing_sched_unregister() in tracepoint_batch guards.

> diff --git a/kernel/trace/trace_sched_switch.c b/kernel/trace/trace_sched=
_switch.c
> index 1bd351c1fbfb5..c1ca71797dd95 100644
> --- a/kernel/trace/trace_sched_switch.c
> +++ b/kernel/trace/trace_sched_switch.c
> @@ -53,6 +53,8 @@ static int tracing_sched_register(void)
>  {
>  	int ret;
> =20
> +	guard(tracepoint_batch)();
> +
>  	ret =3D register_trace_sched_wakeup(probe_sched_wakeup, NULL);
>  	if (ret) {
>  		pr_info("wakeup trace: Couldn't activate tracepoint"

[Severity: Low]
This isn't a bug, but tracing_sched_register() mixes
guard(tracepoint_batch)() with its existing goto fail_deprobe and
goto fail_deprobe_wake_new unwinding, which goes against the cleanup API
convention not to mix scope-based helpers and goto handling in one function.

Using explicit tracepoint_batch_begin() and tracepoint_batch_end() calls
with the existing goto labels, or converting the error unwinding, would
avoid mixing the two styles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tracepoint=
-batch-v2-0-16398b5669ca@gmail.com?part=3D4
