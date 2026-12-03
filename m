Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262098;
	b=EDjl0cBm6eHO1pYxrhT/xwJcGBKvekm+IK7feppqdt9Ur3OuP4qCn5m3oIwmOclGCXkR
	 7yw6IlLMwV0QwaEaPRNhBylBQZvRBvw7nRNOJSLeq0Bh8tN8asidUW5NiZIGZMf2vCK5J
	 ySguDd8lmpDhMIpEPRl2FsMpxl/wirVHcBsCePqIu/GPoDkkXlFzLxfecV4Aca7kQHWGI
	 SjI6EzeAersJAo7Crv1UTmPCLiTLQPTOY8whBRTekc0iIeFSEUqF8mLHqoIDFXuR5Bd21
	 YCaeXSL76RsWXU7mhHbAD06gvl55gzjrdY7aOohtTJuo76+aX5XNXAOYScid/WJpF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262098;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Do7x065K3k2EzpYxdCcUYFRH/wC647UoEnKc3Rx0fIM=;
	b=LogReUwhaoNgQRFNQD9tHPBD0wn2vvoukZknu1MWvIHQyfImSCisZ00be6+pb7gl+Lnk
	 jr2irzWrGIT5RFA4np4uVlUnN3W13MKFASFxmvYe0x1lBPOf7c4IUhBRoxtS+rX65S4Bn
	 6snIflG5zGK8r760OHEOgxy4saLtJy9/PkKckZV+sweGcFuuqtcgdZ0AJd6PmRgC6CNdz
	 ThJp06jUUH/qRhi8NMAC5QdKsOyq7eZFg26QfToKblMBBoAXyGdwzy+5x7beZU2EPXpEX
	 JAcNOVI1GRbCaELNAzwaLEqQeARbn8MKJ9G1fDi7y4gs/p9Rpqlc/QEAiwa7vG9EuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBKcn3zr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDDD606A32C;
	Thu,  3 Dec 2026 01:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBKcn3zr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A7A1F00893;
	Thu,  3 Dec 2026 01:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262098;
	bh=Do7x065K3k2EzpYxdCcUYFRH/wC647UoEnKc3Rx0fIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HBKcn3zrniEyD97xHJyM7mhxhTWXkR0E6/C6UTDwNyiBxmYWDEH8cgrOj2/566luT
	 J2rufQvIuu4IIX1Wq/KPr/7lFvjoohGP/Xmde71rzEhZpe+7KGfgnQjLC6RVxkO0fo
	 vyvsocF81b+DMr5BDyN6TCM2gHWWTHVIrHfy7YAhqvFIlmzahwtdQotCCXzKlAdGPh
	 WaRjpn6mP4uGQoWPpIu/7WGJ3tYM2ejGRlxCdmXy1rcOmVcXFBQWvGxr9h2zZpP8cd
	 HzhCBYl03QgUMGnZtrcIoEz6afUPSuvAiKPhbL7n2nkd/sXP1uBDRoVWdWD3m7CXD1
	 hWfhfwwvRwArg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Shuah Khan <shuah@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM from config
Date: Thu, 03 Dec 2026 10:41:34 +0900
Message-ID: <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2> <20261124091833.3c3d705d@gandalf.local.home> <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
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

On Wed, 2 Dec 2026 10:37:33 -0700, Shuah Khan <skhan@linuxfoundation.org> wrote:
> On 11/24/26 07:18, Steven Rostedt wrote:
> > On Tue, 24 Nov 2026 07:32:32 +0900
> > "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> > 
> >> From: Masami Hiramatsu <mhiramat@kernel.org>
> >>
> >> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
> >> parameter and reserve_mem_find_by_name() are built unconditionally in
> >> mm/memblock.c, and persistent ring buffer instances via trace_instance=
> >> do not require a separate Kconfig option either.
> >>
> >> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
> >> selftest config fragment and the boottime test README.
> >>
> >> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
> >> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> > 
> > Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
> > 
> Masami, are you taking this through your tree or do you want me to
> pick this up?

Hi Shuah,

Can you pick this to your tree?

Thansk,

> 
> thanks,
> -- Shuah
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
