Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674403;
	b=QeVfkY9KlT3QUZGj7FmmBipjK5eg8mhhj3y0hF46Gt6HWlAhKhgXJhzvR42PhJt4eedJ
	 ZiIACUMGK6GpOH03rLdRXvtxGevlITp4XDJfaVJHOqZFBka5LxTwOAdtojj4Fr/ArM9zH
	 YM474L8tLXrisBIB8v0nOS1GK1WLyG3J3XZpk9avNL53IvshMIHk1xfat6i73vm0U4RMC
	 OlxsaC/NiSZBX7yQDXG5pHinuS/2TcsSG/CYj9cZMlPiev9tExtBJpwv+pb+stIGDutpM
	 yRiLsjZs9+zoeEiaPcNPyn0bQyEELGFepSOF1KB8NALO67n4x2ys5NKC97eti1BFQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674403;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=X50jQQatiynzlmFk/r33I4rYzQ0VYlZ7EJ2yyuquEvA=;
	b=doaVd30ZNeT+kf/2Ck2CChvSItPY4y2RgByhyOG9Wr2Xgev5CNPTWkfbcWBR1puTFZcQ
	 Mj4vUVcTw7GhSXmISpcncB8X9bEns/hXKAXFLozBgdPFuX2WepVQUjUkk3G1tyKKDNZ3E
	 4fOUM6sjfoa478CM0aROJYYs4vKGQzpx1CIc0RU8vrsAXBlPu/S/YxnUeJMD7vimHMJ1I
	 BbzvpJ/nUcBT+2db/vPBqp8r6y3e/c7YIN2gV7FYM77wM6PNr4d0BYcyUueRK1JbwAh3P
	 cFeZPg1xvezWbXEW3HmoRecmRBnyJVpt4iDt4Xnc+F9BTpC6kZ/t5MaETSqCOXQpt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=P32OZ8eA;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E15606A31C;
	Mon,  7 Dec 2026 20:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E15606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=P32OZ8eA
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B56B2A0A45;
	Mon,  7 Dec 2026 20:13:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id 3073A2002B;
	Mon,  7 Dec 2026 20:13:11 +0000 (UTC)
Date: Mon, 7 Dec 2026 15:13:09 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: David Laight <david.laight.linux@gmail.com>, deduce@gmail.com, Masami
 Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261207151259.6856a23e@gandalf.local.home>
In-Reply-To: <axcMzCDtSkvU_6Oo@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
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
X-Rspamd-Queue-Id: 3073A2002B
X-Stat-Signature: wzcpbf5ohqesh94gsnxy5h67gk56wnxg
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18AP/PlBzqxJmStkzB/NqAj68XIR+IA4Pk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=X50jQQatiynzlmFk/r33I4rYzQ0VYlZ7EJ2yyuquEvA=; b=P32OZ8eAilrFz1OGfYbaO422Rwt5LDF2ev8aEg9318LGhVcJvWFovj/My6sa4WbaswjZTm7zJ9ULqhB4UfVeUODqW4AANI9kI71EjKa1XetvpcbgcaRBjcBho9tdM+WG1JSE7GWKf3JkVo7wInv85bfYLftAEWCHwRfsq3oP2GE=
X-HE-Tag: 1796674391-840638
X-HE-Meta: U2FsdGVkX185zG9jh+p6ws9FWE2U3LBeX3Pg4BrT7/kTr5AFjjgECKp9vI519M7NRPqS2CsmYT4yP9cqE4hxBRQjuRSSK92m6GI0bayrtpeqQrLopFEn7hAvwU4QZYypYphTG1RXH0RSisbWdyf7MpqlZIXqdguUyx+tOUATWeWNt5XRv7XjQ18fLHFbzq5jouqo1UiYMNa7XO/DMyf+SXDAQ2o/BkAei1LcNmOqww8jbBkyhGzkIB4/jTI+qMt1Ezrpr0xXWd3OoRWLtzaDk0zRPV2HKsZX/2quTKKYxE69H6bELAs6BzVUUWGPAHQK

On Mon, 7 Dec 2026 20:45:16 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> > Now, I forgot what's the issues to doing sorttable and removing weak
> > functions to module code at build time. That would remove the need for this
> > patch set.  
> 
> One possible reason is the build-time overhead. It has to be done for
> any build module (or some program has to be run to filter modules
> without weak symbols).

That wasn't the reason I had. It needs to do the work at runtime too
(sorting the tables). The overhead of this is really small for build time.

> 
> What I'm proposing is essentially like:
> 
> #define __weak		__attribute__((__weak__)) notrace

Yeah, but this then does make it impossible to not trace weak functions
that are not overridden. It may not be a big deal for you, but it removes
the tracing scope. There's already work to remove notrace from inline, we
don't need to add it to something else if there's a better method.

> 
> [But have to deal with possibility that __weak can be used on data,
> so introduce __weak_func define and use it for module weaks functions]
> 
> This should eliminate the need for handling of weak functions in 
> modules, both at build time and at module load time.

-- Steve
