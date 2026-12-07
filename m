Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637672;
	b=QCCNLjTAHyg4T/qbkdPI5zVfgJHTP3w45R5EI1w8jv/ZsDcLuL/jyMvMLM5nRCs+d4J2
	 frHqb/TsrGxIMWCywZBmc0cJPPwQuiNBcCFY0Hi6/fr1hAM3HtJ12MS10mcNsug1RYc1i
	 wnPBAFPWyps7J2ekvrq1x5JXpGlgp6SgoE4TevLpd9DTRiPdMFDUp8s4OjC7fUPYqxJDT
	 22zLGUqIBIPxkrsXO6sEi6h57QP86YXti070Q7/zIBSKZmzasRzM6eCWQY0LswRwk+wJI
	 r27iV4JEUbw/rXFFT3IBojL0RoEZGiZO3XPFqrKA4G8y3s6A4rAkeGLR+NkM7O7rETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637672;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=sw86b9LCmFW5B/wcNqcN3qqtiwRUb5NIjcBd0IYDzlW57erbsz2QsuhpQiTL7wTY5Itq
	 Z2ZEsAVsgJHOgmWuD7JPCwGXhn00iCx3sQrbSP61jJdtoMZN2WHaL/vm13M19X8kzj/sc
	 JT/MLmOng+PCfHJUl8X3WbmNGUEPWjZPUEg8BS/XYHYZZzO1jY7qNevhfKj7hiK4CaaZk
	 i0j4fS5T9Npy/DeX/VlD91GO91e6loNM7GUCL5D6rG1YvggfJhbOvzI/awOhcIrr62lyN
	 7TD0AKPqg4KAx3mFXfK8QEfpXSEYYB6Lfzpf8Yajs1UWt66SYvlYHQPN150QwDHS1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0l0GmhKb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6h6KGHfm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED42606A321;
	Mon,  7 Dec 2026 10:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED42606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0l0GmhKb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6h6KGHfm
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=0l0GmhKbzBMbvGMBl+eROkLjElcQj7raerPMl4sx+yaO5hE1Tv7KDUxitfFnX824KMdHH5
	eAtHLxtzlxs3coHfloLw7stiC4lhlLyBoC6rjUw06Gk8ZYOU+sztktbxpTTpMNXv+TM4et
	mbi8yo/T8EImjDTwzCxQyHvhs9SOvVURwxFTioyalWnzamIlXjHsl+hyekP9TuGwjxerDI
	r0Ci/YiWQ9vAtNBPzkuFlRx0ywpsu1IhnqvKAQ025KupRMu3xrxItRaNia0gnAS5Tgwap8
	GhrY65EkMrC5v7ptyKpia9b2PlDUNJryEJCcohr6WXk1UD0FeitoEw0Z/AIo2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=TACbaRMTMES0xsx0ijgXKwKF0ZmaJy1l+LLPXq7BlEM=;
	b=6h6KGHfmcPgQv4ZdSAxEXE6L7LDOVmZwh8DAGJtLQh0c1YBUktxQFOPxmh2OseryiT5AkX
	MqoE4TFNFPUKPwCw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
Date: Mon,  7 Dec 2026 11:00:58 +0100
Message-ID: <cover.1796634200.git.namcao@linutronix.de>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi,

This series is motivated by multiple rejected attempts in the past to
add the page fault tracepoints for arm64, on the ground that each
architectures should not have to call multiple different tracers (perf
sw event, tracepoint) consistently with each other:

https://lore.kernel.org/lkml/554038c996662282df8a9d0482ef06f8d44fccc5.17459=
99587.git.namcao@linutronix.de/
https://lore.kernel.org/lkml/20260520045524.75670-1-jbouron@amazon.com/
https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/

A common helper was suggested which would call all the tracers. That
common helper already exists: mm_account_fault().

This series move the perf pagefault sw event and pagefault tracepoint
into that. This simplifies things, and also make the tracepoint
available for arm64 and other architectures.

Nam Cao (2):
  mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
  mm: Generalize page fault trace points

 arch/alpha/mm/fault.c      |  2 --
 arch/arc/mm/fault.c        |  2 --
 arch/arm/mm/fault.c        |  3 ---
 arch/arm64/mm/fault.c      |  3 ---
 arch/csky/mm/fault.c       |  3 ---
 arch/hexagon/mm/vm_fault.c |  2 --
 arch/loongarch/mm/fault.c  |  3 ---
 arch/m68k/mm/fault.c       |  2 --
 arch/microblaze/mm/fault.c |  3 ---
 arch/mips/mm/fault.c       |  2 -
 arch/nios2/mm/fault.c      |  3 ---
 arch/openrisc/mm/fault.c   |  3 ---
 arch/parisc/mm/fault.c     |  2 --
 arch/powerpc/mm/fault.c    |  3 ---
 arch/riscv/mm/fault.c      | 11 -----------
 arch/s390/mm/fault.c       |  2 --
 arch/sh/mm/fault.c         |  3 ---
 arch/sparc/mm/fault_32.c   |  3 ---
 arch/sparc/mm/fault_64.c   |  3 ---
 arch/x86/mm/fault.c        | 18 ------------------
 arch/xtensa/mm/fault.c     |  3 ---
 mm/memory.c                | 14 ++++++++++++--
 22 files changed, 12 insertions(+), 81 deletions(-)

--=20
2.47.3

