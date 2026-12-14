Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280647;
	b=X1tGX2hXBQEL3rM5YJwXOF3Oe8FB+vQp/jlIssLhw29UMkuN4xSdbsyhsgaJPznJOyQ9
	 ych35Rf6qQZQiR1MwmeXZzdnW1s/5Z3vPjv6o2G/2Le8wGUmVXDbG5d4ftejz4T4JfpUn
	 XJcZst92JnM+tekVVt9WNnnPQaWm013tAqds1k0wZtuCetKt3mgIkz8QCZ7cIny48p/hC
	 h9q1E8crtkNG17WLAZvFLM9sCmgHNL4/0a0BlHCffHxifZivJs52CdEp2SfcqFdXtezZJ
	 PUdkCfDjHoq0TDcX6WGm04vc6HVks5/7TaNKykR4kbje5CcVz+f/q2yN/qegeVaf3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280647;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=j2KwDDr6hzz5DrK3M6SSh9Tdo2Jqh76D5SASj3O9W8U=;
	b=p++JIkT8vuoz0n1olBVmrBWt+on9YoASvwtZyDkXounFDhQpgD1/ElrpzBWkdvK8uRym
	 BVeih45lsDS7DcfvZK2W7Z05uNnUMEGehJ5XPQTCHzJnpshkCmmGy5VZMuBePoQhcuXPw
	 LKa0BDwKajJu2GKzWxuYY7pdHdRq63CCxYEVzwFZqjMvbIPls1M8E58YYISsHcgWdzrE8
	 ZAiLmu3h+wEoxUTuT1hpq/eWA8c0QU+BQ4tXBDLTe7ArpRNzou58vcnntBFMEW4qkM0uT
	 i8j/r27l8nWMzBa6KrtXyefHnu65EFQQnauabiVRX7sMz28UGAH1bDoC0jRQzweqReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=mex5mi75;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11617606A31D;
	Mon, 14 Dec 2026 20:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11617606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=mex5mi75
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9B51E140E5F;
	Mon, 14 Dec 2026 20:37:18 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 9756E17;
	Mon, 14 Dec 2026 20:37:15 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:37:14 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort
 <vdonnefort@google.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David
 Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on
 panic
Message-ID: <20261214153714.58c896d8@gandalf.local.home>
In-Reply-To: <c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
References: <20261211085052.19721-1-mhiramat@kernel.org>
	<c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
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
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 9756E17
X-Stat-Signature: iwdd58sd8ykbf63j6m91tp8r7rorg5u6
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19UgJsFZUvW5UrOeWv9chfA64l2TwKOwUE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=j2KwDDr6hzz5DrK3M6SSh9Tdo2Jqh76D5SASj3O9W8U=; b=mex5mi7580UqP4Fm/omkG0FMtUllpvNyXQQxsDQpXv1yYvLi4TAkVaSwCBqE0dEg0E2U4q9MqZ84G7r1FX0Pam7fcY9sbTGWPswQZhSU1qadyC1JjHTkKJuB2rDdha5V5TgpFiwCyiYrUvOCYxDGbKotTCmgp+gwiAdUHnXJNEE=
X-HE-Tag: 1797280635-362195
X-HE-Meta: U2FsdGVkX19IgbQu/pyGmaB7dmag6cpdm1MHu2sVKyZLAg/Rd9A6IMQrFIagVt7PpqnEpPzEzDHFZLixH2640iMby8i+rq0XbfCWzxxuP6z/JnPm21+RhCvVzgRWcvD8Qu2mLiAS01Y1LLWo/IqisqyJv4DQy0GO8OKPr45jSzomiEvYy8aTK9ctb2DmgsHo4wNMvQik4/JZVpj2U15dYiCuTGSSC1FOaHOX7whQIGoZ9K0lcuNxFgSOY64nHuTJUuZDast6+fk0vzWQzqRqf8UrzfhQwalL0vB7A3CE2bAqYBPolq3d5dlTVlm6SdiDrt5LxSV33fKig7A0XYYOqIU2LsyV4CgS

On Mon, 14 Dec 2026 11:27:34 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/11/26 00:53, Masami Hiramatsu (Google) wrote:
> > Implement arch_ring_buffer_flush_range() for x86 using
> > clflush_cache_range() (chunked by SZ_2G to accommodate unsigned long
> > ranges against clflush_cache_range()'s unsigned int size parameter),
> > falling back to wbinvd() if X86_FEATURE_CLFLUSH is not available.
> > Because CLFLUSH/CLFLUSHOPT broadcast across the cache coherence domain
> > and require no IPIs, locks, or sleeping, the panicking CPU can safely
> > write back dirty lines from all halted CPUs in panic/NMI context. =20
>=20
> First, please work on that changelog. Your LLM was too verbose.

I won't comment on the change log ;-)

>=20
> This is missing something. Do you _need_ to flush all the CPUs caches,
> or just the one this handler runs on? Your LLM waxes on about how
> CLFLUSH broadcasts, but then you also do WBINVD which does not broadcast.
>=20
> Also, if you *really* end up needing a >2GB clflush, fix the helper.
> Don't hack around its type.
>=20
> Convince me that a >2GB flush is sane and we'll consider change the helpe=
r.

I guess the main issue is that there could be issues with data written into
the persistent tracing buffer that hasn't been flushed to memory yet when
the crash happens. The ring buffer can be gigabytes in size and written to
very fast (function tracing). The persistent ring buffer is spit per CPU
where each CPU gets to write into its own section.

When one CPU decides to panic the kernel, we need to make sure all the ring
buffer data up to that point makes it into memory, so that the reboot can
read it. Think of when you are looking for race conditions and the system
crashes, you want the events for all the CPUs to be persistent when reading
it on the next boot.

=46rom the above description, do we need to make sure all CPUs flush the
large amount of cache to make sure all of the ring buffer is written into
memory before the system reboots?

-- Steve
