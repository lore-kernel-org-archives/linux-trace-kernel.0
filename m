Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347079;
	b=Rc9uViTjjHapLeB2wXV588ZxoVQv733XHGZdqgornFiiSFshB5v/6fs4NOwO59YuANwI
	 bHk9o0nOQBgqlF097E9m9V65UrlrQ89jcA5B52/spg9U67op2kGZ1hATFhLnXw8kWqszl
	 P8m5hFL/ZNqqi+sYBY6d0rxYD2HEqFzI2Fmw+rFUqfjIoyBOporL+cPX5fcjSGGZnAlq3
	 WbMJU2UOeyGF1FlmBmZuypeK+7iGzJZ+iWwjCKcxhNGHNmkkI5gHnuk0eB8R8PP8lrzr7
	 whKLfhZK6akQKm0PAWYGU+72DbHJ/l/B9BpW+Qm2ZQN7vepJ+uF2HuAKvYCDH8WyCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=35anCrWT9WvQ4WI26wNF5jPOrYcgMcUTwJOHs353t0I=;
	b=ZX7OLeW9riDbk77UjNqceVPmn7Qylqyk+waYtuFiwYLsLgkoIrfSujDEKTKYs7BMYJfp
	 nw2E4wLRG8dOWAikNmNF6G5Ypb4uM6KBi79oUzpxuDHs6iuEbnAVI6TfFAQjhYkc8IkX1
	 gCpgEFp4L8Wi4tpXLj/qNW1J95zjDG6pUSc8KAM1dMy/4LbLGqmafRwG70Jn9kOjmpPRl
	 aSMBrcFsbozjQAIKk+pjp82g14Axd3XgeRk9L2xICLcYs28SF9m8sKiv8crlIb5g3wTov
	 LIK/a4JcDsWMu+kicFozmmmWTFdIq1I3jQW0k+ukWiLL1d4EF79r7WY0iHJoQRDgYLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHVpFaxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F3606A322;
	Fri,  4 Dec 2026 01:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHVpFaxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE561F000C2;
	Fri,  4 Dec 2026 01:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347078;
	bh=35anCrWT9WvQ4WI26wNF5jPOrYcgMcUTwJOHs353t0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHVpFaxb0vei/fnJwXVghPduAcHFBChwWoQMZJH+yUMw483yJGa+YeB/vOvgLuZWs
	 cFIkmTe2rwBpBF9UqZeh4z0Y+w5wIfTJiCEKiE7TdNym2rmTeMw2VcXc9Rcfm6fR60
	 WnAwsyUuODhfUTmOxQkPdKQbW3amRmljsqESnUV9M+KIt4YN/6qmHYmDCg50j2fitJ
	 5g8kPQxR6NobWXYDsjdJdwm9CRCYges6QcuIf/C3+TamN9jB5jrOqgdDcfu3VdbP6x
	 o3E6oCZWFOGFVE5BXmLaWrVYs1c+4XEOzWcjosjOg62CaU9RDLfIh2zoxf6cSW0Gl2
	 +2zLfilaHGBPA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v21 09/11] selftests: tracing: Add wprobe trigger testcases
Date: Fri, 04 Dec 2026 10:17:56 +0900
Message-ID: <undine-1796347076626500741-8439fb6ae398f6e5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-243475@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org> <20261130020252.32126-10-mhiramat@kernel.org> <sashiko-outbox-243475@kernel.org>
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

Hi,

On Mon, 30 Nov 2026, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Will using an 8-byte watchpoint length (rw@-1:8) cause trigger-wprobe.tc
> and trigger-wprobe-hotplug.tc to fail on 32-bit x86?
>
> On 32-bit x86, CONFIG_WPROBE_TRIGGERS is enabled because X86 selects
> HAVE_MODIFY_LOCAL_HW_BREAKPOINT_ADDR.  When set_wprobe:watch:timer is
> registered, wprobe_trigger_cmd_parse() enables the watchpoint with
> HW_BREAKPOINT_LEN_8, which arch_build_bp_info() rejects with -EOPNOTSUPP
> on 32-bit x86 CPUs without X86_FEATURE_BPEXT.
>
> Even when X86_FEATURE_BPEXT is present, struct foo_timer_data places
> struct timer_list timer right after the 4-byte const char *name pointer,
> so both timer and timer+16 are only 4-byte aligned and fail the 8-byte
> alignment check in trace_wprobe_is_valid_addr().  Using rw@-1:4 (as in
> trigger-wprobe-syntax-errors.tc) avoids both issues while still matching
> mod_timer() accesses on 32-bit and 64-bit kernels.

Good catch! OK, I will switch trigger-wprobe.tc and
trigger-wprobe-hotplug.tc to use rw@-1:4. I also found the same rw@-1:8
usage in trigger-wprobe-btf-typecast.tc and trigger-wprobe-btf-offset.tc
and updated those to rw@-1:4 as well for 32-bit x86 compatibility.

Thank you,


