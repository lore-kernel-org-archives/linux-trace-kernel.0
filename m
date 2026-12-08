Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751889;
	b=HQJZKTB92y4vojXTaTrWRFz2VyPi0WlbVgEI4w0HdHGf3UKuQT6TiW3xxDAUMRr0ptG5
	 B3jeyrlkSvVf7N2srmzXZqCFL4FdQDJWCCVTxprqKMmGCxdEXLS/hSfVg1OUEkbLZtyzl
	 M3GHrfvHdbM1jWk5sQT7cx39XEL0bF1ScR5dquGQHss9Ww654LntLd0UNESZhVXqKCsX0
	 uV0cVyB0btTPmhpg4aLqRWpXctALXlKz3bWpj66pDllfghEUjsgDWJ1TVQpypqO8TPJ2c
	 TbQLkDrvyqdfXVFS3i2qcy+hPaJBpTIlA2IlqizYrqSlxuCBidqO9z6Sc3cedp1D00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751889;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=4pNRSZxbEFpi2Q9UUBQYichENyN8k45OnFrIKY4uZqw=;
	b=ufOm3FnvJ/iAM8VJMs8bBZABLidsm+ZqSXekNvqclE83SUyFTsTyZNKHuF43ZXGmViEw
	 Q7FODJKw8w2tOZpXXUnIiO9GDLQKrsdUo+vOzpMZwvPMgQvnWfANy8ZhkOjV1La/Zk/kJ
	 nRvI6E9pBHRFAvk4GKuhRiyRmkc1m2B8yiyAxC7+EciDYDJaTIrDlKxFroSlwILlUUBJH
	 mf5cKWV++q0q6OVJqjgf80FQs8EKh7+k7kRskq5IH6vtRYOGMfkUZhpAUpQQHo9A75nLe
	 lyMzxV7nmnGbrVrfN/t7pIZy09+Atxj5AvKChongc6pHhWdamVCGXa5Y9Y1l8u0HgUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WBX7tBqP;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D9F606A32F;
	Tue,  8 Dec 2026 17:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D9F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=WBX7tBqP
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8464CA7232;
	Tue,  8 Dec 2026 17:44:44 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 3178B80013;
	Tue,  8 Dec 2026 17:44:39 +0000 (UTC)
Date: Tue, 8 Dec 2026 12:44:38 -0500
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
Message-ID: <20261208124438.1827522c@gandalf.local.home>
In-Reply-To: <87o6avj02k.fsf@yellow.woof>
References: <cover.1796634200.git.namcao@linutronix.de>
	<456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
	<20261207110400.1032794d@gandalf.local.home>
	<87o6avj02k.fsf@yellow.woof>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 3178B80013
X-Stat-Signature: jwzmx1s5k7ib1msrrwynxtbpxmha331n
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18wCgzq9uHLiRefszk/4wisSD97jpVsHAE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=4pNRSZxbEFpi2Q9UUBQYichENyN8k45OnFrIKY4uZqw=; b=WBX7tBqPfJX6KsmgzPMNspa2Wzxj/Uqz0tL0XzzH4qwTdLReIJ8sPcn2ktQj8nHOFZ28uTFmgeOwTZ9OGQb8By61s6u3udXd3llKnKT8rymUNMHmpLqCKphtm1qSPcXAcMxAY1gs1A+8vIOZeGj4WNB29JuCyRzFFuiF4PCPftc=
X-HE-Tag: 1796751879-830636
X-HE-Meta: U2FsdGVkX19ujZnn9jfsdsipfeaegdoM42imtNcMs8CD6Dvy7rE2IR033EkxHybgmgiEdWfYnTfMOmTJdMnxCQ/+DDEKePc/F8sUCIsPwxu5w7r3iCJE5m21QWM4MftrPMxETozjbakIYDipov7os8LXx8/pM+wcLDVgeJv6umWlu88Phgf3GcLlRn0ai/+Oh9RitxBVa8qnauslq3UxrztkiqnKaHFHgZ+TM4bZzyFwhk73NVB01zIwjYJLQwQAXLIhA7GuqL3PjgatpJ0DI3y7f35fswSLrJy4ivMFVypW4bMzdhKWSMt7Zjiu/Npif5fLOfExdwsbnIwJ3WvBVTIwi5nGt41k9P/qJSfqBLaV+oMN20wx/SpVstzoBJBbjnMeDl1UQvBg1+zXvFqG7w==

On Tue, 08 Dec 2026 15:53:23 +0100
Nam Cao <namcao@linutronix.de> wrote:

> Steven Rostedt <rostedt@goodmis.org> writes:
> > BTW, there's been sever requests to me about timing the costs of page
> > faults. I currently do it with hacks with kprobes and function tracing but
> > it would be really useful if we could have a page fault entry and exit
> > tracepoint for timing purposes.  
> 
> I think the best places for those tracepoints would be
> kernel/entry/common.c so that we can avoid the work for every single
> archs. We can create irqentry_exception_[enter|exit]() which would be
> wrappers around irqentry_[enter|exit]() with the tracepoints.
> 
> That would be more involved, I don't think I want to include that in
> this series.
> 

No, but it would be a great second series ;-)

-- Steve
