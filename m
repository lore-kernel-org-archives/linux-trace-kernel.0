Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084639;
	b=gP781D0MRU7lfb50QidKOXSKHLOdGpz0ojpHxxUTodp1iztxKaBG9T5izTNkzAXX1qcD
	 7DD+duKXpP6rcfLFcJ9s3IYD9u7TdX1CjEG0H97c7zyq5xDB4wfgt2fhdfzZI2bRtdvme
	 yMkkJU26Q/aWLqqLIg+6DJkzfLWuXqFrL73c0PL9c93DKJT9hCmCms9lvQ2u1OhFnJ9qm
	 Y4BeQc0BM5pjU4C76ExOI3r1HHRbb2AA2TVbgBF21Dm6D/LztQwuBTSCWG+4/c/aJNEfQ
	 CR+6gPGlCtJ8Poa4hcDQPBEHlDD/fbDrFpYAHZM17DBFmtOyl5rk1DPZtXWXLiEoTuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084639;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=FUBH/IaUoaHMEkVNb89+JZZCJkY5kT6SGQc9MDymZ/k=;
	b=ugoEB7a1fkS9ZhOqer3pHLUblP6Mw2rjwV5fzSXMgkS7dnE94Hctv8fL9K+NqZduZ+XV
	 0fO0f6VLlN6g0c9MQh22ZWuFBmtLYWzlEoSMrQf4WCX/Ak4CxBkWyqpIA12MkV4LvlYC8
	 1qlXm5cRUbZO4hJoNB/7ClBV5O1O9KhU5mcroN+l8wfauvJbrdvZJbmUekaCJiX06DK8c
	 khNArgaG3sluJPp5nk0aIey9Z/iT9fSKZr2wqutu4hgGgzju5RcF/D+QUCP3vQO8bfpzZ
	 Kt/5J25RSfk+HGXGq+lIXOtja3GBBmy+292xgvLltYoqeJDK8wJYh7EhHgpmqBRuSWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jHBbIfmT;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFA4606A31A;
	Sat, 12 Dec 2026 14:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jHBbIfmT
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EC491120C8A;
	Sat, 12 Dec 2026 14:10:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id CEC8D34;
	Sat, 12 Dec 2026 14:10:30 +0000 (UTC)
Date: Sat, 12 Dec 2026 09:10:29 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Lawrence Lin <deduce@gmail.com>, Petr Pavlu <petr.pavlu@suse.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261212091029.71b89c3f@robin>
In-Reply-To: <20261212090645.7087d6d2@pumpkin>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
	<20261211093604.7a207671@pumpkin>
	<20261211170315.3a0fc351@gandalf.local.home>
	<20261212090645.7087d6d2@pumpkin>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Queue-Id: CEC8D34
X-Stat-Signature: dormdehfjapd976xinr9krd6cceosdj7
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+ydoG5EMacVL9sTDh4grM4wPQi23Oy83Y=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=FUBH/IaUoaHMEkVNb89+JZZCJkY5kT6SGQc9MDymZ/k=; b=jHBbIfmTJRYgXaDsKBVLICsoVStQQQUYeDMP1eXBe5mtHYKrcpL7c+QHpz6CnWsS3ZVsPrQLYli8JuwyLPRa+o6b0+kmTRtT9A8fV0kHxne2xnAXjJ/fxOeLEEXzfLYXwl3D+7jSYV64Cfua2rMqdKgcdwGKADW05jnhTOW26gU=
X-HE-Tag: 1797084630-116434
X-HE-Meta: U2FsdGVkX18HHg/nhZL6ypnGCKuUwC7ftOkD/R9ZUKHc7td0gMsNu2T24uWvJ3N4qG1MqtUv35X8YUg8OO5DIc7mYHorij+jIOwuK/lUDJasePKZdLUdyMQpNGBTLffnaPnuMs4v2YnpimzoW/43TlQ6FsBOk8QVqQ7E4JzIn9FYGvUxcnuGwnINi+V+hOcWOBppAqpGmHCKCXIyoKPgmFaHIceMkL+O2RPk0ffMdEf9na7SkFWL01s+ABB4hEa9e/R2gfr2uUDlub99+BILVkl+27I7nRZKVOwBGRflmF1BORrGEHeDDptnrDbHkZnAiBLeKdhljdMIlDbPcEqx8Xu5cQAx5u86

On Sat, 12 Dec 2026 09:06:45 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> > > Just zapping the reloc type a build time doesn't work.    
> > 
> > Why? If they are unused weak functions that code will never be executed.
> > Why do we care if it's updated or not? We just don't want them in the
> > ftrace tables.
> > 
> > Or am I misunderstanding something here?  
> 
> It doesn't matter for weak symbols (they should never get called).
> But you don't want to leave in the calls to mcount in functions that get
> removed from the symbol table by 'strip --strip-unneeded'.
> (Whether strip-unneeded is a sensible think to do is another matter...)

Do we do that? That is, do we strip out symbols for functions that do
get called?

-- Steve
