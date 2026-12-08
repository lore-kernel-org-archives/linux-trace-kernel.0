Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725692;
	b=P6W3TU7t7fuOZSdPLrIC+7kn7ZCvrIa7hK85tdAZMLQWAEmuaM6Qf5RHw3RA2Y/QsG27
	 EaHdDYsRckKCWfG+ee5zRBvzkPkzpijZ3tsKm4rK4gNrkRG9E5u66TF6RhlpaevtTHg1q
	 k42e+oQFcGnAUpv0YEkiQQXCIzoqcA1Nm5CpK2ep5ZBxT5YEe3bxOxDOwBRJu55txTB5G
	 wAT4mraVQIF9XouEhp7DU/vApqldxnxzpbbWWQINixLkT2Lj8/Gu3GP7VPUTSYYNBDdEp
	 NsDES+tJCTFsWwtUeeAaRNQEAcBvA9mgVbD2bIMIdO11UDXmkJPSsC6pzIg24KmvEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=RLUl0fB46JNQR7XnHt3UM0ObyT8xeEX17UabzzwbAJs=;
	b=bDQjXgZ1cSXN5pZh6gQQZgIDI3DydtQjsNrTKbIGK+h4HaQ/7K13jW2Zg9kVtdy7r7jE
	 jJUASkDKg1mcQ8MOWXV0wNEDFulfkXmu/RnSzPzQCr79tNKr5oQm48cMxKXcv7U5vOSAm
	 NTOoB+ORXPE8DR3jkI1MocBYim4LuGvITVUS9USTXe+Ucp6bSbo7Li5TaLNTtZAMR3Tdt
	 MaubiLSL09Bb9frRgow/heN8/lKOzEO/6McxNYgA5YYcg1eB4EFLBSRM93YXTIt6N+vYF
	 BsKcVXFLwf6AEgEv64vS2l3Ef10DifujvNL8CHG1sUpJ9S52aPsEhaFOuIxXOakhdLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=cDWWz8xA;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD1C606A32D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=cDWWz8xA
Received: (wp-smtpd smtp.wp.pl 46562 invoked from network); 8 Dec 2026 11:27:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796725672; bh=RLUl0fB46JNQR7XnHt3UM0ObyT8xeEX17UabzzwbAJs=;
          h=From:To:Cc:Subject;
          b=cDWWz8xAHTDiJk+Rtko7o+3UI+cISk9T69PBjGbC7be13iTaGrV4W56oHxL3tGRPu
           tj427MAVBLh+NmIez9Xv3XAGSshWDKJe5EkeCbxPt8qYHg2dcnZO6HjPxhg6iEnXbE
           PzAatc56IWlDXN103jQkLxVlu+7qHvrercmOXMesCORn+H2jzNBPQEz2z8+73gjNrb
           f3w11LgcsTMznG6/6Ynry6X1TUsUH6wQUGC1dUQQlF63RENXx/WYBFmzpBhESN4COX
           BU3+1sCKJQh7CRTxXJ46CdScfqxv9tFXH0AE8zpuKhfCkOm9kusILocYSGKqi4Ems4
           9uEn5oCb3XfUQ==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <david.laight.linux@gmail.com>; 8 Dec 2026 11:27:52 +0100
Date: Tue, 8 Dec 2026 11:27:52 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, deduce@gmail.com,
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
Message-ID: <axfbqM9a1IV-qRjg@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
 <axbZLf14HnDcko0K@wp.pl>
 <20261207181941.3384cac2@pumpkin>
 <20261207133246.566a3ae9@gandalf.local.home>
 <axcMzCDtSkvU_6Oo@wp.pl>
 <20261207151259.6856a23e@gandalf.local.home>
 <axcevklltJ7smt4e@wp.pl>
 <20261207233121.3be2a7f0@pumpkin>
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
In-Reply-To: <20261207233121.3be2a7f0@pumpkin>
X-WP-MailID: 31fa0ee5a2eb124ea1c7a3d6100abef2
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [kdNE]                               

On Mon, Dec 07, 2026 at 11:31:21PM +0000, David Laight wrote:
> On Mon, 7 Dec 2026 22:01:50 +0100
> Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> 
> > On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:
> > > On Mon, 7 Dec 2026 20:45:16 +0100
> > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > >   
> > > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > > functions to module code at build time. That would remove the need for this
> > > > > patch set.    
> > > > 
> > > > One possible reason is the build-time overhead. It has to be done for
> > > > any build module (or some program has to be run to filter modules
> > > > without weak symbols).  
> > > 
> > > That wasn't the reason I had. It needs to do the work at runtime too
> > > (sorting the tables). The overhead of this is really small for build time.
> > >   
> > > > 
> > > > What I'm proposing is essentially like:
> > > > 
> > > > #define __weak		__attribute__((__weak__)) notrace  
> > > 
> > > Yeah, but this then does make it impossible to not trace weak functions
> > > that are not overridden. It may not be a big deal for you, but it removes
> > > the tracing scope.  
> > 
> > Yes, that would make them impossible to trace. But we are talking about
> > only ~30 functions. All but four of them either return a default value
> > or have an empty body. It might also be possible to make those four
> > functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> > that.
> 
> Aren't those the functions that are overridden my a real function (with the
> same name).
> The ones that aren't overridden still get called and you might want to
> trace them..

Well, yes, my concern is the cost of keeping those few functions
traceable.

> I'm not sure whether you can use a weak symbol inside a loadable module
> as a stub for one that may be in the kernel.
> I'm pretty sure that works for userspace shared libraries.

FWICT a weak function defined in a module can only be overridden
by a strong definition at module build time. So from the .ko file
we already know whether the weak or strong definition is used.

What is causing the problem, and being root issue here, is that
the linker leaves the weak function's code and its corresponding
entry in symtab.

Regards
Stanislaw

> David 
> 
> 
> > 
> > > There's already work to remove notrace from inline, we  
> > 
> > FWICT there are tens of thousands of inline functions, so that is
> > indeed a big deal. But weak functions in modules, IMHO, are not.
> > 
> > > don't need to add it to something else if there's a better method.  
> > 
> > I hope that method will be simple and fast (no code is the simplest
> > and fastest code ;-)
> > 
> > Regards
> > Stanislaw
> > 
> > > > [But have to deal with possibility that __weak can be used on data,
> > > > so introduce __weak_func define and use it for module weaks functions]
> > > > 
> > > > This should eliminate the need for handling of weak functions in 
> > > > modules, both at build time and at module load time.  
> > > 
> > > -- Steve  
> 
