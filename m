Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639995;
	b=qLc05vjXQSTJISTNqDImTBFrPzIoeC4akdfbkIt0s8szqX3cAg0oV3YhN8/DfXMUFH77
	 GnVAVp4CNSQtrt7xx19COOUDp+k4BnRiWzWsbOtUlFWb+/ExoRDDPTbjf1H2pRj+lcyBR
	 x2cPpakuLpdsO3P6g4IoKgv9XVpWDh5rDn4UbSZ5eYcMFlkRp5BsCEMTY8QJTHOJKPxEJ
	 tgSN8uNW2pHJ4egThfDOXDpRHTVQd49RrLQ286ysNCfUR+iMMbpCwc8eLY1AX1w42tPlf
	 2X413W8hgDD8Z6oJU0ziyHKP6HZScE/oQDwVzZSD9dWgdYMiL5iZF6rW9wP7QxExivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639995;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0DqM8oyfS6hUIAD28w/MHTx0EvijSzg3hhGtQzZ+Y3E=;
	b=oQhSnrSOOJzdmlUELl/yKO8MZmEjMss3mD/yRTH78SyXVlj2lIroK2N/afW4SqOnalVE
	 qKqonBiU5k4lC46W4QCyrfDTrnctzEqKtJkdqaTkF4AQU/aE0DEa5EzBeSuf97tqYosKI
	 AR1/U5OKvZd0TnlEbXaFZlnYL2pGUDME0mr04x6wA10DmhPWMUFXm/bsRekliMhkUo1VD
	 1UNSqGpTdQM/4OG+JqpLcibms/6kCH7IH4eT9jTWVk23ZjkUY3QhGHUDnJO5qvj5ST/Ln
	 taoB0Fk++s9MIzXcihHJltBtQ90+7D9vCZ0FwDlB8zUg0X2vWzNS3NovpOwZnjLqvdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=OpOmGgqM;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7A4606A31D;
	Mon,  7 Dec 2026 10:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=OpOmGgqM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0DqM8oyfS6hUIAD28w/MHTx0EvijSzg3hhGtQzZ+Y3E=; b=OpOmGgqMbvnWrk3TDdZsCGZCtn
	lpNC8fehiFXuUj2+FWecDCKdNuOPrMyJ2eazI2NUW+M1WuHAE59y5+oTFPTp4dA59HFtVlslxnOTZ
	5NmpFhXvC0IvOEcyjvi6u9RgM37ElQPStsEMALUMWtG+iK8t3kjz02xaGMbtZwlBUtG9+BSMECNbl
	QzSE3LQusqfbgY+KKT6tdTsMcSHsqd52F3Ef0nQ69HFT9okl7XLrQ9Erc+v1NNUgVSaMhfoWh+Qtj
	KA13l1/YISZ2Yzblwlwsk5IlfQYykOfk50+xZCAA2CmGaBC72yb6s+Bt7a3g9+8beRmRpZcBCqSkA
	uEzZnF/g==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW6B-00000007Zm5-2niv;
	Mon, 07 Dec 2026 10:37:35 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 110BE300323; Mon, 07 Dec 2026 11:37:35 +0100 (CET)
Date: Mon, 7 Dec 2026 11:37:35 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Nam Cao <namcao@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>
Subject: Re: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
Message-ID: <20261207103735.GL2668564@noisy.programming.kicks-ass.net>
References: <cover.1796634200.git.namcao@linutronix.de>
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
In-Reply-To: <cover.1796634200.git.namcao@linutronix.de>

On Mon, Dec 07, 2026 at 11:00:58AM +0100, Nam Cao wrote:
> Hi,
> 
> This series is motivated by multiple rejected attempts in the past to
> add the page fault tracepoints for arm64, on the ground that each
> architectures should not have to call multiple different tracers (perf
> sw event, tracepoint) consistently with each other:
> 
> https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.1745999587.git.namcao@linutronix.de/
> https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
> https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
> 
> A common helper was suggested which would call all the tracers. That
> common helper already exists: mm_account_fault().
> 
> This series move the perf pagefault sw event and pagefault tracepoint
> into that. This simplifies things, and also make the tracepoint
> available for arm64 and other architectures.
> 
> Nam Cao (2):
>   mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
>   mm: Generalize page fault trace points

I suppose this is aimed at the mm tree, so:

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
