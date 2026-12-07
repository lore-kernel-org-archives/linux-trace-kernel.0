Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659454;
	b=JV8GEfPSc5wJ0QQOHWgrB+qqEhO3M9ARIAAP5UVlcdb98hV3v/tmiyqFKZ5mxesAlzyL
	 xA6LIFcxRLAwRgyVBafEvD3OiMTnWXwrB1kHW45tX/itjuPP5GmA1ookLgAYiqWW4VgjD
	 31ZAcP0POJo2UjRnyxswL+D0+R7d2LRKdQ4w/J2TdKxECuVcs8AIefC3uxYXRWfvVo4W9
	 3bTfxFmR+af2VtbxZnMRNnkw0V5Rv+X7oGIleAibYO/f+crKa64kVZ4y8azweBlaEVTFc
	 Kc9/ERS3wVXsUp56pp6pQCUzMn1+ZALXkpNV8AGvejYU8aKQP5wHa/sul7lYFwFtTdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659454;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=XzmsfSU7Fx1LRnqu5xAn/zQm9u55eOvUqAjBeVGSR3Y=;
	b=XNj1Hr0rwSNWwEEb7a2SsAGi9MGjrdTlh/axefvIKkLSuPSVSLosfApG5q4qVIjxd5Zy
	 YgVrmzw+HekixELjAAurK0Knu1YWcqQqj5FBkxQ+qjpXEOa6nMD4n61+SHDtUuglveDGW
	 nil7vC82wZAMxE6ffytUKshxV619nJ1I8YCIX6SGBQu0+RNCZug4F3vSeTxZ76ux4nGN4
	 DQWLbg1Ba2SM01ygG6ZtCx1cqgjX5HqF7z5naVVyY3kqjj1K2UWb41B+LazjKWzPdDTOy
	 8TnD8Zo/mE1L1Mh0Q932nbBKgdfHMn+nOgehfhEb6l25CHdJWwJLgHsmp2YsujkGlKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="6lFgPu/I";
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33376606A332;
	Mon,  7 Dec 2026 16:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33376606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6lFgPu/I
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E03BCA09FF;
	Mon,  7 Dec 2026 16:04:07 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id 66A3B20010;
	Mon,  7 Dec 2026 16:04:02 +0000 (UTC)
Date: Mon, 7 Dec 2026 11:04:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Nam Cao <namcao@linutronix.de>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, David Hildenbrand <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
 <will@kernel.org>, Balbir Singh <balbirs@nvidia.com>, Justinien Bouron
 <jbouron@amazon.com>
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
Message-ID: <20261207110400.1032794d@gandalf.local.home>
In-Reply-To: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
	<456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 66A3B20010
X-Stat-Signature: iyq1mcy6dba8uk7ocmggkodjrrertg6n
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+WM37eWAl9EzaHaVp9VDxvgLSn6/L1maM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=XzmsfSU7Fx1LRnqu5xAn/zQm9u55eOvUqAjBeVGSR3Y=; b=6lFgPu/I3K7RKlMN5GmkeWIruov10GS7rBVah6ghHfl8IwZHD9kskE1UC+IDrgsWltvdDmUmwU9gQcd+QTBrH33bNI+1suWoOGeD0SgYBtVQmXsA2qJzuS4naWStLaW0F2HWzEeOzUOFrUM+BynYRMhqyTBGgAgTjyLWDdO5UE0=
X-HE-Tag: 1796659442-374561
X-HE-Meta: U2FsdGVkX19H9w1NfKYGk48S6J4wko5y+RgfJI/FqnokoMwZ3IYMPnj4PMTeXa70hrHoF6jfeddlMnWrsclcqXDoOgOu7cBKxxnco6EwbP2rY0b2XR+CjNxjFNXt6O11VvPpkiB8V1caUs7MHLkrIfIhObyLmXSvzE/7h7D36IjBuJYGW3TH8MlLU6x4TW61mYgk+O1daO8Bs6KF5QCir4DumQVudW48fgMIASzsEO3dBIqg+jFf4bVfMjqQedS3ATdPasSHCB2QqaQ8Vx/crDIBv473/e3XbGkSsFXOhAvFPhHflXr6EjBeVMncBm8t3RfSADxPgWWdC12Visv74SBdhtmPVcKx3huDh3za/t6iSQgI1lvQ8kqCH4Yh3HGTGKeZlAeSKGs=

On Mon,  7 Dec 2026 11:01:00 +0100
Nam Cao <namcao@linutronix.de> wrote:

> The page fault trace points are only implemented for x86 and riscv.
> However, there is some interest in adding this for arm64 as well.
> 
> Instead of repeating the same code for each architectures, move these trace
> points into mm_account_fault() and make them available for all
> architectures.
> 
> Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
> Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.com/
> Signed-off-by: Nam Cao <namcao@linutronix.de>
> ---

BTW, there's been sever requests to me about timing the costs of page
faults. I currently do it with hacks with kprobes and function tracing but
it would be really useful if we could have a page fault entry and exit
tracepoint for timing purposes.

-- Steve
