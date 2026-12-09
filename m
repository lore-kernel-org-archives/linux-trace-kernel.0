Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796824599;
	b=gNvu/Y8Ut3LwMNMCnOpQtTw84DQgzxqOooM+9lr+11jwtuc5zzblN4a3TAyjPCf1AKka
	 yvSGYknpZQ22rRhNUU3qM2AOU3uOfHvF1Y5h8YKO+PGTwgGvHcgOk6tmzg3Vfij9GNiG6
	 hMDKXITEjwt2LFnnE9FuH+7wvuWH4EDilfc8ouzqPsO340lqe37lWNgM9efAK1Xzprpqu
	 cARbRKICulhV556PbE7XstSMb2tFi8YPKV2r5StHhot/2oHa7em3giw0a8j+Z3o8+nbkB
	 OTDtVla1FORltU653WSbvznL3kpMSq2lwLpLxftwNBF8pEC7MJOrkWwGh8K1R4T7geA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
	b=kgCqY9ry64wVa59X4Jgg5sKTOLaG5Sjjn4/6mzstRJbHxOiRzZcudLxqfkRgd+ROEQJn
	 mc7soRBQL0y+9mtpnByclCaA0ksSt/PLpaf092aCYiY2YxR5ugzWcW1dZojP0uNB6DEgO
	 eXZu28GSatBCA8y1rS1j+3lUWvMAZe1gFzI1QNgoEY5u0xDr588jFtHeHyEXji+k4KNnQ
	 4G3HLiFRapiBRz2SBUdhS5TuMkGiwWl3I7M9eckF5YjfsPB+KHOOPR/M+6fdVYR7Btoux
	 KBMS29mtIGTjPHhVDlkxgyrTEMlKtEKL/n7JjAXLKEbeTWIUvRJYAsPf174fx/r94Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNcIMbCH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A49E606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A49E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tNcIMbCH
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e18369c8so5013467b3.2
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:56:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796824598; cv=none;
        d=google.com; s=arc-20260327;
        b=h6vs/YTXXXrhT6Ij3dT2tlMmct9S8zGtWQIi03ME8F8XupuwvY78PgG/7HE8rd95aZ
         1OH6ow6Xf4tVWjOcyZq/Q703fTes7w7z3swNvbQKs+heabiSSQfV2jT13MoZIO1bhHaU
         1ZD2BOzvBB6ctornuhuJ2Gte81D6uMt849o3KQYi/y8LzPj5aHeJJTtUwgMqRwqwFSJC
         zUg9a8iq9Yy/yIajLVevlEyPY9/h8WETqExBkEgsrn0JRgsuwY/Hl9Wf7ik+SptAbmDe
         pw7iVkJ36+9Y9lw/EU6A5lUiaxViKg60OjmymknlhED11q1fgk3YS++dANflJlIn+d5/
         j5rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
        fh=bzS4lM/aJPXUVVzM7ZXP2ar0QUo2xn/bvWtI5toWN9Y=;
        b=N3PF8gf5j8YBVsMzzHrBsmMBFAhigUYXGVGxzsoe0GKnKRnd0xvc8tgyAbSomKB7qr
         LQLEMGfyIrwnlG6LCPURx1CPiLzlI6Ase7aqMccW94RZEn716UmTFLJR9gzklvI71v9I
         n5P0yMhcv/tN/55J8MfpDwwzOD9DH5jfjtWGFcy9AS9d3irc7qC1bXVEE5mqBfMhykOT
         Eg3GvgntuveN/hAtw8RsuMwTT8Of1+54OO/nL2NKITgWsnQ2/ya/UYhUgp+BbIv69QtF
         yskWHUFjQPsvYrozHinhQFRVEjCnO2YI60EZt/Kpxe3xt5C5wcQJQ2YXbw+HU77uz4Q/
         nlxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824598; x=1797429398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
        b=tNcIMbCHRqfrwfU3+eOomaWuOUyLAcLrBGVPHQFeVzzU1I+EHl9pYQu4JksFjc/0NY
         JFdffIUqNNXS94LFNjFI1KNXbgHUsiqjXGBST7VCNNznyPps/m9oN+UVFV6qTbX8N4ko
         wU1I0s22jFT/DTWfHHRgixPjPeuPxYU5qvuvpT26y9RlDM0iVC1/u95PhXifxskwRdkp
         4v/moCVgu8dEBXFNdqvJARwDNYQH3SQpmOahyjb7HTr+6+x2TxMANmSuWfO8kpCntZFj
         hwWD/TRCUoqi8xBsCRxTpF0EeWzOsy3ta9X3x2u5U6ChjxvpcVAgXJpCy8TI4O31AasA
         aXNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824598; x=1797429398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=klcQiPZ/P/ufb2qr6i2SJE6Y6K4gC1+JmnxAwLvBL0U=;
        b=s0tUl3Rt4q2z5FXYf+x9Ew4rLZTvT4GRFside6nm6KI3Y0fYGv74ZtlLEcZYkHTPBX
         Ur+maDX49djO46d2nd4jLM4hd0xwi5W0/h5yfynccQ4Lo8VvlNW2s7Si3l0cy15zwc5A
         z+gaHlv0QXJazGaAk1ZbzveZoZxppf6UoSe9jeEFHLmtMx8T0+uwICLEV+CKwk5JXj+Z
         tQwcl8GpYBmnaH2pktROgYUfhyrEWq+CMxl4TAkNE0Ie8aFfnGkzAa9a8zpQHAoxuvPW
         Igxbbmq2rXsHnQp8l5YDboP8WwgvE/+kjaSr+GU3nzAidvxgjnkNBFqA0GzDd1sgNPKp
         y6Eg==
X-Gm-Message-State: APuU4Z9FJmRZi59r90kl/6iRFtCSho5y87/UyitvvWMUdZRmRvLjzBjv
	ipXfp8nJQp7VIJMl6KyPNIrzIVEYfGQdgjkHa7ul5oKH53aNJTONUgkOteMvSjvV6pccM9A6+2s
	IiBBt31o1mRkvYdzYN/UQ71RFPF6SG4BaPqOesxU=
X-Gm-Gg: AZFdTZepo7WPPqCbkdmpw+Fbwpp1xsqvpfx9t3l713HPzDbudm5U/LNQXfChMhE2nKQ
	yq7myJkTEedUKrb75s2Gqiye/So+IyfYeIQt67gTH65HXtb3huFeEUQojeLrGa/aNS6zzb9mxCc
	LtSgrz3KQy830u8B4SrNjtdEO50ADCayiwQpKZEJTwtbzophUHN5hOkMLTZYZ7M+SSC0DsFMJzH
	5Z8ry/nfp562ucQchQ4nRQCn2VplBp6ox9HX5sIh7lPuq1o+rNexmSriSafYA/NDiLuCpsUNtrs
	v8ZmWVc/BDKes7ONv6pD5HjoEGQAgqlXir4QsnY+9PDRZv3NpZjb9QrKZJphKsJB2jvzbO3P+u0
	JsD03Skt+zc1xbn1AXt126grB+Ksx9BzHnwVP
X-Received: by 2002:a05:690c:dd3:b0:8b5:f6a2:3b94 with SMTP id
 00721157ae682-8b73588c241mr10351407b3.8.1796824598304; Wed, 09 Dec 2026
 05:56:38 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com> <sashiko-outbox-258588@kernel.org>
In-Reply-To: <sashiko-outbox-258588@kernel.org>
From: Roman Storozhenko <romeusmeister@gmail.com>
Date: Wed, 9 Dec 2026 14:56:27 +0100
X-Gm-Features: Aa3M54qfDzTWbFysc2LE1U0e3JFQyCWgRPSnnzeiigGdK-deBqXQe2mHcPXlNMc
Message-ID: <CALsPMBPkVE5WaM7-yVvQ+x6m3AsaT8JMaLgRpM2cyyBDCs+-+g@mail.gmail.com>
Subject: Re: [PATCH RESEND v8] riscv: mm: Trace TLB flush requests
To: sashiko-reviews@lists.linux.dev
Cc: linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review.

Both findings look valid. The perf permission callback should
account for inherited events, and the target_cpus description
should cover batched invalidations.

I'll address both in v9.

On Wed, Dec 9, 2026 at 12:30=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] riscv: mm: unconditional perf_allow_tracepoint() breaks fork()
>   on profiled tasks
> - [Low] docs: riscv: tlb-trace.rst omits arch_tlbbatch_flush() in
>   target_cpus field
> --
>
> commit 7adc8e33065af27c0ed01222063a398a06fbc816
> Author: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>
>
> riscv: mm: Trace TLB flush requests
>
> This commit adds the riscv_tlb:riscv_tlb_flush_request trace event in
> flush_tlb_all() and __flush_tlb_range(), along with documentation in
> Documentation/arch/riscv/tlb-trace.rst.
>
> > diff --git a/Documentation/arch/riscv/tlb-trace.rst b/Documentation/arc=
h/riscv/tlb-trace.rst
> > new file mode 100644
> > index 0000000000000..c664df20d7ef0
> > --- /dev/null
> > +++ b/Documentation/arch/riscv/tlb-trace.rst
>
> [ ... ]
>
> > +``target_cpus``
> > +    CPU mask associated with the request. For an mm-associated
> > +    request, it reflects the relevant address-space CPU mask;
> > +    for a global request, it reflects the online CPU mask supplied
> > +    at the tracepoint. It does not prove which CPUs or harts
> > +    actually performed an invalidation.
>
> [Severity: Low]
> Is this description accurate for batched flushes from
> arch_tlbbatch_flush()?
>
> arch_tlbbatch_flush() calls __flush_tlb_range(NULL, &batch->cpumask, 0,
> FLUSH_TLB_MAX_SIZE, PAGE_SIZE), which emits has_mm=3D0 and scope=3Dall wi=
th
> batch->cpumask (potentially a subset of online CPUs) and stride=3DPAGE_SI=
ZE
> rather than cpu_online_mask.
>
> The third example output line below (stride=3D0x1000, has_mm=3D0, scope=
=3Dall,
> target_cpus=3D0-2) also reflects this path rather than flush_tlb_all().
>
> [ ... ]
>
> > diff --git a/arch/riscv/include/asm/tlb_trace.h b/arch/riscv/include/as=
m/tlb_trace.h
> > new file mode 100644
> > index 0000000000000..60b48eb0d3557
> > --- /dev/null
> > +++ b/arch/riscv/include/asm/tlb_trace.h
>
> [ ... ]
>
> > +#ifdef CONFIG_PERF_EVENTS
> > +TRACE_EVENT_PERF_PERM(riscv_tlb_flush_request,
> > +                   perf_allow_tracepoint());
> > +#endif
>
> [Severity: High]
> Can calling perf_allow_tracepoint() unconditionally here break fork() and
> clone() in unprivileged tasks being profiled?
>
> perf_trace_event_perm() runs tp_event->perf_perm() before skipping checks
> for inherited child events:
>
> kernel/trace/trace_event_perf.c:perf_trace_event_perm() {
>     ...
>         if (tp_event->perf_perm) {
>                 ret =3D tp_event->perf_perm(tp_event, p_event);
>                 if (ret)
>                         return ret;
>         }
>     ...
>         if (p_event->parent)
>                 return 0;
>     ...
> }
>
> When a privileged user attaches an inheritable perf event (the default in
> perf stat and perf record) to an unprivileged process and it forks,
> copy_process() -> perf_event_init_task() -> ... -> inherit_event() ->
> perf_trace_event_perm() checks perf_allow_tracepoint() against current.
>
> Because current is the unprivileged forking task, perf_allow_tracepoint()
> returns -EPERM under the default perf_event_paranoid > -1 and fails the
> fork() syscall.
>
> Guarding the callback with p_event->parent ? 0 : perf_allow_tracepoint()
> avoids re-checking credentials on inherited child events.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-tlb_trac=
epoint-v8-1-c724fb68536a@gmail.com?part=3D1



--=20
Kind regards,
Roman 'Hedin' Storozhenko
