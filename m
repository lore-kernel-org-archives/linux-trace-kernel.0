Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668382;
	b=RfMByOD6N1eo0Q9Ikrk5qDg7PfeDfXQ0JBB4cv3jKtyylLPy5wYfZcexxyUgyfKNeACx
	 PDQ9K7MIah4Ij6N1o3hPnvIGiT5KVeCpXwM7Ndo6fVY2X9YsKzmgPWQKR6dHiQmNe1DBk
	 IsScfDB5Lgv5d5KUp/+ZJtRMfi5o6SNzCbO2O4h2yl5+jA1+k1WHtREqRUsjBjyohC69L
	 2yuh592CTte8fgcagyUwWH+NxF9/miNoo9O338/Qk3b0OOcZQF7+tHmf9Y5xPDraQ5pFr
	 e4FSCPprmkdjAtRYvLGN09950/xqau8G8AwOIresg3uIW6Z4tw+yauE7vp+xwTbT3ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668382;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=nRMpMrOMV/hND5axpZJG3nCgHQju2UfR6m0x1noXt5U=;
	b=2RJ6hGiF+0WQELjkGyG0D/58maK24N3GPwIbBfWyuhDGF50l85HTOpRn40M5/cfAeRjk
	 GTSv0GCL9lvW2T+joIPi0XLbeKPuTdsK3gRCiYUoF+IWlFpKLd3wXMtZNwkootibUR4rw
	 J2pEVsWx64w/P+tMKLJf2h7whyBHuxjJ4yFTji6NVY8FGqnYk/NwPUVYyt3lnVlWAj35A
	 MOE9zhorB4sQ1wzURaP0XaTMq5YLRrN7kA9Op/PaGIvsfaY6OpI96DPdyNJNzlNK9mSLt
	 gTRIOkOC6nnLNQZPZbUwyDWvf16Li0G1E7uXYAuVcl7LvDkGkOMtuJYBVTo7GZilYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=bh5V1GiX;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBC3606A32F;
	Mon,  7 Dec 2026 18:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=bh5V1GiX
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1DFEB140291;
	Mon,  7 Dec 2026 18:32:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 547AB17;
	Mon,  7 Dec 2026 18:32:48 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:32:46 -0500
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
Message-ID: <20261207133246.566a3ae9@gandalf.local.home>
In-Reply-To: <20261207181941.3384cac2@pumpkin>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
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
X-Rspamd-Queue-Id: 547AB17
X-Stat-Signature: jix4tfqe91w7mago5835z36tph6hu1ky
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+76jHj/2kAu9MWgnDYOaTXXVnYCDKWJ6A=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nRMpMrOMV/hND5axpZJG3nCgHQju2UfR6m0x1noXt5U=; b=bh5V1GiXVfpp1zUrH+Au/aLk6suiGXBoyP9igZC/bMidwiOQINjq/4ApjXtkh75PwvL+SGdOL4V//VEBvNtR0N8r+LzEvVeqpyck1n1B75sRs3gLyaSmUEk9NvwaxGpJtfD22Dygx1cVCstVvf8IlSomHGBJ2hQJW4EeshG594U=
X-HE-Tag: 1796668368-871585
X-HE-Meta: U2FsdGVkX1+vbHTXRM3sR51hciUMGPt4aDh5BvJ/dH0CBS+7/pBDDzZbB6p5physUNBNpefbgE4Bj3coPUEV2FBUA39x2UXc/4HyV7oUSLsv6WqCBe5QSLikRtMeR76A9Cvb6824CT0X4vGuJFDFykMCDsgjXmuPmSiX9ftNG36Cmj+AQpmVZEY5s13zNrXfwKuB98qTIUAFc/cGOBd/KvFt6vRmSjfFvLrw/a2bkZbRMpzAGDpL4giBA25Mvd6MXsQ5cv8jF5LRMq8vjMJbgPOEk68/fuuvEOvF/SC4ieBHAb1kDCdahQKO915sLsgeVelAI8p2uehNgvE6V4IHQWcbtDXBaMq5l9WG/w6CVSetrAcrVv2ZyQ==

On Mon, 7 Dec 2026 18:19:41 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> > The one reason I can see is that those function will be traceable if not
> > overridden by strong symbol. But is is this really worth the additional 
> > complexity and module load overhead just for 18 kvm symbols and maybe 10 
> > more from other modules ?  
> 
> With so few weak symbols to worry about, why worry about the optimisation
> at all?

I believe the issue is that to find these few weak functions it must
analyze all functions within a module. For modules with 100,000 functions
or more, it takes a noticeable time (seconds even). So it's not an
optimization on the weak functions themselves, it's an optimization on the
process.

> IIUC all the ftrace requests are first looked up in the symbol table,
> that lookup won't return a weak symbol so the corresponding ftrace
> entry is never referenced - or have I missed something 'blindingly obvious'?
> 
> I've also been thinking about the table for the kernel itself.
> 
> AFAICT scripts/recordmcount.pl locates all the relocations to [_]mcount,

Note, most archs use recordmcount.c directly now which does all the updates
to the .o file in place. I'm not even sure what still uses the perl script.
Probably some of the more archaic ones.

> build a list of the addresses, and adds it back into the .o file.
> The kernel link merges all those sections together.
> For arm/arm64/riscv/s390/x86 the table is sorted at build time (by sorttable)
> otherwise it is sorted during kernel startup.
> Kernel startup also patches out all of the 'call mcount' calls.

The sorttable also looks for weak functions that were overwritten and zeros
them out in the table at build time. These are skipped over linearly at
start up.

> At run time any ftrace request first looks the symbol up in 'kallsyms' and
> then does a second lookup in the 'mcount' table to see if it is possible
> to insert the trace hook (loosely re-instating the 'call mcount').
> 
> Why not add a bit to the kallsyms table to indicate that the function has
> a patchable 'call mcount' and remove the _mcount_loc[] array from the loaded
> kernel image.

Note, gcc and clang can build the _mcount_loc[] array and recordmcount.c is
not even used for x86 and arm (and possibly other architectures).

> It ought to be possible to do this in scripts/kallsyms.c.
> Still run recordmount.pl, but make the output section not have 'ALLOC' set
> so that it isn't loaded (is that possible??)
> I suspect it also ought to be possible to make the table have relative
> addresses (like the ones kallsyms generates) that ought to make it easier
> to parse at build time, especially for relocatable kernels.
> 
> You do need more than one bit, on x86 there might be an ENDBRA and I think
> ppc might have 4 or 8 bytes between the label an the location to be patched.
> (I'm not sure what arm64 looks like, it has an offset of -8 for something.)
> But that is a few bits that could be added to the symbol name entry
> (I'd probably put them and the symbol type (currently compressed with the
> name) into a separate byte - cost maybe 4 bits per symbol.)
> On my x86 kernel mcount_loc[] (8 bytes per mcount call) is pretty nearly
> exactly 3 bytes for each symbol on kallsyms.
> 
> Does ftrace allocate another larger structure for every traceable symbol?
> Or just the ones that have been actively traced?

The _mcount_loc[] is converted into a descriptor table that holds the state
of each function (what's traced, how many tracers are attached, etc). You
see this output on each boot:

[    0.095195] ftrace: allocating 46388 entries in 184 pages
[    0.095198] ftrace: allocated 184 pages with 4 groups

Each group is sorted by address for quick look ups.

Now, I forgot what's the issues to doing sorttable and removing weak
functions to module code at build time. That would remove the need for this
patch set.

-- Steve
