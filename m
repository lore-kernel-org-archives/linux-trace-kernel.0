Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815853;
	b=a+TeYrzgKMzeReq7cBzzxBgaNgbjjPEXvg4cdEnXp0BerSxL2mBY54nyp55qE8tiPwK2
	 L9VKfYYUoiF8JwOgNU3Id2nLMl4stzS80mjefzgXgcd8jMfUhVbTaEYmht1PPG8xY2bpA
	 Qg5ar+nMzAxPqeS3AbL2YOanQJ3rfsqMbZOWdA550Z3e0De+70Pr9lCGiqNMmwhtcYBoh
	 Y/6FyT+FnD7sx0ky5mQE4hv+FnvY0K8DGVWLimk7XyxYqgnffVaET+Gapl9PqdllAzfJ2
	 H+xvgt5HdqZV0l743HgwFzKgA3bSAdNVt/d57InRGCiebaoxNygPJXtS/mOOsN5nJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QaU7zHy9yCQuyXCxR6y13gX8rSemF3lerO07yUSeVrE=;
	b=kmk/wzev9IEv56fRBoRXobpy4Rx1uU074RvOIHK6dwsD5xI5BPA+pR9JOAUDwDtdiFM+
	 HtfCmQqOF0kbLJPARLVJgmUQH1GemdkvNsJpbpS8omJudeXdYMoDZUjPx1Yqo2rO2gsT3
	 3wlRCRNFHMr2T0KcyndNtkJfiH7Ojze8RXYlNTEBH9jxWgi5Kr3tMU0MNaI8TcGbCme9+
	 aR9DWZ5IONwPvQXF2PZR7o69ZIJlUI9Pie5R1IzMO9zbIoThLoplDgnjWxsOAmqJUOLa/
	 sox/g7qdkkD65PIw3F16RGIIysOkFJyqa1tFV8hwhGb2ClF4Sav8RfgBFZcbPjB0P8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMaECUQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9F4606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMaECUQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849651F0092B;
	Wed,  9 Dec 2026 11:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815853;
	bh=QaU7zHy9yCQuyXCxR6y13gX8rSemF3lerO07yUSeVrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMaECUQAkaPkL/5w2X8TCqc6g8nDfv7mdUrh1CzC/KB8iGkHbSiYJsfvm4cpqu0gy
	 oZWGQ/cB1/dnJ1be5Yh4L1z5SgAh6WS8MWDfJo0fhgXPJR2zXdxQ5GG3RcLeqOfDMn
	 phfHReXpnldmHgq0DxPmdvC3ehdXAvuzWkKjgAdwXj2zeJVxmEdviHq1ETWRYvyhR5
	 DVIEqS3E536FuC3PBTG8hTUyivonPz52Du5MbVBf4LSbLM2Y15o5uLRj+tUVBelUxV
	 wWKDEWCLSP1bvhEYWCXu8ow9uI5XrxBuCW6jv4sp1da3fk8YMWaoQP1l7S7q34DXI2
	 gh2yruOsb/VRQ==
Message-ID: <sashiko-outbox-258588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v8] riscv: mm: Trace TLB flush requests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Um9tYW4gJ0hlZGluJyBTdG9yb3poZW5rbw==?= <romeusmeister@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com>
References: <20261209-tlb_tracepoint-v8-1-c724fb68536a@gmail.com>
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
Date: Wed, 09 Dec 2026 11:30:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] riscv: mm: unconditional perf_allow_tracepoint() breaks fork()
  on profiled tasks
- [Low] docs: riscv: tlb-trace.rst omits arch_tlbbatch_flush() in
  target_cpus field
--

commit 7adc8e33065af27c0ed01222063a398a06fbc816
Author: Roman 'Hedin' Storozhenko <romeusmeister@gmail.com>

riscv: mm: Trace TLB flush requests

This commit adds the riscv_tlb:riscv_tlb_flush_request trace event in
flush_tlb_all() and __flush_tlb_range(), along with documentation in
Documentation/arch/riscv/tlb-trace.rst.

> diff --git a/Documentation/arch/riscv/tlb-trace.rst b/Documentation/arch/=
riscv/tlb-trace.rst
> new file mode 100644
> index 0000000000000..c664df20d7ef0
> --- /dev/null
> +++ b/Documentation/arch/riscv/tlb-trace.rst

[ ... ]

> +``target_cpus``
> +    CPU mask associated with the request. For an mm-associated
> +    request, it reflects the relevant address-space CPU mask;
> +    for a global request, it reflects the online CPU mask supplied
> +    at the tracepoint. It does not prove which CPUs or harts
> +    actually performed an invalidation.

[Severity: Low]
Is this description accurate for batched flushes from
arch_tlbbatch_flush()?

arch_tlbbatch_flush() calls __flush_tlb_range(NULL, &batch->cpumask, 0,
FLUSH_TLB_MAX_SIZE, PAGE_SIZE), which emits has_mm=3D0 and scope=3Dall with
batch->cpumask (potentially a subset of online CPUs) and stride=3DPAGE_SIZE
rather than cpu_online_mask.

The third example output line below (stride=3D0x1000, has_mm=3D0, scope=3Da=
ll,
target_cpus=3D0-2) also reflects this path rather than flush_tlb_all().

[ ... ]

> diff --git a/arch/riscv/include/asm/tlb_trace.h b/arch/riscv/include/asm/=
tlb_trace.h
> new file mode 100644
> index 0000000000000..60b48eb0d3557
> --- /dev/null
> +++ b/arch/riscv/include/asm/tlb_trace.h

[ ... ]

> +#ifdef CONFIG_PERF_EVENTS
> +TRACE_EVENT_PERF_PERM(riscv_tlb_flush_request,
> +		      perf_allow_tracepoint());
> +#endif

[Severity: High]
Can calling perf_allow_tracepoint() unconditionally here break fork() and
clone() in unprivileged tasks being profiled?

perf_trace_event_perm() runs tp_event->perf_perm() before skipping checks
for inherited child events:

kernel/trace/trace_event_perf.c:perf_trace_event_perm() {
    ...
	if (tp_event->perf_perm) {
		ret =3D tp_event->perf_perm(tp_event, p_event);
		if (ret)
			return ret;
	}
    ...
	if (p_event->parent)
		return 0;
    ...
}

When a privileged user attaches an inheritable perf event (the default in
perf stat and perf record) to an unprivileged process and it forks,
copy_process() -> perf_event_init_task() -> ... -> inherit_event() ->
perf_trace_event_perm() checks perf_allow_tracepoint() against current.

Because current is the unprivileged forking task, perf_allow_tracepoint()
returns -EPERM under the default perf_event_paranoid > -1 and fails the
fork() syscall.

Guarding the callback with p_event->parent ? 0 : perf_allow_tracepoint()
avoids re-checking credentials on inherited child events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-tlb_tracep=
oint-v8-1-c724fb68536a@gmail.com?part=3D1
