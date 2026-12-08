Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753426;
	b=Wd8Ue2HvbkA3YP2PhFcO6Y5NknQ3Tg9kR9a4WieaSA8P+C0Vk425Wxx1SiHUSIeykug6
	 ZfWGY5RC7KprnPa3IuW+Bj3VC5F+25cpRttC/MXS4O6v7KoqRj/qoudWrOWeWiY2qbqE9
	 0xWy4B6jrK0c81wCw6gcp3OiIhs6P/RtQp9nLQRfB9mXIXzdDazMcSzvZLHC+KAtuu7aw
	 VrnztsxLGedwqs7nU/7yZJbekZHlset8vra6aGDWqv3ro1H1dCmbV7/owJgqXAn0WMIij
	 +ScfyYFHbpxCwe70DNt8omMNsm2rKnTnlXZgaNo3phIDthlgrjv0DSTb2vTgsClvXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753426;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=SO6I0HCmsSq22ylzmbt/i3w5TpdetSZH57y96b6Ure4=;
	b=eo7cxWWqnOW84ZIf/QTrDomv1MvMwWtsbABvCDV6K6Trdhg0U3zh+PTYSx6H4uHCtUSG
	 7UoaY/o8rcBmVXbs9FotRzycTQE/AthkO17qPaNKVpREqkOwcucfArnc7rpqJeV4iCUQ/
	 d4wzIZVirn/w9tdk8Kyb3pMDU3iSKWhzsRlPRTPd7XXexlwDTCOxLvYNap1xxRBRvhWeG
	 qTTHMbJRGuf2a7R5SHJ7grDHk1O/0mhBn6PjYyDwguCX0PJgowMVu0ZpbJoKO243ONASC
	 yM+L978eauFBzE1zx7lRm/myQ2leiEablhAzRiScybCrSb6b6JUJBAp/czLZ8YWQ1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=QMikrSqs;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D82606A31D;
	Tue,  8 Dec 2026 18:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=QMikrSqs
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 75B21A6811;
	Tue,  8 Dec 2026 18:10:22 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id A413280011;
	Tue,  8 Dec 2026 18:10:18 +0000 (UTC)
Date: Tue, 8 Dec 2026 13:10:17 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Stanislaw Gruszka <stf_xl@wp.pl>, deduce@gmail.com, Masami Hiramatsu
 <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261208131017.2c70c746@gandalf.local.home>
In-Reply-To: <20261208154003.4de9ed25@pumpkin>
References: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
	<20261207233121.3be2a7f0@pumpkin>
	<axfbqM9a1IV-qRjg@wp.pl>
	<20261208112914.689f047c@pumpkin>
	<axf6aCvtRMOljYGi@wp.pl>
	<20261208093217.78d9ac07@gandalf.local.home>
	<20261208154003.4de9ed25@pumpkin>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: A413280011
X-Stat-Signature: 69krz1di4i1kdw9mxad9yioncj8bxx6r
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+olVRQ+8m+WLJZyp5eDYe/NDiDF2gwsXE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SO6I0HCmsSq22ylzmbt/i3w5TpdetSZH57y96b6Ure4=; b=QMikrSqszpRJRIcomoHffN1SBV1Zcj6cFCjdvwdZDtZJqGvSdyAb/Jra699mU2S+B9Qe/cOiOSSjBR6U08oe0mZIprYkfV5yKPuwS4DZlJn3UVqdNZscnsaZjk4qvdmC5Wb9Aa0n2w8SZIFxrgOmbAfnm3upMzqodYyGMZ9S5+E=
X-HE-Tag: 1796753418-583269
X-HE-Meta: U2FsdGVkX1+KouRA/1BWSgFqPmvAdxO3chjn7MyfsUigQy14m/o8rCfiG1AEYrGHFC8uOAKIWWq3/kWZ7azHXe68akMTbWftM9uid3tisUu/VLB2bl3JPNRdoqdbGsMYDR+nuhOVKsdXNVNBug+U+wJI8MgN2sDj2Avps92RNwi3Y6L9hhBaZJIquU1YCHV3Dxee95vn/DyxtlfDpEMHxU/8j1SZVMjGOBWkDqWYwjE/38ikfijHIYmTpc9j35bLSnBYbS2Gp2sf2A1neRed4kVkMC8Dl+KEv99uoGPV/dDbfIVhlTmyAIe15yacuOF5uo/CgCDONjlru0GGyVT/Q4EvpsTIf09Z

On Tue, 8 Dec 2026 15:40:03 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> > 
> > The thing is, the tables have to be ordered by address not name. The
> > setting of the events are done by name but that's the slow path as it's
> > human controlled. Finding ftrace locations is done at run time by kprobes
> > and other functions at execution time (hot path) based on the address of
> > the function so the way the data is stored is optimized for that.  
> 
> Does that need to find all possibly locations, or just those that
> have already had a trace attached (normally much smaller).

It usually is to find if the location is managed by ftrace or not.

> 
> > I really do not see the advantage of storing tracing data with kallsyms
> > especially as a lot of symbols are not traced.  
> 
> The kallsyms code has three big tables:
> 1) Symbol addresses offsets in address order, 4 bytes per symbol.
> 2) Symbol names, variable length records in the same order as (1).
> 3) Sorted symbol names, indexes into (1) (current kernel) or (2)
>    (with my speedups).
> There is a much smaller table that contains the offsets into (2) for
> every 'nth' symbol. Currently every 256th, but 64 is a better choice.
> The kernel I'm running has 124k symbols.
> 
> The mcount_loc table is 8 bytes per call and has 47k entries.
> So you could add 3 bytes to every kallsyms symbol for the same memory use.
> All you need is the offset to the place to be patched.

Note that some architectures (arm and powerpc on some configs) extend the
dyn_ftrace structure with another pointer.

> 
> kernel startup reports 46k symbols and allocates 184 pages (16 bytes per symbol).
> In total that is about 1MB of memory that is rarely used.
> I'm sure that could be allocated 'on demand'.

Possibly. That would be a bit of work though. I'm guessing you would
suggest that the kallsyms save the locations that have mcount. Note, that
the addresses are not necessarily at the start of the function. Before
"fentry", it used to be at mcount locations, which is after the frame is
set up. This is architecture specific. The kallsyms tables may need to save
the offset of where the mcount call is as well.

It would also have to separate the conversion of call mcount to nop from
the pages. That's usually done at the same time the pages are created.

I'm not saying it can't be done, but it would be a pretty big effort with a
lot of invasive updates.

-- Steve
