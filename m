Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637392;
	b=JPLzS1iKKbmzfE8d354icAfvTU4VVHlDzBbtkg6K2cDJG/7sLnDWdP1N2hPUFKFpqdoC
	 q04pEGk5BcK89lu0jE7trUARHtNm+TraMgbxmqhd1sJKmcO6GUM35rExDh0sedYduZltg
	 GYvBisNVkkoMe54u9nMYkJeOXLZsbR4UF+Ty/5cBipT8b7yiYiJB0ukqEotXRybaOYU/R
	 HF52wXncq4P+tJWp+XOHweoftkbN21UvUMKHK/mEak9792kVbLw+QE+EDVHidlWajwMms
	 kekmHkHIqq+CjlFaTSmUDHiHFPHVr0z1+Vvv7hJUciXoOQdW4IWWQOWQtQkxtvCVg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637392;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XPA8ElgpFwc2n2FJqy59V4dvpvElwyjo66ulTYxJSl0=;
	b=G0QkN02fGVplNfILmbv9zhkvsJM+uHDSNaWiP/buQX5OeQs8WTIDsFjolFYGBFHDufyd
	 aTDblvRxoT1Ar95fRGYa+8Pb00pWp1M3Ie5QIsQT+sNX7Kydf4ndpC/TszwpdmB/PHj/T
	 5FV+qKph+Jf4w+d2WLRqTPRuqKoQbWSQjbgFXVLoyf6Ntexkc0inL2JeWeFwTI2eg6vhK
	 BUGf3UF6QX1pFamnR7/Z486uyiXcMTuG3hp/VHELYMD24upnEHtL4Yxdq2mFJvDMNMSDj
	 JjvljsFgywJKQRSGHlwdu2qJBE7IU4JCB5sxKAQ7xyggphliCQ6VY5WI9te2/XRJ/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HLtupiVT;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765F6606A330;
	Mon,  7 Dec 2026 09:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765F6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HLtupiVT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=XPA8ElgpFwc2n2FJqy59V4dvpvElwyjo66ulTYxJSl0=; b=HLtupiVT2UUNoLkcDtrtvpGdSj
	uAeEZqu985EyO26s0+QeUfS5+gM/cJSSJABH9oDvYjcEpdMbQrHs5NZ0Tfbiegp2lClSgYbu3jkdW
	YZLFRBzFoxloXPgY3Q8LgdP5UltXGyZv0kCaJY+0gSpt1/COK2ix+WJHmc8SxuDCMFAjzI6TQ8bJv
	z14pq8/r8dJXxXzmwoMB9QkHsj5Fpsms/EeOWDs7SCIJxrWQuZmXKwf5KyZnYm5jcEIl+N8Q62WNs
	X0XXYxzJT2LDo7P0I6buF5uNFrvqs0ca74MmbNUNsA/Ld4lqLyKCXB/HWMcxkiSHkuepIdU1QHvwg
	42C3XRXw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVSI-00000005sxE-479h;
	Mon, 07 Dec 2026 09:56:23 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 8BF0A300323; Mon, 07 Dec 2026 10:56:20 +0100 (CET)
Date: Mon, 7 Dec 2026 10:56:20 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 0/2] uprobes: Fix UPROBE_COPY_INSN ordering and
 breakpoint removal
Message-ID: <20261207095620.GI2668564@noisy.programming.kicks-ass.net>
References: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
 <20261205000123.GQ2883950@noisy.programming.kicks-ass.net>
 <undine-1796463508258332281-3fedcc702673a312@undined.local>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <undine-1796463508258332281-3fedcc702673a312@undined.local>

On Sat, Dec 05, 2026 at 06:38:28PM +0900, Masami Hiramatsu (Google) wrote:
> On Sat, 5 Dec 2026 01:01:23 +0100, Peter Zijlstra <peterz@infradead.org> wrote:
> > On Fri, Dec 04, 2026 at 03:01:41PM +0900, Masami Hiramatsu (Google) wrote:
> > > Hi,
> > > 
> > > This is v2 of the series fixing two bugs around UPROBE_COPY_INSN handling
> > > in kernel/events/uprobes.c (both reported by Sashiko).
> > > 
> > > The previous version is here:
> > >  https://lore.kernel.org/all/179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com/
> > > 
> > > Changes in v2:
> > >  - [1/2] Switch from test_bit() + smp_rmb() / smp_wmb() to
> > >    test_bit_acquire() paired with smp_mb__before_atomic() + set_bit()
> > >    in prepare_uprobe() and handle_swbp(), as suggested by Oleg.
> > >  - [2/2] Keep mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
> > >    UPROBE_COPY_INSN so filtered-out uprobes do not leave MMF_HAS_UPROBES
> > >    stuck on mm (reported by Sashiko AI review), and use
> > >    test_bit_acquire() as suggested by Oleg.
> > > 
> > > 1. prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN,
> > >    with a memory barrier before set_bit(UPROBE_COPY_INSN, &uprobe->flags),
> > >    but the lockless fast path returns 0 without a paired acquire barrier.
> > >    On weakly-ordered architectures, a concurrent caller can observe
> > >    UPROBE_COPY_INSN set while reading stale uprobe->arch fields (such as
> > >    auprobe->bpinsn in ARM's set_swbp()). Patch 1 uses test_bit_acquire()
> > >    paired with smp_mb__before_atomic() + set_bit() in prepare_uprobe()
> > >    and converts handle_swbp() for consistency.
> > > 
> > > 2. remove_breakpoint() unconditionally calls set_orig_insn(&uprobe->arch,
> > >    ...) without checking UPROBE_COPY_INSN. If prepare_uprobe() previously
> > >    failed or never ran, uprobe->arch.insn remains zero-initialized or
> > >    unvalidated, and error cleanup, unregistration, or
> > >    uprobe_apply(..., false) can overwrite an existing third-party
> > >    software breakpoint (such as GDB) with zeroes. Patch 2 sets
> > >    MMF_RECALC_UPROBES first and then returns early if
> > >    test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) is false.
> > > 
> > > Both patches are based on v7.4-rc5.
> > > 
> > > Thank you,
> > > 
> > > Masami Hiramatsu (Google) (2):
> > >   uprobes: Add missing read memory barrier in prepare_uprobe()
> > >   uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
> > > 
> > >  kernel/events/uprobes.c | 34 ++++++++++++++++++++++++----------
> > >  1 file changed, 24 insertions(+), 10 deletions(-)
> > 
> > Thanks!
> 
> Peter, can you give me your Ack, or will you pick these in -tip tree?

I had queued them for tip and just pushed them out. Hope that works for
you.
