Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729358;
	b=wKHhX2Uo3TYEt1KyfzASMt05JIx/Ho1zykusOPFywlZf9dVr9LouY4LNVamVkQGHuDGl
	 chiXQxIj/j9anoG1wMb6NaiAYnD6uvHS/WyTbNcP06vG1ZMuM2JCiJiRi04MYlnzH2gpW
	 KHr0SZQ5qPZjPFnHqtvziPfqUL9WlXDDwapE3Ho3lrvCKwcQdDO0QCgiV1S9oqlcqM6Pq
	 RCZU9ZSDW9/4r/Qo7LMkgrWtO13w4vMIMbSnjIpochFB6LeT62Vs+TNHoiovC/b0ZQeNa
	 3IPjmsxuuU2ENt0MYFXFWoQSg4Vo6Ywx9An+Ct355YpQSwfD7mWDDEFVMS8iWwPEqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yhJmD2xbpM388NHPDgX+gG3Mdnhg97/tUlRa55lLFL0=;
	b=4/6lj1KfKx1YnIlTKQEoiSZMDGMMrkywftWTN9iH118Uy4vkHrI8MOHzamNrNGC1kmp1
	 ZSnvlRAu45OAwDW6KTeH1YNyKHYKqJmSx5pCNL4aybZrfS3U87Z81XMGyc49pG8epBiQI
	 CKpP5kNm2YBYrMVy8PCehzsdJz011OzWv7p0UZqDj502/UwIVcfEW2uTvnfgUZ1AusZPI
	 OCF73bx+JYXHpH0Y2OvXmPKUSw7kZmCqDdsGVj+eJ7XQ1zwJQkmWqjVS1IndsfBP5I08u
	 PrWgG+QHz5j3q9N37S3OaC4hAzRj1ozK/eNyCaCjnUMcfW2rObzdPJ/PP4v7E4qv88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGbGHqWK;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97A7606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGbGHqWK
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4498980f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729356; x=1797334156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhJmD2xbpM388NHPDgX+gG3Mdnhg97/tUlRa55lLFL0=;
        b=tGbGHqWKzBl1eCT5FQwqc2tTO8ByVOns8vLIsJZgBgXCluOyoKkjZlds3RKPh8b8Uu
         jKtEALCoPjS41niq528FvB4qmaPftZK+EGvJuBWfCqURZiLVkm2iHt271SSJjjfPS4bb
         SFwQMS/xBUGmIjXIgxsiRmi1OkkHQyyxbG9YGQALnAJpURJJTBMYu6S9DcHifgKMbakd
         xXGYvqEhIXvtYv8gR7QveYzjVK1dTIPqfyvdwAk1IEy8oeEBEHGi47oJzWWZLXFXVGoA
         /mZ+GUrCk8aQluF9V+hAdPwrc0rkkO6cvWzsb8G7GKTBBGhUAgT/n/nYrL1WQPYPk9Kd
         X2zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729356; x=1797334156;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhJmD2xbpM388NHPDgX+gG3Mdnhg97/tUlRa55lLFL0=;
        b=1YGQXWCQuHtiyndTMd+hEs1K31Tih0UEEZyMEVsmqITeA+HsTx6tTdjEmKLWhKBZ6A
         P7hhmcn65tucsT1NxCbz7m+XzCHiFbZPGoIhgw4UPYt+6LdjKvjY+fydrR94pfYy+vfl
         Rj4IFtXWy+Ei/RzzUMqu0sIUsuDg/U0WK69bvaH3LzGFTdvIzchEn8WvEgvukVA+JYjY
         VhR/sWxxFzddZI+p4fD/MtZrsCn7IlGPMismQ1uK1qUI7MPWq4WfKqMaKV5KxeVTExKP
         x9sRbFPBUxDAlKRcHFNgpTd0a9HPSEQezwKuxmOVwljzNPohEt7Y8E6pEK7oMdCupyI6
         WI1Q==
X-Forwarded-Encrypted: i=1; AL+hErG0V+PDJjwaI1efNf2OJ3RqopVmSVih+7zwyUM9rOeGR/xNMQlhz55Oqd7Z/2OXKpNcWKXBcZY2/cauqTORhNzmypw=@vger.kernel.org
X-Gm-Message-State: AB4q+uENBv2G7uS1giy2qyCCPv5S1bWxvgqRoJovSJU43qdlEhinxrnX
	cIzG9F3moSLDzMV17TdNOa2kbsxVJ6PBq3Gl6jwnrOk9Hzv9Icvj3Rx7
X-Gm-Gg: AZFdTZc7zxEZhsrVGtZUDS1TDCO1nR63RAyhsEViDFYlm1RtHoZAUVCgSUeEM4eOYoP
	aYrmxBKhdP7MoAzz/BY3WoUO4XmsZ2nz6iGY7Q63PlubV3mO9+y3cRDz4ZXwJNl06Xh4kL6RNR+
	hajYbKRS90y3jpwFrchPhunFkvn6Y/+wZiCqQHcoFstg7jN/nHcbz3O60m0ntRNiSmtONVb/MVL
	COkMT2ZYDxrzZwui3nqlXfph39Qjn2oEFnxGZlXId8A/N7A7HByOX0mT3w/05BDp3pLrHFkZc+J
	oVFLmbNYngxF3wSVv2yO6sjIMMQ3SEgQA7D7PFjMf/XsLcCq2IWV28S3fs0MrXRtslUlHZRp7Pm
	4EUNPLmOCxMvqHD7v2ANIrHjcV+LJJJG1VN3TJYEFfXikHio/KGW02tAqKip1OnB42WyFtGqZH9
	Yo+pvnc03JBbJoDrH4V9UH4AaHu969FHhBBsft6o2rK/Qb9+bktvTQE1f1dVHmUMG+Js4X5e6d6
	yDiD2LUMJIlZw91BJpamjZS2jHxqRrV/06W1adrpSHTZlMAUy47mlDl7Uuc/RK3nvfIRg97+/2E
	soo/N7xh/NUxNlJERUscj02Etp3vl236PtHr5YZktl1dVXCNrmQNFyAijvXiKKbM
X-Received: by 2002:a05:6000:2283:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4d7a608390cmr17298249f8f.25.1796729356185;
        Tue, 08 Dec 2026 03:29:16 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29276779f8f.28.2026.12.08.03.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:29:15 -0800 (PST)
Date: Tue, 8 Dec 2026 11:29:14 +0000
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
Message-ID: <20261208112914.689f047c@pumpkin>
In-Reply-To: <axfbqM9a1IV-qRjg@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
	<20261207233121.3be2a7f0@pumpkin>
	<axfbqM9a1IV-qRjg@wp.pl>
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

On Tue, 8 Dec 2026 11:27:52 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> On Mon, Dec 07, 2026 at 11:31:21PM +0000, David Laight wrote:
> > On Mon, 7 Dec 2026 22:01:50 +0100
> > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> >   
> > > On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:  
> > > > On Mon, 7 Dec 2026 20:45:16 +0100
> > > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > > >     
> > > > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > > > functions to module code at build time. That would remove the need for this
> > > > > > patch set.      
> > > > > 
> > > > > One possible reason is the build-time overhead. It has to be done for
> > > > > any build module (or some program has to be run to filter modules
> > > > > without weak symbols).    
> > > > 
> > > > That wasn't the reason I had. It needs to do the work at runtime too
> > > > (sorting the tables). The overhead of this is really small for build time.
> > > >     
> > > > > 
> > > > > What I'm proposing is essentially like:
> > > > > 
> > > > > #define __weak		__attribute__((__weak__)) notrace    
> > > > 
> > > > Yeah, but this then does make it impossible to not trace weak functions
> > > > that are not overridden. It may not be a big deal for you, but it removes
> > > > the tracing scope.    
> > > 
> > > Yes, that would make them impossible to trace. But we are talking about
> > > only ~30 functions. All but four of them either return a default value
> > > or have an empty body. It might also be possible to make those four
> > > functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> > > that.  
> > 
> > Aren't those the functions that are overridden my a real function (with the
> > same name).
> > The ones that aren't overridden still get called and you might want to
> > trace them..  
> 
> Well, yes, my concern is the cost of keeping those few functions
> traceable.
> 
> > I'm not sure whether you can use a weak symbol inside a loadable module
> > as a stub for one that may be in the kernel.
> > I'm pretty sure that works for userspace shared libraries.  
> 
> FWICT a weak function defined in a module can only be overridden
> by a strong definition at module build time. So from the .ko file
> we already know whether the weak or strong definition is used.
> 
> What is causing the problem, and being root issue here, is that
> the linker leaves the weak function's code and its corresponding
> entry in symtab.

But doesn't the tracing code have to look up the names in the symbol
table in order to return the names to the user?
That is a slow(ish) path and the symbol table has the weak symbol flag.
What you need is a marker in the symbol table that the function is
traceable - then you can scan the symbol table and return the function
names that have the marker set.

It wouldn't even matter if the 'call mcount' weren't patched out of the
weak functions - they shouldn't be called anyway.

The combination of the 8 byte mcount entry plus the 16 byte per-tracepoint
data is about 1MB on my system.
Pretty much never used.
Yes, if I trace all kernel functions I need all the per-tracepount data.
But that is a very slow path and slows the kernel down significantly.
(I've only ever done that to find a call graph.)
Even if traces are added, they will usually be to a small number of
functions (to my mind anyway).

That is really true for both kernel symbols and modules.

Big modules probably ought to have the compression (etc) done by
scripts/kallsyms.c done on them.
Ideally at build time, but I suspect it is doable at load time.
The patches I posted (did you look at them?) speed up 'lookup by name'
by a factor of 18 for kernel symbols as well as improving the compression.

David

> 
> Regards
> Stanislaw
> 
> > David 
> > 
> >   
> > >   
> > > > There's already work to remove notrace from inline, we    
> > > 
> > > FWICT there are tens of thousands of inline functions, so that is
> > > indeed a big deal. But weak functions in modules, IMHO, are not.
> > >   
> > > > don't need to add it to something else if there's a better method.    
> > > 
> > > I hope that method will be simple and fast (no code is the simplest
> > > and fastest code ;-)
> > > 
> > > Regards
> > > Stanislaw
> > >   
> > > > > [But have to deal with possibility that __weak can be used on data,
> > > > > so introduce __weak_func define and use it for module weaks functions]
> > > > > 
> > > > > This should eliminate the need for handling of weak functions in 
> > > > > modules, both at build time and at module load time.    
> > > > 
> > > > -- Steve    
> >   

