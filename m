Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788508;
	b=QfRqgzKSisEM274GIWdevOeU/texqOSJmNoHIP37gTqrZ6QyPWApVttEW8DT3GO9vtr6
	 Yq8nu8NXFGy0ZEGIq0TPwjou2oZPxDwTR5zeI9tYFIymxzz5Fachn3MtGz6x2cGGgTrRB
	 oEXKlFV4Oy7rK2d0bjFwg0atH+WzmppmmpT3OUa9OfDmKWNBNSbspcNg8GEMbocGX+IWR
	 CmFMferLnOJbWtkiCU7AuQmKbK/tB61trgB4wtixrGlltGPO4Cvl7NJKTHHAFZgdfnyjB
	 vetwXDFIqNWkAl2bB25S8YsXj9+oZ0yR65L2XlEDgniE7/BjDg7G7Lx6E+ZfO2zE2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788508;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BRseJ+z6hfw3KkFDjviwh/LUb2kHahqHc9Qsb08R+I0=;
	b=x3j0qy4CVFeeH3D8mhTmFAnOlXOriyQNYFVf1zgDRT5Kfxx5X8eJ04nrD96wXrVFEvSG
	 kwT01eMiCuLlbn7/NS8qzzJbVpIdhGPcA+l9ImBBLGxSAstUhaI9+cbpZf36rnk5XNW4V
	 NjRL+VCyiG62q6gXf0QgePnk774Guz3otP2xvgeynB5Ie80oP0snSMz1JjtlvVQ2IqBzU
	 ba5U8cYZSimTFUUJBhWGgF0uUOL96MlbTCzsTRy/n/ilAHoQrTEqjRwYAcZWIUZU3/e5p
	 n1dqk6psPSMTCgbLpKJ9SyCiclBj9Dv80L63UiUYpX9XKjI5vFLWaStZTcZLV8F/c0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=jM1jFDhu;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F986606A31D;
	Wed,  9 Dec 2026 03:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F986606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=jM1jFDhu
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 7357B40E0268;
	Wed,  9 Dec 2026 03:55:05 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id olZIiuiMoMp8; Wed,  9 Dec 2026 03:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796788502; bh=BRseJ+z6hfw3KkFDjviwh/LUb2kHahqHc9Qsb08R+I0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jM1jFDhugtsgpLV0+Ac7tqkGeiTFdiv+JyWvclFx9X900YriZLXArfYNmBhvgT9+5
	 0vdbeYbGq4xi+Ww3ncLq3U0L5Ke8epK+u7Osbevz/FqFWxRp+nMR9iuRHOs8+xaJ6m
	 zINrFiI4nuZWlXBNRG+u9yyTIDxNaAUi12Um3ADx9B3JZ9pqquHmPCjnc6G8fe+/w9
	 tJ9msfBQ/QTKPT3qbQxn3xmkUijuNQXGENJf/vvjvknE4pn3EvANTrHUKPMNTXIExs
	 tu1uG1bl/xgHgJ6yZ7MQbpL9g15OhCI8N72E3/cou/60qPKBy29h8SIeJXlHB2xobN
	 mdV8jb0CquAJJA/HRHv6duabOeH8JEk0JDc2aJRDsMU7pjvO1tMQ2EYDFZWAH9Cyda
	 wo7AlbT2ydQaLoxuchiNEsAQU8v39U/qN1tv+7WF8L+d3tLmYeZ3lPqXvYhgxj9Swb
	 9PQsI7nuQiZbk45kZ/gpqxLTnpRfLqV042qDPydu4JWYuUiozKUoKo6Fk6u7yUYe8c
	 1SgpZWpwJ/KOC67bJxv1qAeURLXWsq/CV0KV4NOUS3IBgFYSbJG0hp6GfmipgU55v+
	 w5cmO0RKVMzIKUSgpwY1VxuDik5MtPdnflw5H1buQxt+CxSSendL2IUYFJ83CNSPWU
	 ym1l4iEDK7NYC3oMcdEeprrk=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C58B840E015B;
	Wed,  9 Dec 2026 03:54:48 +0000 (UTC)
Date: Tue, 8 Dec 2026 19:54:45 -0800
From: Borislav Petkov <bp@alien8.de>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	"x86@kernel.org" <x86@kernel.org>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on panic
Message-ID: <20261209035445.GFaxjRBWDwYsGojzTo@fat_crate.local>
References: <20261202053440.2609843-1-mhiramat@kernel.org>
 <20261202085057.5a08a448@gandalf.local.home>
 <undine-1796263658300348744-a6c3a632da02b14f@undined.local>
 <20261202211047.6c222287@robin>
 <undine-1796781421606786540-f1c561f2690c9853@undined.local>
 <ceb2a93e-6c75-47a1-bc6c-84abd744185f@efficios.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ceb2a93e-6c75-47a1-bc6c-84abd744185f@efficios.com>

On Tue, Dec 08, 2026 at 10:27:06PM -0500, Mathieu Desnoyers wrote:
> On 2026-12-08 20:57, Masami Hiramatsu (Google) wrote:
> > Hi x87 maintainers,
> 
> Are we so specialized that we have maintainers for the
> math co-processor now ?

That's the wrong job title - it is XSTATE maintainers now.

FPU got fat and bloated.

:-P

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
