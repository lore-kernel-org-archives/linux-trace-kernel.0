Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672721;
	b=frPcR0aX0dBDf5pjc6xbdUTQ+RwI2RtP4cpJ77n4L/IZz9PQnKAxpfm2DcYIGcsQoj5w
	 cUsR4hunNZ7t9lun3Z+iSH9ZctIKjN1KItc+DmBqCY7TFzQKT1j4qJUreU+xUBABt2kpm
	 dBiXEAhYWwbjE8bzGArqPDyXepQCbiRh+2NagAKPfOgG/1l2PLRDHaWqCYBCE0VF44ck3
	 UuqRCHV4f8AClYfeX1zn+4F3ZFAll7S1TVS4QzX3dpRDSdYzD+P5zjVQ/dmszpIHzntye
	 C6Ckh/vIEsiY8rWhqbH45L5JnikRBXzA5gaLenw8Utlsl9Tyjc7sUJso59mPjGvhiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=ZqViTPsiTU4L8b54KYdz1v5S8BldeFAnA0/tJ65Ld+o=;
	b=bmYb6/jBkiBvU3tSF22ZsM+CcyfFLj1B/6PblSOvg2Hd5a6Ez36Qggezwgwpgt5jEuxI
	 waRpZEtkju+bnTlpf/bbQTGxcgQjofbRdeBokt737+pobvyii2X07DLCZmaN5F+suB793
	 WZUd+zoc/s0C26Ozgz0Nl5F012qPJD6ULYZfG1bUCK4CWP9LOw4oeIHSENWLojEH5sxFC
	 rwKSStto47l+GBkg56h5iKsXIBessyVGqBHiDCPx/eNVP5Ybr7gawYl7O3cyj930Vbe+a
	 jZwB7SpboT54qglB7qry+DRsaiv6XcarUJdQa50fTlvgkbrXG9oQYIolVbFFFn4M3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=iQ8lhOxe;
	arc=none smtp.remote-ip=212.77.101.10
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34170606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34170606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=iQ8lhOxe
Received: (wp-smtpd smtp.wp.pl 5045 invoked from network); 7 Dec 2026 20:45:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796672717; bh=ZqViTPsiTU4L8b54KYdz1v5S8BldeFAnA0/tJ65Ld+o=;
          h=From:To:Cc:Subject;
          b=iQ8lhOxe8nYr4VPl+HaSeJqTrLruP/w1awI2ckOGLBhTesbOomQ1r6hBcQzlJNxAQ
           0orxvNLNZmCCK96tcSOEOAs5oAa6syFuH6GDIQ5i2VElDnsu55L5TvmJ0DLDKu8ywB
           W88Ji19eWHtIAaSnmgNEOH+U/MAEXMKaJvfiAeGoKI//KCCZ1e9aWYOeWwpJv6Y0XE
           19HPGZQhRtXl58fOV7Uhq/eBLgMFQJBeXXXUw6cj8n2SerRdGMVBxRzzG+34lR+M1g
           1YPiizJtkKEWqH7l4hJknDhQpP/j0AlPshB5LXi9jpKs+NGX7gPu2jBu9652FzOCMd
           EcTdyHMR7zAaQ==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <rostedt@goodmis.org>; 7 Dec 2026 20:45:17 +0100
Date: Mon, 7 Dec 2026 20:45:16 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: David Laight <david.laight.linux@gmail.com>, deduce@gmail.com,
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
Message-ID: <axcMzCDtSkvU_6Oo@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
 <axbZLf14HnDcko0K@wp.pl>
 <20261207181941.3384cac2@pumpkin>
 <20261207133246.566a3ae9@gandalf.local.home>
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
In-Reply-To: <20261207133246.566a3ae9@gandalf.local.home>
X-WP-MailID: 3923df2bb97661067d2ae300a5d56c80
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [weMU]                               

On Mon, Dec 07, 2026 at 01:32:46PM -0500, Steven Rostedt wrote:
> On Mon, 7 Dec 2026 18:19:41 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > > The one reason I can see is that those function will be traceable if not
> > > overridden by strong symbol. But is is this really worth the additional 
> > > complexity and module load overhead just for 18 kvm symbols and maybe 10 
> > > more from other modules ?  
> > 
> > With so few weak symbols to worry about, why worry about the optimisation
> > at all?
> 
> I believe the issue is that to find these few weak functions it must
> analyze all functions within a module. For modules with 100,000 functions
> or more, it takes a noticeable time (seconds even). So it's not an
> optimization on the weak functions themselves, it's an optimization on the
> process.
> 
> > IIUC all the ftrace requests are first looked up in the symbol table,
> > that lookup won't return a weak symbol so the corresponding ftrace
> > entry is never referenced - or have I missed something 'blindingly obvious'?
> > 
> > I've also been thinking about the table for the kernel itself.
> > 
> > AFAICT scripts/recordmcount.pl locates all the relocations to [_]mcount,
> 
> Note, most archs use recordmcount.c directly now which does all the updates
> to the .o file in place. I'm not even sure what still uses the perl script.
> Probably some of the more archaic ones.
> 
> > build a list of the addresses, and adds it back into the .o file.
> > The kernel link merges all those sections together.
> > For arm/arm64/riscv/s390/x86 the table is sorted at build time (by sorttable)
> > otherwise it is sorted during kernel startup.
> > Kernel startup also patches out all of the 'call mcount' calls.
> 
> The sorttable also looks for weak functions that were overwritten and zeros
> them out in the table at build time. These are skipped over linearly at
> start up.
> 
> > At run time any ftrace request first looks the symbol up in 'kallsyms' and
> > then does a second lookup in the 'mcount' table to see if it is possible
> > to insert the trace hook (loosely re-instating the 'call mcount').
> > 
> > Why not add a bit to the kallsyms table to indicate that the function has
> > a patchable 'call mcount' and remove the _mcount_loc[] array from the loaded
> > kernel image.
> 
> Note, gcc and clang can build the _mcount_loc[] array and recordmcount.c is
> not even used for x86 and arm (and possibly other architectures).
> 
> > It ought to be possible to do this in scripts/kallsyms.c.
> > Still run recordmount.pl, but make the output section not have 'ALLOC' set
> > so that it isn't loaded (is that possible??)
> > I suspect it also ought to be possible to make the table have relative
> > addresses (like the ones kallsyms generates) that ought to make it easier
> > to parse at build time, especially for relocatable kernels.
> > 
> > You do need more than one bit, on x86 there might be an ENDBRA and I think
> > ppc might have 4 or 8 bytes between the label an the location to be patched.
> > (I'm not sure what arm64 looks like, it has an offset of -8 for something.)
> > But that is a few bits that could be added to the symbol name entry
> > (I'd probably put them and the symbol type (currently compressed with the
> > name) into a separate byte - cost maybe 4 bits per symbol.)
> > On my x86 kernel mcount_loc[] (8 bytes per mcount call) is pretty nearly
> > exactly 3 bytes for each symbol on kallsyms.
> > 
> > Does ftrace allocate another larger structure for every traceable symbol?
> > Or just the ones that have been actively traced?
> 
> The _mcount_loc[] is converted into a descriptor table that holds the state
> of each function (what's traced, how many tracers are attached, etc). You
> see this output on each boot:
> 
> [    0.095195] ftrace: allocating 46388 entries in 184 pages
> [    0.095198] ftrace: allocated 184 pages with 4 groups
> 
> Each group is sorted by address for quick look ups.
> 
> Now, I forgot what's the issues to doing sorttable and removing weak
> functions to module code at build time. That would remove the need for this
> patch set.

One possible reason is the build-time overhead. It has to be done for
any build module (or some program has to be run to filter modules
without weak symbols).

What I'm proposing is essentially like:

#define __weak		__attribute__((__weak__)) notrace

[But have to deal with possibility that __weak can be used on data,
so introduce __weak_func define and use it for module weaks functions]

This should eliminate the need for handling of weak functions in 
modules, both at build time and at module load time.

Regards
Stanislaw
