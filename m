Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815927;
	b=yEx/U7SJQLW3Y2gCoFoL2zrQy0s9+dIxVYcuPxB3PEB2K26rpmiUK5zbvVrmjfv/aXjr
	 Xx5YKlWtHYpFbpcefarKh77O989rcnNxAnCuRY6LSFr1S5C5eu3svFutD7o7zCtS407xR
	 3eRDIyTboMdb+pw3j3EGsdvTZVtptnhs3u+a6MAV3CfxXbcU2Pe0BaVSm0MWD/sMtzQ0Y
	 54HsaARSRXwU29PHtnBH7P1iahL02kASTMyeUS2AWUNCZlJwGpoWPW46BK41I/qKRSw6A
	 phJJvs1NPMKIwpeM1Gz+3LMDxBGN4pczFpU3u94oYcjL3kzeizSXeC4oQ3lVbs6SUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YaJHyXFuqWVsUtFVKXTUSTpEEokNcx3b7ZX+vODtqu8=;
	b=qOMnAsUUHn3CNsonrwoy6v1msk0r+ID2dsNBImtHWKeHAQTvQuzRvnhqp1NUAd5+qGNt
	 +HzJWgGXQy/5QxYpIwfafaEFLWCiz1FrSsJrT4rymkBKiSQ0fUguvMlHW/RBzK1sqc1xS
	 8rqhv23HQZVHFg45FbUtSyBoCB//RXr5HMLnM3f4Hhh5bSOltP1lusk8vizxBVaHdXkm4
	 vdcZclY6vZP8KAWedcmNUSdKMhvu5l+H3lMNDqyQFcXVKOZnk5y4DCq3DizQETtVhskDu
	 PNU2BgmRorkeKK0lGG7vydg9Eyk8h5PkXGyg9Z49BVL3JjYrjbBGSyMJPrfv3RZfdkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHsBSrgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520AD606A31D;
	Wed,  9 Dec 2026 11:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHsBSrgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE681F00A06;
	Wed,  9 Dec 2026 11:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815926;
	bh=YaJHyXFuqWVsUtFVKXTUSTpEEokNcx3b7ZX+vODtqu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oHsBSrgD4xxNNd1SFZIRlSseCbjOR1bKl6ayQQM095QSXmQY/vRJ5fTzDWJamERCl
	 rU7bFK/J77m5ih/Np+eUoAh8h9dFkRar0Ox6txjKY5QXi/T4TlCqM69GjzZz67whjj
	 K6P18U5KFE66iRH++b0IAWOW1T2OVkRoJtdyNUljqcW1oCQ515MSEY0/Mv9I2iULrO
	 +YTY/Itk3Nozrh2T1yf87R3l7bLj4E/qFhXUr4z5iy/4KwKZ6PDwb6IpWGm2FalCXH
	 CZXINc61Ca6ZYb9OTiZOqBVdJCfW0qz+mXFkdlE5sCpEZsdJR5MZnch8uBRD/cizZL
	 6L4hyHgB/sPXQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, Steven Rostedt <rostedt@goodmis.org>, "x86@kernel.org" <x86@kernel.org>, "H . Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on panic
Date: Wed, 09 Dec 2026 20:32:02 +0900
Message-ID: <undine-1796815922042592171-9557d4a3b32d7df3@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209035445.GFaxjRBWDwYsGojzTo@fat_crate.local>
References: <20261202053440.2609843-1-mhiramat@kernel.org> <20261202085057.5a08a448@gandalf.local.home> <undine-1796263658300348744-a6c3a632da02b14f@undined.local> <20261202211047.6c222287@robin> <undine-1796781421606786540-f1c561f2690c9853@undined.local> <ceb2a93e-6c75-47a1-bc6c-84abd744185f@efficios.com> <20261209035445.GFaxjRBWDwYsGojzTo@fat_crate.local>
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
Content-Transfer-Encoding: 8bit

On Tue, 8 Dec 2026 19:54:45 -0800, Borislav Petkov <bp@alien8.de> wrote:
> On Tue, Dec 08, 2026 at 10:27:06PM -0500, Mathieu Desnoyers wrote:
> > On 2026-12-08 20:57, Masami Hiramatsu (Google) wrote:
> > > Hi x87 maintainers,
> > 
> > Are we so specialized that we have maintainers for the
> > math co-processor now ?
> 
> That's the wrong job title - it is XSTATE maintainers now.

Oops, sorry, it was my typo. Of course "x86" maintainers...

Thanks,

> 
> FPU got fat and bloated.
> 
> :-P
> 
> -- 
> Regards/Gruss,
>     Boris.
> 
> https://people.kernel.org/tglx/notes-about-netiquette
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
