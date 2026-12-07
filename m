Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671879;
	b=hKEbw+lIh7s2Urjqb+CbfFWuzzB5SKcfCRJLBrjR3CyAyhdGa3FfUL3HOLaObs6QfVYQ
	 xRFJCw0GoJ8YWW1gcbteJHyzdmucCbN5jYKa1OariCK77pr+DW84d9eq8tTrt0rdKPUoF
	 gYYyRfbqlfzfb+pkID03e6SxRAXfFWj0Q+1PrsDmUAPktGe4Z71fVTDUpax0b9P9EwfQB
	 p2RX93xGMpT8z7WrVMqC9Ex26nGPcE/0xCbld013ZQwRitjQCS2dF+6RVbGgXnlO4+5SG
	 HTpxcXFG+HW0nv3czKDZSdcGucxLRkNkrVgPX15+T4ELXKiWY+eKwYSwaY3Far4dGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=BbNLE32iGnLFGLuxrnkVX5OV9yAoUA08nkPDFNZ64I8=;
	b=B5JgIa9REBXXp5RdkDxLwmZ3iz+0lLy+fOEvApHGOYpmYlbRAtspuZir28oY/bcsi4G5
	 RJzHsOztD9noPzdYoxSGigK+2BvJ0bd0gHwNIBfflP/ov9NlbN7vqwfzALBpTQNDf2O7+
	 dRne4ZYv3xQBuiqeAMhB11HeXx/7h6SMj4MUfI0WyKnbedNgK5KEFlEZ/PVm5GFP2pGBN
	 99kYYb46pANfKXXkphr/vYnNIYF8Iuh/XbZX3foxdh9542okzgZ5O1KuGJi8WrKIsoksl
	 AbMS/uJ97YyONPlZQ2vNZNiIsK7SrgpTFHh3Qq9At2ojaXV4CxoFTAwwFCavBs6EC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=gz4Ed1Ci;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7792606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7792606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=gz4Ed1Ci
Received: (wp-smtpd smtp.wp.pl 24668 invoked from network); 7 Dec 2026 20:31:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796671875; bh=BbNLE32iGnLFGLuxrnkVX5OV9yAoUA08nkPDFNZ64I8=;
          h=From:To:Cc:Subject;
          b=gz4Ed1CiXb/wkLWR8BEIHWADgXSXRIaFOHcC63PU9y+3tcT7JKU/+I2KZK7xO5ITm
           ZCqe8ixFyVrJ6ZBVqA+tX5L1XsK8+bSzpRsgWe7GMQPzJPtGtYXIDxV6SDRNbhvAmp
           h+/dVvAheFyBAFiOyCiapvLKOxw2Snzi5ifs57/W1pEZclz77/Vn96WfTSVQFAZ4Wv
           m05sILtxI2K+VUEKlO+0G0JQxmN/zN6jVIBX1wi5dkAGX9+Stw9jZrJ6OIaO7uu6ba
           TrdHzn7fY8DmOojw1g1DYqfkQ8ZHOj0YRRJFtziRG/xRqxPOl2bMY8yUajR2eg9Lzg
           ccAiU1F+aDmQw==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <david.laight.linux@gmail.com>; 7 Dec 2026 20:31:14 +0100
Date: Mon, 7 Dec 2026 20:31:14 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: David Laight <david.laight.linux@gmail.com>
Cc: deduce@gmail.com, Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <axcJgk6lT-t7NbZm@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
 <axbZLf14HnDcko0K@wp.pl>
 <20261207181941.3384cac2@pumpkin>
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
In-Reply-To: <20261207181941.3384cac2@pumpkin>
X-WP-MailID: 9a2f0a63bd60ad36828ad5d9e9baeab3
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [0TOU]                               

On Mon, Dec 07, 2026 at 06:19:41PM +0000, David Laight wrote:
> On Mon, 7 Dec 2026 17:05:01 +0100
> Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> 
> > Hi,
> > 
> > On Sun, Dec 06, 2026 at 10:19:15PM -0600, Lawrence Lin via B4 Relay wrote:
> > > From: Lawrence Lin <deduce@gmail.com>
> > > 
> > > Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> > > adding weak function"), ftrace_module_enable() checked every ftrace record
> > > of a module being loaded with test_for_valid_rec(), scanning the whole
> > > module symbol table per record under ftrace_lock. Commit 976c208caaf2
> > > ("ftrace: Speed up module enable by binary searching module symbols") made
> > > that check binary search a sorted copy of the module's symbol addresses
> > > instead.
> > > 
> > > Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> > > mcount_loc table") fixed vmlinux at build time, noting that the real
> > > solution is to not add a weak function into the ftrace table in the first
> > > place. Modules are not covered by it, and still keep such records: a weak
> > > function in virt/kvm that arch/x86 overrides inside the same kvm.ko keeps
> > > its mcount location, has no symbol, and stays in the table disabled as an
> > > __ftrace_invalid_address___ entry. In an x86_64 distribution build of
> > > v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has any.
> > >
> > > Do the same for modules when they are loaded. In ftrace_process_locs(),
> > > after the locations are sorted, find for each symbol of the module, by
> > > binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> > > and zero the locations no symbol marked. ftrace_process_locs() already
> > > skips zeroed locations, so no record is created for them, and
> > > ftrace_module_enable() no longer has to check records or build a sorted
> > > symbol array; drop ftrace_mod_syms and the enable-time check. This costs
> > > one bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> > > time once at load.  
> > 
> > Are there good reasons to have this code at all? Wouldn't it be simpler to
> > mark weak functions in modules as notrace, as proposed here
> > https://lore.kernel.org/linux-trace-kernel/awFSpF86nx3t1g07@wp.pl/
> > ?
> > 
> > The one reason I can see is that those function will be traceable if not
> > overridden by strong symbol. But is is this really worth the additional 
> > complexity and module load overhead just for 18 kvm symbols and maybe 10 
> > more from other modules ?
> 
> With so few weak symbols to worry about, why worry about the optimisation
> at all?
> IIUC all the ftrace requests are first looked up in the symbol table,
> that lookup won't return a weak symbol so the corresponding ftrace
> entry is never referenced - or have I missed something 'blindingly obvious'?

FWICT we want to avoid __ftrace_invalid_address___ in
available_filter_functions.

Some user-space tools already handle these entries, see e.g.:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=730067022c0137691b27726377c2d088f7f8e33c

But there may be others that don't, so exposing these entries again
_might_ be considered as breaking user-space.

Regards
Stanislaw

> I've also been thinking about the table for the kernel itself.
> 
> AFAICT scripts/recordmcount.pl locates all the relocations to [_]mcount,
> build a list of the addresses, and adds it back into the .o file.
> The kernel link merges all those sections together.
> For arm/arm64/riscv/s390/x86 the table is sorted at build time (by sorttable)
> otherwise it is sorted during kernel startup.
> Kernel startup also patches out all of the 'call mcount' calls.
> At run time any ftrace request first looks the symbol up in 'kallsyms' and
> then does a second lookup in the 'mcount' table to see if it is possible
> to insert the trace hook (loosely re-instating the 'call mcount').
> 
> Why not add a bit to the kallsyms table to indicate that the function has
> a patchable 'call mcount' and remove the _mcount_loc[] array from the loaded
> kernel image.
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
> 
> David
> 
> > 
> > Regards
> > Stanislaw
