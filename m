Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428890;
	b=sVBB5lAxUjNsgus1iDSk0O/HJ5lQNHCRKZ+Id3KPz9+8aGaVyABm6FAs9qmOPjYKv+vJ
	 QKD+rs1dJ59+qtOIHgk9D+NXQb4i6lobzIzFPWRhDpV5fNwCfFpudwC1KiZsnTQPuz4j4
	 4Txn7ihFH5foPy68TvKsjw7ySXYkJ0r9xeY7yOQo22QdeHjQXiZ883cecT0rpb5D9hFGQ
	 jjmUb6F9h1WoADqLi7QxcbzhM86N6yu6AShet0wK8W3YEe/bv2RELmlHZ2bd4rDXX6KEp
	 lKpmsbfCkxWyap1nIN2eseilXr2HiTAMJBVkYWc+whCGuaOkE4i7gJf9wjGIKoGqWPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428890;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZfSvdrTt2QHvhYNyWAluZqRhc8QkmMPgHpVr8aMDS74=;
	b=153SXqKonaDLpSGUawCvvdb1gSTHTgBtn/z8LeSOigfb962q139GO81k4fWl8wLHKdHO
	 r66VYZbHH7klw3/SP2iGqd21VjuxyrfZ3sPazIINe0G/TB6V0ZxcgID22DWsOVuTxqdYl
	 W4GzP2gjvK1M3jW6xuZdAO4D28iCOYOXcWFkuMK9+SYYQ7job7LT+nYLpXFmIUHoOKdWE
	 9Pf4q2dRkgvohMYamOcb006aTi+D5syTfaHTy/2Oa6vRUXxpffmu5Yi9PlSIrJuk6Si/D
	 z5XVhFUbymsaO2Xfi1MvY2N5BcbJzvsz72MGCKfWvLvh0snxdupU3rpqFmFL2DbkIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nEORMqBe;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E12B606A322;
	Sat,  5 Dec 2026 00:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E12B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nEORMqBe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZfSvdrTt2QHvhYNyWAluZqRhc8QkmMPgHpVr8aMDS74=; b=nEORMqBeh5R8IdtEoSiwbRde+Z
	5jrgqhK6ed3yn7AjA+EANlV9iJDQp6c77nPJ2u2gACFnVA4DDrTx2XTM7GgTpeL/Eg/T68WjOlyVU
	lKk3pklv5fDiSDSzwXB93YFfPo/9WONajbHMcabO++JosYZLHZmi5FtH9JMrAvliSUyfJorrkeaBU
	f72DSHnHIeM07PxM+SjhCxfrGBi1bRHnmGjzi+Ixl5rSPj8nYUfxKfS4sNj2bvKAKjPGfvIQIbzcH
	ro+/Z+U/vUiyfCxn9TR/zrlVxe8uhNoYUUyP4QAuql0aoaKOlkx+OnuVrdlX9u5YwsIKmWsoOunN9
	GhmJ9TFg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdDR-0000000Eta4-0NTh;
	Sat, 05 Dec 2026 00:01:25 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 886F63003DE; Sat, 05 Dec 2026 01:01:23 +0100 (CET)
Date: Sat, 5 Dec 2026 01:01:23 +0100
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
Message-ID: <20261205000123.GQ2883950@noisy.programming.kicks-ass.net>
References: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>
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
In-Reply-To: <179636410109.1272823.4239028800411906863.stgit@mhiramat.c.googlers.com>

On Fri, Dec 04, 2026 at 03:01:41PM +0900, Masami Hiramatsu (Google) wrote:
> Hi,
> 
> This is v2 of the series fixing two bugs around UPROBE_COPY_INSN handling
> in kernel/events/uprobes.c (both reported by Sashiko).
> 
> The previous version is here:
>  https://lore.kernel.org/all/179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com/
> 
> Changes in v2:
>  - [1/2] Switch from test_bit() + smp_rmb() / smp_wmb() to
>    test_bit_acquire() paired with smp_mb__before_atomic() + set_bit()
>    in prepare_uprobe() and handle_swbp(), as suggested by Oleg.
>  - [2/2] Keep mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
>    UPROBE_COPY_INSN so filtered-out uprobes do not leave MMF_HAS_UPROBES
>    stuck on mm (reported by Sashiko AI review), and use
>    test_bit_acquire() as suggested by Oleg.
> 
> 1. prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN,
>    with a memory barrier before set_bit(UPROBE_COPY_INSN, &uprobe->flags),
>    but the lockless fast path returns 0 without a paired acquire barrier.
>    On weakly-ordered architectures, a concurrent caller can observe
>    UPROBE_COPY_INSN set while reading stale uprobe->arch fields (such as
>    auprobe->bpinsn in ARM's set_swbp()). Patch 1 uses test_bit_acquire()
>    paired with smp_mb__before_atomic() + set_bit() in prepare_uprobe()
>    and converts handle_swbp() for consistency.
> 
> 2. remove_breakpoint() unconditionally calls set_orig_insn(&uprobe->arch,
>    ...) without checking UPROBE_COPY_INSN. If prepare_uprobe() previously
>    failed or never ran, uprobe->arch.insn remains zero-initialized or
>    unvalidated, and error cleanup, unregistration, or
>    uprobe_apply(..., false) can overwrite an existing third-party
>    software breakpoint (such as GDB) with zeroes. Patch 2 sets
>    MMF_RECALC_UPROBES first and then returns early if
>    test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) is false.
> 
> Both patches are based on v7.4-rc5.
> 
> Thank you,
> 
> Masami Hiramatsu (Google) (2):
>   uprobes: Add missing read memory barrier in prepare_uprobe()
>   uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
> 
>  kernel/events/uprobes.c | 34 ++++++++++++++++++++++++----------
>  1 file changed, 24 insertions(+), 10 deletions(-)

Thanks!
