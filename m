Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667588;
	b=aH9m3MxAqiXklVgNnWakA8BjdTdDC8AW2Qk0fp77tfVDgd3Y1uMeB1ujgY1XrmeNreJf
	 OKMlaVAS6bMrGBzdAwFI0/C3GMRX/RouyAI5Km5eYdHU17TmRMvETUvgCnmhU+ROPPxgg
	 FFDHSOm2v1vAaPWQjZRLtDY1wi3bew32cOan7ldoKcF8118VFR+EhOeoKsdZkvwJhcPea
	 n65NP9qsBAq1hyI8A/MdD+YwA6E5EaIUYRsWxAtKfxNOSMV+9Aw4ar4Yody8GAkJ2Npgd
	 cungfvnp3o/wVUPh5wNCnV2R5l6a72ZXI6wDFfVJXm5XRp4Si56KasHAgoffeL+RQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
	b=aruVm3G+5+VGkps2Ujbv3e9THjbK01EB7KeKrOgkeVmkpluHO6uhybq0OMh9faL+4u1E
	 Z00R7Tiv5HPQpQUksj5Z9pqN5dK9gZb7Z5B7QXeJcOOpc2926tBuo336BbH24QDO5m2+/
	 S57BGWUyujgpo5Jh2Yq3nIjrUbk86AZmx21nwQxuQJfwNSOkcxbyj+crgn1S3TlZF24WV
	 7JIeoZAQjF2YVVFRmyqLG/64Jy8YJx4lE+AZz/9Wrr7z3vFpv4QoPg9h+o9cxcC4lYvnV
	 WoKM7Xc2LKJGv7Jlc1Tr3qWNR42+UwvBbBajHLIalhHzHb8UH9nwOOPitfIsykJnRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYHcJ1pH;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1259606A685
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1259606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYHcJ1pH
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94965745d92so362252685a.2
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667587; x=1797272387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
        b=cYHcJ1pHq+qZk9JzVbKcwGi8bkQIbDmK84HkBF6EXsu+/2dI2Ee1BNR/yHCeJu8m0F
         0KPirfIjL+M7v8h4rIBrQtVFtzqR58EPOlCmIRp1SOGQqh6Cqt7/IYoumV/rqYVm0Tnj
         S6/n9BzdFQVbj3fNqmKrn3HRqEkoGGSn+D7NyYJPBRjmldnP/oPVf2G+T0rmo9JcWFrz
         wqIPcuGuA23yWG6LPAnzytz3ycVSFhDke0Tih6mcpKA+Utyeu7q5ys38hzekWLA6B2Tj
         TP49NgcedxBl3lWhvlE6iIizMkulZSVpaqSo6CQBcvHlBuijDktrHtySpYeD5m915yDk
         aoDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667587; x=1797272387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
        b=zsUOHefffFC7932yRCcG0Uhx1X5DBvv5FyL5fVd3HQ6lbaz37d0NyGDTwcAt5htv1I
         oxuRutUwre4/z6Qp2vKMoWAtXMqucu2U65a/NeL+0Dpn6+e9EKaKrAVTI5RtTD4Sdhaw
         uZk+e87ggwV2TwmJGzTSA1aeFCfBz30ITkS2UyKXaZqsgxxBJLESQyrDIULvyAa2ltod
         UYPlMQm85qTZiFBnlHxoFkjagUnqkge0u0ZwRoEhIYiCHsSBC/JtYwBvXJgDzFTRgVh1
         yzqltHjNcMt8pFEsa3f3uEbk0MMEHRIK4omMfNxKdoOPjjggEsK/eA/orTAVyWFDj4CY
         SLCA==
X-Forwarded-Encrypted: i=1; AL+hErHKb2PEuvpTTeVb4ut3G3PF30DdrnYnDaPZFqXjlqiXsBFiIBy2FlbiNGlI/EOYSTNkDF2/T8cNsBhNcrOhFBokGJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cfc21LfvJR2DNfgg7nJFwX5qIDTvx7FRogtUfSposTS1lkkqj
	QmjEU9L8shystKiMFleU73detMtcG3EfZ+QZ5sjtEU8AouBfFXjOnvoI
X-Gm-Gg: AZFdTZcrWCnXb7OUVxEupypfYryeaMOofPNMSOnnyfAq/Q/+LmCtO986EbzJEOd31j5
	iWHUyVF4Tjbr3mjgsABBqxuKSlCXD/2iZPt/aAF86hImYXIk4FEOBGjFi0BkaL6IjnU3rhqmU5Q
	kcG0/3NthqHBEBNxrtZIAE/hnT5BHWqeR5IE2GZgmB5SU6MSFUI5qC+phrGn0tbh5RU+VWDURye
	H+yfWj/iBJLlzvIMnKS8nrX5PdJynTomJzWMzmyXRkgdV5WgEEJUVCqFWn5GdDqhAvsTFq7Q4eq
	6uc14SjnXmUXOn0PWR/cAk85cawZuGE2noXEdfrk6GXb5EwrCmVNAOvnj/vihSvP4LwWXFujHyx
	lrGGVE8azOIY3V+kke39lu+UjbeA6VvwRBYMSlg75KQbe6tvLYb2vD4nSq+cM+4l3+WFJpsnASP
	ROVNISeI+M9n5//NiGU8RDOAusAAPWZBkEUrAkYYYlapvY75Jimsnl16b+L/h2Z/l3K+P2eRkf/
	t7LkvlEDJ1IbocTa7IyhHF2HmXQ+E7o1uSA3aSubHYbsMg/8ZoCFEVnk6+r9lCuxeJjDy8CUNh9
	YnS2NaTAblFS7AAuhc6JLCYdfciWifKmYpCxtMjdlN6LNuk+d29kZpeeSiidAdWV
X-Received: by 2002:a05:620a:29d4:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-94a82f12a0emr1764247885a.80.1796667586586;
        Mon, 07 Dec 2026 10:19:46 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47d6f9sm982820185a.10.2026.12.07.10.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:19:46 -0800 (PST)
Date: Mon, 7 Dec 2026 18:19:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: deduce@gmail.com, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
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
Message-ID: <20261207181941.3384cac2@pumpkin>
In-Reply-To: <axbZLf14HnDcko0K@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Mon, 7 Dec 2026 17:05:01 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> Hi,
> 
> On Sun, Dec 06, 2026 at 10:19:15PM -0600, Lawrence Lin via B4 Relay wrote:
> > From: Lawrence Lin <deduce@gmail.com>
> > 
> > Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> > adding weak function"), ftrace_module_enable() checked every ftrace record
> > of a module being loaded with test_for_valid_rec(), scanning the whole
> > module symbol table per record under ftrace_lock. Commit 976c208caaf2
> > ("ftrace: Speed up module enable by binary searching module symbols") made
> > that check binary search a sorted copy of the module's symbol addresses
> > instead.
> > 
> > Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> > mcount_loc table") fixed vmlinux at build time, noting that the real
> > solution is to not add a weak function into the ftrace table in the first
> > place. Modules are not covered by it, and still keep such records: a weak
> > function in virt/kvm that arch/x86 overrides inside the same kvm.ko keeps
> > its mcount location, has no symbol, and stays in the table disabled as an
> > __ftrace_invalid_address___ entry. In an x86_64 distribution build of
> > v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has any.
> >
> > Do the same for modules when they are loaded. In ftrace_process_locs(),
> > after the locations are sorted, find for each symbol of the module, by
> > binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> > and zero the locations no symbol marked. ftrace_process_locs() already
> > skips zeroed locations, so no record is created for them, and
> > ftrace_module_enable() no longer has to check records or build a sorted
> > symbol array; drop ftrace_mod_syms and the enable-time check. This costs
> > one bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> > time once at load.  
> 
> Are there good reasons to have this code at all? Wouldn't it be simpler to
> mark weak functions in modules as notrace, as proposed here
> https://lore.kernel.org/linux-trace-kernel/awFSpF86nx3t1g07@wp.pl/
> ?
> 
> The one reason I can see is that those function will be traceable if not
> overridden by strong symbol. But is is this really worth the additional 
> complexity and module load overhead just for 18 kvm symbols and maybe 10 
> more from other modules ?

With so few weak symbols to worry about, why worry about the optimisation
at all?
IIUC all the ftrace requests are first looked up in the symbol table,
that lookup won't return a weak symbol so the corresponding ftrace
entry is never referenced - or have I missed something 'blindingly obvious'?

I've also been thinking about the table for the kernel itself.

AFAICT scripts/recordmcount.pl locates all the relocations to [_]mcount,
build a list of the addresses, and adds it back into the .o file.
The kernel link merges all those sections together.
For arm/arm64/riscv/s390/x86 the table is sorted at build time (by sorttable)
otherwise it is sorted during kernel startup.
Kernel startup also patches out all of the 'call mcount' calls.
At run time any ftrace request first looks the symbol up in 'kallsyms' and
then does a second lookup in the 'mcount' table to see if it is possible
to insert the trace hook (loosely re-instating the 'call mcount').

Why not add a bit to the kallsyms table to indicate that the function has
a patchable 'call mcount' and remove the _mcount_loc[] array from the loaded
kernel image.
It ought to be possible to do this in scripts/kallsyms.c.
Still run recordmount.pl, but make the output section not have 'ALLOC' set
so that it isn't loaded (is that possible??)
I suspect it also ought to be possible to make the table have relative
addresses (like the ones kallsyms generates) that ought to make it easier
to parse at build time, especially for relocatable kernels.

You do need more than one bit, on x86 there might be an ENDBRA and I think
ppc might have 4 or 8 bytes between the label an the location to be patched.
(I'm not sure what arm64 looks like, it has an offset of -8 for something.)
But that is a few bits that could be added to the symbol name entry
(I'd probably put them and the symbol type (currently compressed with the
name) into a separate byte - cost maybe 4 bits per symbol.)
On my x86 kernel mcount_loc[] (8 bytes per mcount call) is pretty nearly
exactly 3 bytes for each symbol on kallsyms.

Does ftrace allocate another larger structure for every traceable symbol?
Or just the ones that have been actively traced?

David

> 
> Regards
> Stanislaw
