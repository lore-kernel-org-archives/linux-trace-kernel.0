Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263855;
	b=elA/hxmZqhvPNoqoIpTZ8DJPj61JfKOJR6FJ6iRr02ms18tofLtGYSWCcaPTQw6y90I0
	 v5QjhDm5icjS3CpMJ1fM1dCnP4e7vMFhCGE3hbf2KZ/3YAYOxvkrXsGEP/NBwaSo4iwwr
	 AlSGL34FczzKHFEu0iBKsnWdwgOielYCKCEd6TDicYQoJ0PjWjfJYzIP+UTazsf/2/s4t
	 B6qZrANohFiNDxfZpi3d6MyJKKWze7lQTtX3t4GD+HwAYnPBBRe934Cmqt2+1V2Oa/hhb
	 BPz06HKedFIXjkVU8SZTHYDFsyniUnLHdoMPgPv/MnXflbi1nZTw4KVHFjD/WzVR4Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263855;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=fVZXSUSecDgVcKiqplRPZ3mD7niKKio+1BZ7NzZA97k=;
	b=U7UxPhW4fV5XsHPYhRYmdJ66i5w6U4W1fjLxCYSRRsWuF/obzAK/kRtgkk3uF9FP9Qrx
	 CkoN+AJuwL2ATWcD+sC1vczPPrbr244FK3jBYPrSUk44HpBHhLPcd2AW1wvPxMCmb//x1
	 2Oh1yno6TT6ugCOP/xvgDC9HcUKlkmvi7+myKLuMwF0i8V3IgKKlNrFAPt0jnVVoUE9RU
	 ByY4WjQvFU1br6XsFrO2l4tZHmmPWMfGNS/fVjUu8RF/YFZIiwmPsny2M+c7mq7Ii1JnW
	 gocA0ZA6NrUrmE2dm953VxpFAjFMbPZiz1GKlAPOYglW8DMoXIi6wicEml4k57Kcglg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=M9iKDLpy;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C882E606A322;
	Thu,  3 Dec 2026 02:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C882E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=M9iKDLpy
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9BAA9A80BE;
	Thu,  3 Dec 2026 02:10:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 0C0DA18;
	Thu,  3 Dec 2026 02:10:48 +0000 (UTC)
Date: Wed, 2 Dec 2026 21:10:47 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>, Vincent Donnefort
 <vdonnefort@google.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on
 panic
Message-ID: <20261202211047.6c222287@robin>
In-Reply-To: <undine-1796263658300348744-a6c3a632da02b14f@undined.local>
References: <20261202053440.2609843-1-mhiramat@kernel.org>
	<20261202085057.5a08a448@gandalf.local.home>
	<undine-1796263658300348744-a6c3a632da02b14f@undined.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Queue-Id: 0C0DA18
X-Stat-Signature: itypyg1oe9w7qunkqx5nshg3pfjdraot
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+jZDaaBYXQ9vCpWsU97CRiZ/wkmpCaiH4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=fVZXSUSecDgVcKiqplRPZ3mD7niKKio+1BZ7NzZA97k=; b=M9iKDLpyz0f9JjDDzFQq1rBy2tiWZN/dib7JpP/JR3J5w4SrNs8k7reMR+Z2cvXX0836zBDu5/8LDnAw3BBJssCouO2X6yEFDY7FGM0eQwG7QcPRWAxIvADXVzG/7RZJKI7LesitIOvKiNZvG50LtAe9hmWmL3ttSqs48LHqxgA=
X-HE-Tag: 1796263848-975011
X-HE-Meta: U2FsdGVkX19Hcg4g7cBhFb9K/WmravY1R88pF5XlwSslqGhEPwYMt8KqdYL+s39Bwb8PkTbr6H/M1nZySs1clOrlCtZz/9DcVIwaGcS5IfCMtlVI4rFSwpmjp4GdxoWD017DwcpPuDMcEDaKRWJvV5pCGwrx3e4GnYR9HaujjSBOrs+qZDfsj1Oqmc4SrGH0ttf6PMcs5ohwnmVLHMexywIcF3N77NlfQidwCY7oSeDH4CuV2ZuSe5ZjDiZDFj8iOViadGCG6+YvRkfaAJMUSr8kBAY3z3rjZiPyO/bSY6HuOjmuBubcpzrBlHoZMaqpx6qFxKSoHoRtqm32CWUg34RLE/BsKw5wGjw44OWo6srVLNmTjS9fKw==

On Thu, 03 Dec 2026 11:07:38 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Thanks! BTW, should we ask x86 maintainers to pick this via -tip tree?

Yeah, I think this should go through the x86 tree.

-- Steve
