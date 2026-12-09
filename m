Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815573;
	b=kIQ+VfxWhPjyq53+9WU/hwuhkE/by/iSWsftL/GnMIxDq6zaPRiX4nOKPP9w4lnzghFL
	 jIO9MpidBuhXRJzJIqPm4QMkFzLF6K0lU8FnVNwVWOpzgY9cI95zpBj8Sw6StaRFY4f2B
	 SEsJfOJmxBcOf907azZ46I1umv1tYCRRGo0ck5+IHrBso5Hqv4pD8XvPbBoPDj4gahuTv
	 if9k/52pd8qAHBaiu9NPSNNLlvGl3CvZiKUHMXDR4Ux8ghwnSUGukHhRtKqfnvcyf8fKU
	 8UvVRA14M3EQ+svqFX++0F5VoByoVpQ5IxY8B2LXA+zaz2OBpiNqNyT61jd2N3OwCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815573;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=N204IPOab7a6S3g3R/I/ymW5Nd6yY0oH4uMDB8mzcV0=;
	b=YJVkhNnedpiZ8Ry+YT8oJ598SQ0N+w2VcHC20/3sSecQGmyhQnzQ8E4TkaJsnCp4PyXH
	 8k8R5i6eprVgjIo0mf5/QD7yBOmwfBQdRfKKysCdDfwMMdRMqI/pAmNFvzrXxgKrIBOBc
	 my3jM9wazB+sstDj2bN3QW+MWlyWvvRnglu1NmcjkhXJ1X8TLcAOpLgKH7yp9Z4d+iRvR
	 EpUws7sxblZWIXyX+5P4czeubMC0no2/F3Dc4VylVRUvnQMiuKDvFgt80RdGXW6hbvLb4
	 5jiy2AqvdPmXE/zMRxSiJVI7PU+6e+twPE+OWvvHuz/YBGxkmwE9ljYao3+IvHgrfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Q6QFXzeD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tYEmiP0m;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8F1606A68F;
	Wed,  9 Dec 2026 11:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8F1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Q6QFXzeD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tYEmiP0m
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796815563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N204IPOab7a6S3g3R/I/ymW5Nd6yY0oH4uMDB8mzcV0=;
	b=Q6QFXzeDvoEQsQc+9uy4OHpTdiyc9362BBd2eL2Yla10WIN94lWytoizva9T2SDzxKN7Oi
	ZNXuNb1IKdTKUoh12UjFsDFaS5sd/ZjNM/su2o1tH27W4ET4dLocl5dLWmVy2vzoBh8VA2
	Sg40NoDS9TG3G/ldBraB58SBVLocWwM7kgbckzSaSPeSdCCjmRW9lxfttdsFNoSujD/YhI
	zcR14Iyb6JzFwTzYMg5WLwreD4FBBkltb/2kQ8sE+g/P9w2rjQkw9fDkNQoOdztP64pi5y
	FU27L3Q/+N+iTbjZgAkT/hqiiI+YCZVwdD+/v8hpbBgHdc7nFP8HI0500vi7wg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796815563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=N204IPOab7a6S3g3R/I/ymW5Nd6yY0oH4uMDB8mzcV0=;
	b=tYEmiP0mQuaV0kkaFqQVWuA0sskYOgeRiaa0vgMKw31EUiHzAZeJj1uhNad/zXW4Fr9Rzx
	jcC6OIqkIBboaLDw==
To: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Ingo
 Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>, Justinien Bouron
 <jbouron@amazon.com>
Subject: Re: [PATCH 0/2] Clean up pagefault perf sw event & tracepoints
In-Reply-To: <647e2aab-92c9-434b-88b1-715e9a624d69@kernel.org>
References: <cover.1796634200.git.namcao@linutronix.de>
 <20261207103735.GL2668564@noisy.programming.kicks-ass.net>
 <647e2aab-92c9-434b-88b1-715e9a624d69@kernel.org>
Date: Wed, 09 Dec 2026 12:26:00 +0100
Message-ID: <87y09yzodz.fsf@yellow.woof>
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

"David Hildenbrand (Arm)" <david@kernel.org> writes:
> I can pick this, but the build error and Sashiko reports give me a pause.
>
> Anything we should act on?

I will send v2 resolving those issues.

Nam
