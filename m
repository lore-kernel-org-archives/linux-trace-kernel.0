Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639884;
	b=m/o4+R9ML1JzMigqVnkYySmj8QzMZGmEkeiyH0ZID246eTt9R0792ZKtNsvmB3FJSVHO
	 IxET3EPkBcXJCTQ++O9+bgiVDUcNUpsSXywtWpI5MAsMrXQXUb53pwAjNCkxucX8OF7ww
	 LB9JMQj13EDHpO/g8laN7WhCW2kJLZREhkNTGaHPoK6UH8uCT0B4SqOIQvvmZNsXHEGwc
	 Ai+jaiOpOCtJRTnASPhxYbpXhzkd4yY/Eyhpi01v4kY5aH8t63byzaBJlTMqHx6B//76h
	 SVc1/a4eg3vcPckz6Cn6mKL+ke0sWQ9n5iw+TM1BRtJBAX5gj40l0xR7rO+oBOYIjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639884;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Mo5CLFUzA9JkOBbCd3BxUbCDr7Y77kPyew4xURYRCUI=;
	b=sgxg5TY8uiO1XOx977boMCPwuXMaqR7JBvTpJmYi3D18iigU9uDdO51Tl78onzW9XAtr
	 2bNLxC7gIq2UjzDMF577CtSTHUPanUZcXdS5SdgGhOUZyTWp1ylKvljk0QTyrJzL/BzmL
	 oaoqtyeUmX3dcoI99FRcuWEdWpyTWR6Zv62EJT72Yj1DCm4hfS+z74rUoj+WfIFlB3mFQ
	 7e+cMMFEFr6cCnqEuMjykPOP8DqqVjz4ByXImiM9eH0YjExp3i+ezRKz7zGXDsqrVi3FO
	 uqoi4rb4gEHmeIYxBGxQ6I29+E2+SNt/oV1+yClOqRFR1ccvizDYoW+5RD/T4AZfqOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=D8+4KDIN;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54020606A31F;
	Mon,  7 Dec 2026 10:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54020606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=D8+4KDIN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Mo5CLFUzA9JkOBbCd3BxUbCDr7Y77kPyew4xURYRCUI=; b=D8+4KDINQEK+IsrFUV6L6AdYbU
	FpfAvHZyzatRoajry5dhA5MH0WoORl6nuFqV1dFYCBkzXAcqqFT8MfNKPy+glxukIGkeJW/imdTb6
	73uySPewgh+rba67uDKv025o0tYfFNDy0sLJc6hu/Ocx9RJr9Viwx0aL2WqKvrrEWho3Ap8TkoNHR
	UEsOgCeyrUW8FUh/M3FRMxcsUN/o6SOnZuht588tyVzzcbkE39lNJohKulnlA+fYwAsutivFTaMYS
	xePGgg25gUhx6kciEd8vOtRqNR7D0pwlvUsrs0Gnh8jq7JQp+DvWCGbSk6hZfYSPeA5KijEZ//8i9
	HwwnpsXQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW4G-00000007Ttx-1Sru;
	Mon, 07 Dec 2026 10:35:36 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 631AA3005E5; Mon, 07 Dec 2026 11:35:35 +0100 (CET)
Date: Mon, 7 Dec 2026 11:35:35 +0100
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
	Justinien Bouron <jbouron@amazon.com>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Message-ID: <20261207103535.GK2668564@noisy.programming.kicks-ass.net>
References: <cover.1796634200.git.namcao@linutronix.de>
 <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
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
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>

On Mon, Dec 07, 2026 at 11:00:59AM +0100, Nam Cao wrote:
> PERF_COUNT_SW_PAGE_FAULTS is implemented by every architectures. This
> complication is not necessary, as it can simply be done centrally in
> mm_account_fault().
> 
> This slightly changes the event's semantic. Before, it also accounts for
> erroneous faults; now it only accounts successfully-resolved faults. But it
> is unlikely that anyone cares about that. Before Peter Xu's series [1]
> which made this event consistent across different architectures, each arch
> implements this event slightly differently, and there was no complaint.

Not only failed faults, on x86 it also reports things like emulated
vsyscall faults. But yes, I doubt anybody cares about that.
