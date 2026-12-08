Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741607;
	b=qbSUrlL4iaoJ9v0s9MxXQKQlU4wAtIKfInMheBoYS6k/FpZ1a5Ofw0x0/ILDmlyRp1O0
	 6aiFfdpy3YEoNIpzZggqI/qj8+VXVhAr93/xKLS4RQFL/l0VXqUMU9fzKX5/FRuYxaFGc
	 iP6Nh4aTxcO4LIbsvqQeNob0BZzbX5npHlXTxn/XeqKPi4z9kb2ZptbUoQxa+8TQ5s6pl
	 QUzNGT1XvwDMP83s+/YIRNYKYGaSY822OhaAKJ5UksZZ80R86hmZCgUXTLOa2wwro+BQ9
	 0NCnzsHFqUTc1oYOlIQjhE6QdokZySf/UIpRjkvOxweCVKpPUvEXfOFBlVxmbTJCs/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741607;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=5+Zo22SQmONTGRCVoXmhIxjmysMOIZ75mKvnZwUZqPY=;
	b=jJcwTO6n65eJHIysd/LnmMMpJ51nACy48ZW89LS+3p8XtynhAxrL92ySCP/47rmm9TRC
	 RlSbOVctC+4ev8An8ZP/XXMaE2OduHjFOj1aldadA6LfrRooDbYZ7qSMu1aPd5Az27TLe
	 o8Mo57h+17Omo0aTm9Vaeux5IazJ9rvQGj3wOS1mzgwUqTgvtSPUfrjYoVHBpLI0UkQ8g
	 CKco7rplLwT1MV93356NZ2LdjcKbS2HS/3bo7CVMQLtLEQLrejG1LLvBjlFIJVYSUdar/
	 c5NW4F4B8ZrwMJCdhhcTyxOQibiPNPRFTEL2tPKQpZ5pmvuiageX85dh5eActmXbpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JkAfDzMa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="MgJZlV/q";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C67B606A334;
	Tue,  8 Dec 2026 14:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C67B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JkAfDzMa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MgJZlV/q
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796741605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5+Zo22SQmONTGRCVoXmhIxjmysMOIZ75mKvnZwUZqPY=;
	b=JkAfDzMau039BJNEvIFZK1TKuvYZAR+fDLr1nlQIp5RijDk1Hcpgrkozk6jbWcUvMtnGht
	st6dIElHkiZA3wjqeO3pamHAxTuD6PhaO7oetAk0JN0/82b9bEjvYu8ZMqIBomq3DFhU7s
	txcgKjUCMnNfnEiDZc+MN/2qSHS1tuCyCnznf0h8PSg7K28fNZQict4kzbd844OP8LX22p
	4ScuBwV4/Z0/990n0d8KIAXSyIjwfr5N0qpGO2Cwevsqnbn9Vk1k5f9t+5IUUuwKhaZd6u
	sGFGb6NgDvJudJbZm0IJzx3Kt6idWikhwGpmKfXqO6fz4dh0bI1Ugj8iNbHOAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796741605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5+Zo22SQmONTGRCVoXmhIxjmysMOIZ75mKvnZwUZqPY=;
	b=MgJZlV/quSCbTo5e8esTZujGW3WUu+m1nk4Ks33tpaO3W+yBrJLYMoOz0U36MeWnsEevz0
	v7AxUj5i8UlNJVAQ==
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Alexander Shishkin
 <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian
 Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 David Hildenbrand <david@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Balbir Singh
 <balbirs@nvidia.com>, Justinien Bouron <jbouron@amazon.com>
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
In-Reply-To: <20261207110400.1032794d@gandalf.local.home>
References: <cover.1796634200.git.namcao@linutronix.de>
 <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
 <20261207110400.1032794d@gandalf.local.home>
Date: Tue, 08 Dec 2026 15:53:23 +0100
Message-ID: <87o6avj02k.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Steven Rostedt <rostedt@goodmis.org> writes:
> BTW, there's been sever requests to me about timing the costs of page
> faults. I currently do it with hacks with kprobes and function tracing but
> it would be really useful if we could have a page fault entry and exit
> tracepoint for timing purposes.

I think the best places for those tracepoints would be
kernel/entry/common.c so that we can avoid the work for every single
archs. We can create irqentry_exception_[enter|exit]() which would be
wrappers around irqentry_[enter|exit]() with the tracepoints.

That would be more involved, I don't think I want to include that in
this series.

Nam
