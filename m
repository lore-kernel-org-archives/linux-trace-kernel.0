Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463513;
	b=lLux76T4aGGFPryTY/nsXRQWz2gbrIRxRGsz+ReIzxpi6Z/R7jIuDPERcjMOj6QH34YX
	 8tJIIacWyoEdDrsgCFs7/9bKRyKYO2Z4rI8GhRJHi96okI6AujzGPndyhfGIFgJKqX4A9
	 jQ0JM87qtmOYeLCHHm/XyrdO/keqauCtK2YkWIeWITJo7tqQVp+VSHVQpQuFlM2yN8hAD
	 RAVi7Frx9jCXQU3njfLaASlaKa+W+9ke+eXBhhAdw0G21IacZ/EHFgs4CfaKgiEZom4hH
	 EoWAu0t2vvUMXcn78El4J7riJGPX9AakHg7AvPrlA2pMC7w6zjKjkI7qHVE9h+srP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yP/B8bKHny/LHRQoaaiJ8sGM1Lg+z5lME4w4NidZsQ4=;
	b=g9+5QvN4sjkkTjq15ztGv5cwdMdmDFJdHVzBo/wq7Eex+NiOfYExeZtF/FGuuidlEGtI
	 0x7D5WPqdmK5tLoKsv4YyQUxQebJT5Qrgjw8+zmyT4+xNfrrMDFKhbCOklRm59SqNYav8
	 MXdCBUO/aYvIOnfd9dkjUTii/wnYzX67acewroR/99z5JP2ffCpyzEpKs0OXS3/hCQ87f
	 VwlzT/gRnYq6gO/Jdpra9M2LSQEfSMSv7mWfKVwFm1HIevEiIAQz42YXR8ulajV0jNK0a
	 zeWgt2MR/a2iOjKaw1lZLFrcoLJw0ns4UsCVFi1Fd+PnBN7twaW/WNfYJaJQC27CClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oD/HwCa9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1EE606A322;
	Sat,  5 Dec 2026 09:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD/HwCa9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 463D81F00936;
	Sat,  5 Dec 2026 09:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796463513;
	bh=yP/B8bKHny/LHRQoaaiJ8sGM1Lg+z5lME4w4NidZsQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oD/HwCa9KiUquIlh7kbRxhsWKs0VFdP2xHuXzBfWt8mN7xicfOsrB1KXdiqtd9IzY
	 /xS9F2IgfmtqsIbmt0BVvYwtaurX7oTOcJRJYomfturBInth70Yk1elvW8sUklsHZT
	 gEXzq6+aIx3AdreqkyV2F6Mxna+shyWayo1OJGaXWaA2iK2HWzoHmP0tKyJv5SQ+pq
	 HOPVuqlirrav+nhdVVQ3vEZomAbiJlOBZjEHHyRrh7eWgZnE2Xrht71wxBx39C7dtJ
	 vMRswbcUc2lXFFEoKph24jpHcraRELy8FvDkifLe7zhvcPDtbW1F7/BjN5Qi4+b3z/
	 kWjGsG56Y7XnQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and breakpoint removal
Date: Sat, 05 Dec 2026 18:38:28 +0900
Message-ID: <undine-1796463508258332281-3fedcc702673a312@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261205000123.GQ2883950@noisy.programming.kicks-ass.net>
References: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com> <20261205000123.GQ2883950@noisy.programming.kicks-ass.net>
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

On Sat, 5 Dec 2026 01:01:23 +0100, Peter Zijlstra <peterz@infradead.org> wrote:
> On Fri, Dec 04, 2026 at 03:01:41PM +0900, Masami Hiramatsu (Google) wrote:
> > Hi,
> > 
> > This is v2 of the series fixing two bugs around UPROBE_COPY_INSN handling
> > in kernel/events/uprobes.c (both reported by Sashiko).
> > 
> > The previous version is here:
> >  https://lore.kernel.org/all/179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com/
> > 
> > Changes in v2:
> >  - [1/2] Switch from test_bit() + smp_rmb() / smp_wmb() to
> >    test_bit_acquire() paired with smp_mb__before_atomic() + set_bit()
> >    in prepare_uprobe() and handle_swbp(), as suggested by Oleg.
> >  - [2/2] Keep mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
> >    UPROBE_COPY_INSN so filtered-out uprobes do not leave MMF_HAS_UPROBES
> >    stuck on mm (reported by Sashiko AI review), and use
> >    test_bit_acquire() as suggested by Oleg.
> > 
> > 1. prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN,
> >    with a memory barrier before set_bit(UPROBE_COPY_INSN, &uprobe->flags),
> >    but the lockless fast path returns 0 without a paired acquire barrier.
> >    On weakly-ordered architectures, a concurrent caller can observe
> >    UPROBE_COPY_INSN set while reading stale uprobe->arch fields (such as
> >    auprobe->bpinsn in ARM's set_swbp()). Patch 1 uses test_bit_acquire()
> >    paired with smp_mb__before_atomic() + set_bit() in prepare_uprobe()
> >    and converts handle_swbp() for consistency.
> > 
> > 2. remove_breakpoint() unconditionally calls set_orig_insn(&uprobe->arch,
> >    ...) without checking UPROBE_COPY_INSN. If prepare_uprobe() previously
> >    failed or never ran, uprobe->arch.insn remains zero-initialized or
> >    unvalidated, and error cleanup, unregistration, or
> >    uprobe_apply(..., false) can overwrite an existing third-party
> >    software breakpoint (such as GDB) with zeroes. Patch 2 sets
> >    MMF_RECALC_UPROBES first and then returns early if
> >    test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) is false.
> > 
> > Both patches are based on v7.4-rc5.
> > 
> > Thank you,
> > 
> > Masami Hiramatsu (Google) (2):
> >   uprobes: Add missing read memory barrier in prepare_uprobe()
> >   uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
> > 
> >  kernel/events/uprobes.c | 34 ++++++++++++++++++++++++----------
> >  1 file changed, 24 insertions(+), 10 deletions(-)
> 
> Thanks!

Peter, can you give me your Ack, or will you pick these in -tip tree?

Thanks,

>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
