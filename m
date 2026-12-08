Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742550;
	b=Vw6gMiokzSbV/X/8/PVRhKE2f171XqopMYj/JNlLkLwbcX9i+PxOSV/Qgjy2QvnKoxYa
	 kv98CgbPRvau3eBwkzNjnNfuJ8eIbJZTJdbwL7PveYLz62KjlHpjFKY1brQ336+rGfz+V
	 GrGvW8Xul0aDvdi61m8jWm7G4zYBuRdojVcXo/0AWF00lpFT0qN9ULCJKb7X4QxHJ7zLO
	 gSc/tTokyHBSkkW22nDrIJzV3zRnbwGZJJ8rIawe/Jdg+rakPYW7ES1tiPdmTYnooI2h8
	 xco50IUEniDCYo5vdiKKJMKh2/mDCknvgarQPMbAYGmxUzqwMOST2fcrWTXFLJkV+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tmOsuG/g6f9m61j1WKsVx/v2iHcm90wv6lebOP2WR7w=;
	b=P/A35dxEqFNqnFjsRMjj/3cm6pMCfNe1cyY1fINacwWfNc6Cvt7sC2iMAH+IjlsFCoZL
	 ptl1qK37vMbkQnLo4Ga+NELUJLv2qy+yNeXeGNbci4kyNLypWJ/Ws9Ilnmkq3uV/VOlNS
	 ttnNHtXN3wa/Nc/BuZdehDsKqPqFTg83/vx/VWeGgXHgKpu56zKPBPrzqU40Wj2HkrjrQ
	 lZyUC6LgbXG4Vk40mQdmgmjisyFBn8lnycFNvLYQl32A35TQT+itcPSLd2MLla+vcSaaS
	 95vhNT905ca6OENqDKTNU6WcmVUR0bA8jAS6VsXv20hE6i40UNDJE2dFRp6+De/ZKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtRsuhss;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B885606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B885606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XtRsuhss
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so3103180f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742549; x=1797347349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmOsuG/g6f9m61j1WKsVx/v2iHcm90wv6lebOP2WR7w=;
        b=XtRsuhssH7fwYaJPOywgxrAOUDTCoWRQpS5QwW8a1FZZsqY1hmQNZczhvlBrDelbCD
         lT22tWS5rmCMzA/kC2C5MCirPAkpkJivVbapRBno0vlDjB1SFYKxI8y5YOfBDTeMvmpq
         /VdMh7tmRIvDbVOW3IqRAcXnxGJ3vXQLmSL/CDjV5QvboWtcnMkyr4q75psk2FX6KA/z
         HtqAlDiOHts6HiSj67s5AV9yv8pt8MSQM18BdUqJiKjpoLrGYwXcE2UaGp1vBaRNB/v1
         noZrPp1rPsJLMd7ROcOzFyZ9WCloZV9Vmgd5V7mTOroToD7JkZy8DCv+O2mdxuKUrD2o
         uF6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742549; x=1797347349;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmOsuG/g6f9m61j1WKsVx/v2iHcm90wv6lebOP2WR7w=;
        b=ICOI0NCJJ+HmJDO3E5clzN7Rr6zBpXvk3DsgXAV65OcRmzBjIFc81YFQp9LEkUDjF8
         52dYOknTqZTsYZhVcaaHa4PewPSA0gqRy2XVh6CcfZrxd4xYN1fI8s5jsmuxENWNmZDr
         m4IMbx53gcJHAmOnEjlWbS5xY5LMXeVYTTCFNo7LVxpZ/OaESUb61dZ5sXZpMpx24QDo
         MA7OvZiv2Cvn8cFp8Fk9eBQokjDeupsHxphYAC4JSzaufNJ3xInAzjYJVwdoFdXykkuB
         IZXlYGfhKEe6U2HVvFVRxQDSA80LdH8KmPiRs22XPWzKPPfjVQIt04IOAHSfIjR4tDkr
         tS1g==
X-Forwarded-Encrypted: i=1; AL+hErExE9BMeKDf+Ry3/R3xmllyh3uMIMwp5tlChXXVwx7cnQIJ2ZbJcZCId9FBODX/V9eDK1PwCKcrXLqfrKGMfTJWQiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgQUx6dpCMqGMM0MRvTQ35lPMc48Ep+WZ2kTq/GQXnsb5KCcMO
	3NUfTZOMeetAZmRlI9Sh0tsXf+yl7DeG+fmGmeQ5Tk4ddXFZn/TMKEcU
X-Gm-Gg: AZFdTZefpCsoQMOF76NX1gtZ3no00qtrRw4G+Idu4vZsausL+nu8HXOK/2qeCEAYGUb
	x/Vdic4xNsB673nRoCrAci7i5a6D9aRCK4lsP4EbKDU5r0bmhoYdRrRrSIVoQNvghykIQEDwlm6
	+lCw2MLIrcylRDendNhRXhE7bLRJ/Iwun93l/19aosQCMbTfY3637ni3ziLVB1GA6g1mT61H+CT
	p2JRy4vnqAhR2zi9Ppn2qgqVWlj01zKUblVqpuoUYGYpZcAf/rJxJv/qqJ9mAiJmplPAuBLGiOY
	FsqOji011x/WSsYZnV56zQHe4ec8NBMjA2XM3SUIjLCJfeaL+am4hTE+ZKCTNwoEMb+CWsLvxjy
	ro/P6H2fEIcRIbZ0EhTw6U+V/+E5lIhKGlz1pOGo1WiLzihGIveNrMXZWo/5zCuUzbrZAiCj+PU
	WQHqEkDQCpRXWX9rk2YAFKr6ZhGp9gL8wnLFt+d+LlAxM9gEgj7+6dL40xu2m0AYi8UMWOjNAxR
	PnzECOG8H2BH05eNJLnWHqLAyXaRXce110PINhlw9aTNpZMIlmkgGrtGrzyqCM8rOaXF9ldoM34
	9jQJlIua5RMcY3PPf2APyKBb4YLPR+1EsIectjZsvSFkMuycUCpDidEv938tAIlh
X-Received: by 2002:a05:6000:455c:b0:4ac:f79a:28ab with SMTP id ffacd0b85a97d-4d1e2b0791dmr21354479f8f.8.1796742548631;
        Tue, 08 Dec 2026 07:09:08 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32427998f8f.11.2026.12.08.07.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:09:08 -0800 (PST)
Date: Tue, 8 Dec 2026 15:09:05 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: Steven Rostedt <rostedt@goodmis.org>, deduce@gmail.com, Masami Hiramatsu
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
Message-ID: <20261208150905.4498ed75@pumpkin>
In-Reply-To: <axf6aCvtRMOljYGi@wp.pl>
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

On Tue, 8 Dec 2026 13:39:04 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> On Tue, Dec 08, 2026 at 11:29:14AM +0000, David Laight wrote:
> > On Tue, 8 Dec 2026 11:27:52 +0100
> > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> >   
> > > On Mon, Dec 07, 2026 at 11:31:21PM +0000, David Laight wrote:  
> > > > On Mon, 7 Dec 2026 22:01:50 +0100
> > > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > > >     
> > > > > On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:    
> > > > > > On Mon, 7 Dec 2026 20:45:16 +0100
> > > > > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > > > > >       
> > > > > > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > > > > > functions to module code at build time. That would remove the need for this
> > > > > > > > patch set.        
> > > > > > > 
> > > > > > > One possible reason is the build-time overhead. It has to be done for
> > > > > > > any build module (or some program has to be run to filter modules
> > > > > > > without weak symbols).      
> > > > > > 
> > > > > > That wasn't the reason I had. It needs to do the work at runtime too
> > > > > > (sorting the tables). The overhead of this is really small for build time.
> > > > > >       
> > > > > > > 
> > > > > > > What I'm proposing is essentially like:
> > > > > > > 
> > > > > > > #define __weak		__attribute__((__weak__)) notrace      
> > > > > > 
> > > > > > Yeah, but this then does make it impossible to not trace weak functions
> > > > > > that are not overridden. It may not be a big deal for you, but it removes
> > > > > > the tracing scope.      
> > > > > 
> > > > > Yes, that would make them impossible to trace. But we are talking about
> > > > > only ~30 functions. All but four of them either return a default value
> > > > > or have an empty body. It might also be possible to make those four
> > > > > functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> > > > > that.    
> > > > 
> > > > Aren't those the functions that are overridden my a real function (with the
> > > > same name).
> > > > The ones that aren't overridden still get called and you might want to
> > > > trace them..    
> > > 
> > > Well, yes, my concern is the cost of keeping those few functions
> > > traceable.
> > >   
> > > > I'm not sure whether you can use a weak symbol inside a loadable module
> > > > as a stub for one that may be in the kernel.
> > > > I'm pretty sure that works for userspace shared libraries.    
> > > 
> > > FWICT a weak function defined in a module can only be overridden
> > > by a strong definition at module build time. So from the .ko file
> > > we already know whether the weak or strong definition is used.
> > > 
> > > What is causing the problem, and being root issue here, is that
> > > the linker leaves the weak function's code and its corresponding
> > > entry in symtab.  
> > 
> > But doesn't the tracing code have to look up the names in the symbol
> > table in order to return the names to the user?  
> 
> Yes, and for an overridden weak function, the kallsym lookup returns
> a different symbol name. More details about the issue can be found
> in this thread:
> https://lore.kernel.org/all/20250102190105.506164167@goodmis.org/

Ok, so an application needs to be able to read the 'list of functions'
and then select the 'nth' one.
If the list is generated by a filtering scan of the kallsyms table then
you just need a lookup table to index back into the full symbol table.
Like some of the other lookups that could use a sparse (1 in 256 or 1 in 64)
table followed by a short linear scan.

Placeholders for the 'weak' symbols could even be added to the kallsyms table.
The minimal cost is 5 bytes - 4 for the address and 1 for a zero length name.

> > That is a slow(ish) path and the symbol table has the weak symbol flag.
> > What you need is a marker in the symbol table that the function is
> > traceable - then you can scan the symbol table and return the function
> > names that have the marker set.
> > 
> > It wouldn't even matter if the 'call mcount' weren't patched out of the
> > weak functions - they shouldn't be called anyway.
> > 
> > The combination of the 8 byte mcount entry plus the 16 byte per-tracepoint
> > data is about 1MB on my system.
> > Pretty much never used.
> > Yes, if I trace all kernel functions I need all the per-tracepount data.
> > But that is a very slow path and slows the kernel down significantly.
> > (I've only ever done that to find a call graph.)
> > Even if traces are added, they will usually be to a small number of
> > functions (to my mind anyway).
> > 
> > That is really true for both kernel symbols and modules.
> > 
> > Big modules probably ought to have the compression (etc) done by
> > scripts/kallsyms.c done on them.
> > Ideally at build time, but I suspect it is doable at load time.
> > The patches I posted (did you look at them?) speed up 'lookup by name'
> > by a factor of 18 for kernel symbols as well as improving the compression.  
> 
> I haven't looked at the patches yet.

The big speedup came from making the 'sorted by name' table index the
list of names (rather than being the ordinal of the symbol which requires
a linear scan to find the name from the 1/256 index table).
I also 'stole' one bit from that index table to indicate that the symbol
name is the same as the previous one.

> The idea of storing traceability
> information in kallsyms sounds reasonable to me, but it would also
> require quite amout of rework.

Driving the whole thing from kallsyms and just using the mcount_loc
relocation information to mark which symbols are traceable would seem
reasonable.
I'm probably the current expert on the kallsyms code (not the module bits).
It'll be a few months before I forget how it all works.
(Or, more to the point, obvious ways it could be make more useful/easier
to use.)

David

> I think Steven should comment on that.
> 
> Regards
> Stanislaw
> 

