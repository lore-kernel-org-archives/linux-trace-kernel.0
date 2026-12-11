Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026609;
	b=IhBHsltaDToT9ho5gvRHkj/qMFASKnHdQ99y9akIE2b8zZuNMwqDytoTRAkFrPkrCtGf
	 6UZSxjTfpuV9UjFlE/QMHmLwAIBGv5GdD/ihoxjfDf4W90rDWySZ8Nm9D5YvhY7TOlGzV
	 /93VUgI/qIMrcFh5fxtQI4KBvvi+bztHttbfoFaJ9mEqFjxeL+IWYCmmcrGHtduFxJFLx
	 OGsITdzB3ybCwPEzyK1TanSJyWoh5uobXoeHnGe2lvmI16ZDWNAoLSdllocbB7zswar+/
	 TMeOyqMNI7kEmTSyRyhUnW5ynTD/FzaBrRy23oUjSFjxKfEiV3Rqu3zWNVLG/FdK7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026609;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=nhMG3Zq7b+mBsPCjWUMzvEMvorolrapOYIg75yM0KqQ=;
	b=gVvCGx0VRNtRwfIbKo20WRs8NWW9rtzfaiyGJpBjHmWgkzmjqHyZK12qaIc4JT0ZAjRN
	 SJ+0vqNE7Ey8wjqXCgGDg0xXnw/CvW1OZDldeSbEJ7oLOhxqeqc0jBRQJQGSGoRGXbIyv
	 zj/xRW4th16Je/M7yBLIO1Cb/h0Xz0aghC9Y+syw3fBJbkgvBJczjxW5pcQBBO0C1Tz4X
	 XPeO2+lbukcPt3WDm0BiY8edIZFMH8qDKdd8rcv4nialrMvk2cRPBnJJiZm+zASMrSjEy
	 ILRRB3zCUCVIKugQi2CPTxU8k6yZQX9IRLr85vqy1CaXXbU7tDHxlwJ5Qur9Od8lsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=FXFxltE5;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F079D606A329;
	Fri, 11 Dec 2026 22:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F079D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=FXFxltE5
Received: from omf08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F1ABCA0C01;
	Fri, 11 Dec 2026 22:03:19 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf08.hostedemail.com (Postfix) with ESMTPA id 4F97920025;
	Fri, 11 Dec 2026 22:03:16 +0000 (UTC)
Date: Fri, 11 Dec 2026 17:03:15 -0500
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
Message-ID: <20261211170315.3a0fc351@gandalf.local.home>
In-Reply-To: <20261211093604.7a207671@pumpkin>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
	<20261211093604.7a207671@pumpkin>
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
X-Rspamd-Queue-Id: 4F97920025
X-Stat-Signature: 15wg3fbd6swxc1cgymkfkexhkkmqbtjd
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX184tbUFJ+U33JDUNzF4MGOR4qQ9L4kRn38=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nhMG3Zq7b+mBsPCjWUMzvEMvorolrapOYIg75yM0KqQ=; b=FXFxltE534cJQ7bgcejW9MuV7w5xAUfC8YXBOhFWAD5hY3hwpHpj7JWvWBT1MGnt5obOyZrPdaW3Apfb/xr3gtQ0KdsnjSSJephC5wiTM1YGpELhY3H6VQZ2E419O5lFKADr2KVFdiPAk+mZzWIFM8Lc62gsSzBufRwWl6/j3lM=
X-HE-Tag: 1797026596-606150
X-HE-Meta: U2FsdGVkX19lZTHSssuAL4+4XDDUC6+j8c/TAJazVsO094eRPzWCQwVnKHRxatUaFGgPa+5mdQwCq3rfic1h3Z9vMXr7S1XGsz04C4BlVpAlO7i9C6Ndtkr1i7V+cTFKrqVwP4eFcdzCcrnLOvfa6uJh5ChqCyS5zZNmNwxCdR19OIWL5cZrRzgsi97aug0DGPJFnjkcWL7sAKqJK7UWMMzCzjYXYqs+Q/hWAr4PMAX6jMk7GteiqstNKj3jC78MKV/r6tAAp4JtboOb2GeiU/RjDBvyH8pjWdss926gHYc7aeVynoS9PPFBfU32Ct1LCr9twbi26ljYMl4c/9BwVCT05gFebQS/

On Fri, 11 Dec 2026 09:36:04 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Thu, 10 Dec 2026 11:08:45 -0600
> Lawrence Lin <deduce@gmail.com> wrote:
> 
> > They differ on a module whose local symbols were stripped. After
> > "strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
> > ftrace locations:
> > 
> > - for-next disables those 8234 records and lists them as
> >   __ftrace_invalid_address___.
> > - v3 zeroes them along with the weak ones, leaving 7723 records. This
> >   is what the sashiko review of v3 pointed out.
> > - The build-time kernel keeps all 15957 records, as the weak ones were
> >   decided before the strip (kvm.ko still loses exactly its 18). But
> >   with the check gone the 8234 are no longer disabled, and reading
> >   available_filter_functions hits the WARN_ON_ONCE() in t_show().
> > 
> > So deciding at build time is the only one of the three that tells a
> > weak function from a stripped static one, but ftrace_module_enable()
> > then still needs some answer for records without a symbol. If it keeps
> > the check for them, it is back to what for-next costs at enable time,
> > and the build step only removes the placeholders.  
> 
> Just zapping the reloc type a build time doesn't work.

Why? If they are unused weak functions that code will never be executed.
Why do we care if it's updated or not? We just don't want them in the
ftrace tables.

Or am I misunderstanding something here?

-- Steve


> The full list of relocated mcount_loc addresses is needed to patch out
> the calls to mcount.
> For x86 the 'call mcount' could be converted to 'cmp $mcount,%eax'
> (both are 5 bytes) in the .ko file at build time.
> But that won't work for calls that aren't in .text or for architectures
> that have absolute addresses in call instructions (nios2 at least).
> 
> I wonder if some of the work could be done by the module loader?
> It has access to the entire .ko file.
> (I've not looked at the module loader code.)
> 
> David

