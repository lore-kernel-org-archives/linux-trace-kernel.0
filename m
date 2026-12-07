Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686285;
	b=Vn+DOU5ME2E2Q1x6kI7nvZ2DvNhHPmmUtrNN2mopq/2+1v/6PPTmS67Lvp0AAULgLUQZ
	 sUXjqyde8V2rwBVrM7f2iUOl/hrY9ddlTc8ZCFITLJdV94YDxT7Z+OKdNmMGs3SxwYEg3
	 +qHgcUqLy2RT8+IPwMOkQgzuY4Gd2wGKNxXoblnxC2FBaDU09Z2erw31BiKCFjut4hb1k
	 pqc3w5SOxuuV8w6IM6yyW02u03yl06JcW1MNboasHCykPDzeIBcYhTZK8LFXKjLJuaov8
	 09AHUItmYzR3+TeDSy3lweihkBuyWfhD55I2MaxrKA2UFRJ9A/xHo065OC/S29Ys+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ka4tmBW/aUYp21PUklnu8z81xJqUCQlmtfEqR9pJzv0=;
	b=LKepp1FayBEjUKX78Xa5ApzazYZNNoR92E9pmMhpvEJ+FdoRM134hb8j9WdSXhmVtOIg
	 avoKTcoMtmAYDoK4Y8N2KixUdslLaAg2zeQ2r6PQl3UZ1FnzDmgcxuJya5lNdFm7Xbsgc
	 Ll5zD7eE59A4m6EoUksttTP3vtaiMlDcF3TOTTJbB5N5oiVoN/kw1QI+ZIUi5dxavh0pL
	 vXOEmo28H+y/HXyBODjSsp1yNZJ/FbK2j46PHvxRn0T5gXNKnmYM96w34MJh44SN22E1/
	 cD5t4Tt2axFdjI4T+d0P9h8I0CAIjBkHj+zAWk/jR1JHpbtZs5hNjDxYTVabyJoQOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERpHG1y8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE11C606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE11C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERpHG1y8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso22468045e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796686283; x=1797291083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka4tmBW/aUYp21PUklnu8z81xJqUCQlmtfEqR9pJzv0=;
        b=ERpHG1y8NzCpkT8WcWAJ4KDrfOUArLLpJXFZgYBeLAGd7sz3PLWV1rsF4rzOShlM8U
         f8proLHOc87qxwm5/vqbfM4Cn9QB58iZLvD0WZ+6BhmSEs4wr0wRteshlNh4aMxx139W
         flJOOE8poqGBInQnKv6hLwmxbYBiA+iB1QrpPbT20P+0KUpJewooWoac/RYRtjW5rm1k
         yzOb10GZLnHffTdYmB+zQqJfksBSZDAc4IIQMNC57CAU2wVoOBkNmBUAYZ/2LMLmvjYo
         J8TVSITcfndt/TC2sQ1zvldPF2MqVaKlV9Nn0aWaotoibE+ny/bQQuKMXqk4rfDyWzuq
         m3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796686283; x=1797291083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka4tmBW/aUYp21PUklnu8z81xJqUCQlmtfEqR9pJzv0=;
        b=DfoSr8i1hhqh0zfE/ZJRtYFti05viCrHBLb3mAhhmCWWmnQvTHKkRhkTeBPjTFN5Bq
         d7tydsLRMJIXequ8hv3dswrorLRS7Krvr6QO5zcHQKfX1/JkQ5oEGIYyZUrpwCyLlMxZ
         BaDtDYqgGsrQeGsk6nREzgjv5dij+faSetBpCI+WP+mL0Lx3hDJtuX/osaGSD365TyxM
         AoAoMtIS/dB7gD64/seAvniLuCJ66McYi953rpWibgeUrQVAITY5Lw4pfz3BnfjWpqc9
         FyHZQk0pfVvbu+97X7Itxd03hKvLm+Gs1GvHqVxPk9dAR69M4J6b+yjRgsNzpfYo+gpg
         I62g==
X-Forwarded-Encrypted: i=1; AL+hErHG9VwjnMOHUQaBTD3OBLaU8IxMPZUsn651YJClr5Sbo27/raAYD9vIL2eAS0gsRxw0vlQmLOWvs08l3pYHEZ9dEgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z80lWGS+HZCwDsHtUDWP7N1ojztJ7NDQ+IVHdRy51AHWaXDfb1Q
	jF+xYxcC/UGJfKclsmz3mBqkdlWRcRd+pP7IWmgIrOpUiGAp4095asMq
X-Gm-Gg: AZFdTZfu+1dlgJnaduiejY+XVcC0TdR+1yQi8+8HAUXLjqJiIXhQSsdqppApGR0iWDR
	F3JDJNi+O4tU7WXaPSqAzXBYdSEiUTrFhixJj4A6coqs9Maihg9LM+CiNGMUufAhr1B7Hlrk7NZ
	gPpJPU5avBvtV8m9mZBPPUf22gfEuSlQd6qImaRLHjtuTRe1i8MSdFUY/DQAyesWNawVWBSX5cO
	PvyAFr5MW72c8f5RzhqsvHgtQGLZvu2mmZqhAqik5lrwyClLyZIV/pd2m6S1PzLD92HPKj5uxN3
	1rEm/Jm4gl8ndsWXSa6BzVW2U9TCNoMpjy+5DZf/igpAiqQmO8dEJijmoVHCk160LaCkrogxjTz
	oYqO3BZ8Iy/GU05kXEwxdjnOYth3mFhf/PsVnBtzJI6KYtYW/awzgCt0TKvajYNRlmOlGDtsIPc
	k+lvipEXLExlLu/t4fqsFqKbsyaMnJUrOKZ+4T/pBG8ec7ZW7fg9T7YGsJ7vAtZQ4RqTgTdBK5i
	EMlM21hzzhXzirJ2UgP9XR2Wyivx/eH//LU5lj5Wu3lr+Hrpqu6wWNnBYJ61qUd5p2ouygZZsJn
	3fYH3qFfa7eZ5BfZ1P+qQRHepwkn2c9erYHgIb1RooPWt7qG1Akk0YX2VmKU/HEf
X-Received: by 2002:a05:600c:474e:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bbeb8bef0bmr244579905e9.25.1796686282808;
        Mon, 07 Dec 2026 15:31:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm25805548f8f.48.2026.12.07.15.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:31:22 -0800 (PST)
Date: Mon, 7 Dec 2026 23:31:21 +0000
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
Message-ID: <20261207233121.3be2a7f0@pumpkin>
In-Reply-To: <axcevklltJ7smt4e@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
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

On Mon, 7 Dec 2026 22:01:50 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:
> > On Mon, 7 Dec 2026 20:45:16 +0100
> > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> >   
> > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > functions to module code at build time. That would remove the need for this
> > > > patch set.    
> > > 
> > > One possible reason is the build-time overhead. It has to be done for
> > > any build module (or some program has to be run to filter modules
> > > without weak symbols).  
> > 
> > That wasn't the reason I had. It needs to do the work at runtime too
> > (sorting the tables). The overhead of this is really small for build time.
> >   
> > > 
> > > What I'm proposing is essentially like:
> > > 
> > > #define __weak		__attribute__((__weak__)) notrace  
> > 
> > Yeah, but this then does make it impossible to not trace weak functions
> > that are not overridden. It may not be a big deal for you, but it removes
> > the tracing scope.  
> 
> Yes, that would make them impossible to trace. But we are talking about
> only ~30 functions. All but four of them either return a default value
> or have an empty body. It might also be possible to make those four
> functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> that.

Aren't those the functions that are overridden my a real function (with the
same name).
The ones that aren't overridden still get called and you might want to
trace them..

I'm not sure whether you can use a weak symbol inside a loadable module
as a stub for one that may be in the kernel.
I'm pretty sure that works for userspace shared libraries.

David 


> 
> > There's already work to remove notrace from inline, we  
> 
> FWICT there are tens of thousands of inline functions, so that is
> indeed a big deal. But weak functions in modules, IMHO, are not.
> 
> > don't need to add it to something else if there's a better method.  
> 
> I hope that method will be simple and fast (no code is the simplest
> and fastest code ;-)
> 
> Regards
> Stanislaw
> 
> > > [But have to deal with possibility that __weak can be used on data,
> > > so introduce __weak_func define and use it for module weaks functions]
> > > 
> > > This should eliminate the need for handling of weak functions in 
> > > modules, both at build time and at module load time.  
> > 
> > -- Steve  

