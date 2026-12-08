Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739119;
	b=1pvB3PA4fDGF3vDRSZMOp6HDIRx5wMWSdJkZacievHobqj0BFzi4k6V60ZI6zwNnHgD9
	 ZJgbmoKpnt3Y6Xq0lbGe9gTtak+io8zYE1H+d6huKjXM+9q8LfToVghz+thln5n/i8p6o
	 0f48sSpIULFd4gBsGpgZj0NHBRpB6faS0e1x1B3d84vxEct8SU/ye+apJVi7++Q7oObSl
	 rp4gvWTdRJarg3ZagP0a7ZjlxCJkNJiHzDS98vl2FhW2kvWuydqjh/S1gy1epwZ8wglPS
	 E/Kuo8EM8XFoZ544vRNorY43VLahTmfoNVCyEScuhyOfxvWCianwtQg5mhqDEfRcmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ShSkNZwzm+j6W/XUcvC05/S856JiBELhEAJOgoBtqkc=;
	b=tFOS4FCpype5dQl1KssIr+NhWleD7CIuoO+eA5BZD+vCKimjID5p2ShwKkrchnNplD6H
	 xQkeVyTMPKWR7NaE4muMV0kWAZ1Ged1784rSJ1POTrOAliMDkzufcsj7ZPM2r58Ktycbg
	 EX6141ppalswr2M9215uABZo+nbZE8Ldk9RjzD3izGZ9WjueUwH3c6kRU8dunTZ+KY5ku
	 ciPt+MMaykUK+oMbEGWHAQhxHSkTh6l73ePYgkVLO4iHcgT+kq+E3JrNcfGF1IIiFFhQf
	 8t/v0owuoldJ/yb9JiPPIUH8SZakEkaeSF5F4pB6om+z4kG5aqggkaYxdrkOOj3hZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/XPAWCb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EE2606A33F;
	Tue,  8 Dec 2026 14:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/XPAWCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D41D01F0092B;
	Tue,  8 Dec 2026 14:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739118;
	bh=ShSkNZwzm+j6W/XUcvC05/S856JiBELhEAJOgoBtqkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N/XPAWCbpxHc2lyqL+Mt47lOlU5uzkELyFd6epnI7nbNx+83c6VVw46dIpKCtD/m0
	 oyB2jtL+LdBp8nAsbeprhX4m/HhRGURSNdTK/yDKeRdne1CDXicV3xaGnc6SmsxGl7
	 R8Qt4dtqJBtYLkNLxmVFicJWqbh9Wpc5Y+5VAW2B27Oc3G50Pa1CNYpSVW7mmVEZua
	 7uVZXc3YEqHq7E2geGQTkHTuGp7hde2MDHEXgTIkX9yUY1o5XyF+2pF4bHKLjENYhC
	 Eoo3Y9Xs15/hWsKG33Jjndg+3DAX2qcX0ZqvdAm/IbRWnDdQjsRLavtjQnjnZBoeAc
	 iw+Pb8e3n5D0g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and breakpoint removal
Date: Tue, 08 Dec 2026 23:11:54 +0900
Message-ID: <undine-1796739114040293775-c43b1a8fe156f7f5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261207095620.GI2668564@noisy.programming.kicks-ass.net>
References: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com> <20261205000123.GQ2883950@noisy.programming.kicks-ass.net> <undine-1796463508258332281-3fedcc702673a312@undined.local> <20261207095620.GI2668564@noisy.programming.kicks-ass.net>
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

On Mon, 7 Dec 2026 10:56:20 +0100, Peter Zijlstra <peterz@infradead.org> wrote:
> On Sat, Dec 05, 2026 at 06:38:28PM +0900, Masami Hiramatsu (Google) wrote:
> > On Sat, 5 Dec 2026 01:01:23 +0100, Peter Zijlstra <peterz@infradead.org> wrote:
> > > On Fri, Dec 04, 2026 at 03:01:41PM +0900, Masami Hiramatsu (Google) wrote:
> > > > Hi,
> > > > 
> > > > This is v2 of the series fixing two bugs around UPROBE_COPY_INSN handling
> > > > in kernel/events/uprobes.c (both reported by Sashiko).
> > > > 
> > > > The previous version is here:
> > > >  https://lore.kernel.org/all/179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com/
> > > > 
> > > > Changes in v2:
> > > >  - [1/2] Switch from test_bit() + smp_rmb() / smp_wmb() to
> > > >    test_bit_acquire() paired with smp_mb__before_atomic() + set_bit()
> > > >    in prepare_uprobe() and handle_swbp(), as suggested by Oleg.
> > > >  - [2/2] Keep mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
> > > >    UPROBE_COPY_INSN so filtered-out uprobes do not leave MMF_HAS_UPROBES
> > > >    stuck on mm (reported by Sashiko AI review), and use
> > > >    test_bit_acquire() as suggested by Oleg.
> > > > 
> > > > 1. prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN,
> > > >    with a memory barrier before set_bit(UPROBE_COPY_INSN, &uprobe->flags),
> > > >    but the lockless fast path returns 0 without a paired acquire barrier.
> > > >    On weakly-ordered architectures, a concurrent caller can observe
> > > >    UPROBE_COPY_INSN set while reading stale uprobe->arch fields (such as
> > > >    auprobe->bpinsn in ARM's set_swbp()). Patch 1 uses test_bit_acquire()
> > > >    paired with smp_mb__before_atomic() + set_bit() in prepare_uprobe()
> > > >    and converts handle_swbp() for consistency.
> > > > 
> > > > 2. remove_breakpoint() unconditionally calls set_orig_insn(&uprobe->arch,
> > > >    ...) without checking UPROBE_COPY_INSN. If prepare_uprobe() previously
> > > >    failed or never ran, uprobe->arch.insn remains zero-initialized or
> > > >    unvalidated, and error cleanup, unregistration, or
> > > >    uprobe_apply(..., false) can overwrite an existing third-party
> > > >    software breakpoint (such as GDB) with zeroes. Patch 2 sets
> > > >    MMF_RECALC_UPROBES first and then returns early if
> > > >    test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) is false.
> > > > 
> > > > Both patches are based on v7.4-rc5.
> > > > 
> > > > Thank you,
> > > > 
> > > > Masami Hiramatsu (Google) (2):
> > > >   uprobes: Add missing read memory barrier in prepare_uprobe()
> > > >   uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
> > > > 
> > > >  kernel/events/uprobes.c | 34 ++++++++++++++++++++++++----------
> > > >  1 file changed, 24 insertions(+), 10 deletions(-)
> > > 
> > > Thanks!
> > 
> > Peter, can you give me your Ack, or will you pick these in -tip tree?
> 
> I had queued them for tip and just pushed them out. Hope that works for
> you.

Thank you very much!

>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
