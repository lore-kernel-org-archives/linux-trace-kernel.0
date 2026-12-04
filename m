Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353404;
	b=XEkc1MfCnE4d5xGt9zzCIgXdFa7xyD/LlzwKThdsBDsuNsvBlkoG+cKA5lS2QnBAPk85
	 dUBZ3ijuH23Lc4EbOVyDSNjBrIkQysNpiuUnpwifqINWb9WqtU6A/tVqz6OZzO4AQ7CPp
	 WDn3WqD5RbnocwsqRmW9gPtfhg32rZonF4AjWfb6r1Iz8b84mSFziu4i006/TaasgjXfw
	 5ZF2+1s88zN+9L+0zX3G4ZL+nkZxmZWcDc6TO7zwSroi6ywoxMMymJk31dpxDhzxfrXS7
	 h8o6KwvND89m3e09Lv4oZhwV1jqoAPtWhke/S4gN9UhzZIh/q87+4rBgrYodtW2Tt+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8lzKYbO5BQFkulsK2xjo9AvBNW8heBnDf8vueFxQ/xM=;
	b=CRbY5N2vuI2uDqVYwrBDI512sKcV7AxXXRrvqR3VFrKPYzIMeuh1vuAlhVAJKKPq5E84
	 zixIG/TvQdH8+llvTEX2XCTd0wAleztKLnxZp353/wq7Sw6EoSHyqKI7GAVMmQgQaAx+O
	 6LnNoemZyqc4YDGv3YkeWykTFopwifMejNw6pK8o/JNkKjaxabRSGmi1EI4AWpihZ2r62
	 J1rqUSIjpe6bBjSExJkIJ2/ndmUaWG4n8E+m9we7uT5WmMVBWbJN7npRF+ZJGGJ4bwWgC
	 JQrJXPHDiQW5GJhrnOuwg87sWKk6Syx0BvdSmjbce7/c4NXMrENMfEQ1uat8VmFHf3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i571Ci1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A7C606A32D;
	Fri,  4 Dec 2026 03:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i571Ci1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49D81F0092C;
	Fri,  4 Dec 2026 03:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353404;
	bh=8lzKYbO5BQFkulsK2xjo9AvBNW8heBnDf8vueFxQ/xM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i571Ci1u2S+m5xv5iuaDRcJ8k7WxP5Ju21cuQFun5yzmWEIqskt1f4vaS5aOCLF07
	 FlNEvL5WzjcmfDll2npekmIAYCiRN8zZAlnIt5QmoW29tT7nzeTBvlWILip9GEcoC/
	 xfxH0xTFGLHOt5TotEqyDxYDM5EYm0CaZ8iP5Tw6zwykmcorHbd7utRG0toIOk4rKT
	 kftFjZqI0bS6BU7p5Ry6Dor/AVSJkndzDv74l0N6/J7AGyQkk6PA4lusmCpj6Y1FVL
	 Dl94p9vYUjkUJl1dF16Gi3ALiJQqol6gAq87m91daLxxAoCCIJ81Rn6KIZo2cE4mxo
	 E3r63/jMDnnHQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: Shuah Khan <shuah@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 11/15] tracing/filters: Fix error positions in filter parser
Date: Fri, 04 Dec 2026 12:03:21 +0900
Message-ID: <undine-1796353401246583418-db928bcff9756d98@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261125205602.3699ba86@robin>
References: <179323784538.740114.15323117974242744566.stgit@devnote2> <179323794702.740114.679129900715570251.stgit@devnote2> <20261125205602.3699ba86@robin>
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

On Wed, 25 Nov 2026 20:56:02 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu, 29 Oct 2026 10:39:07 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > diff --git a/tools/testing/selftests/ftrace/test.d/ftrace/tracing-error-log.tc b/tools/testing/selftests/ftrace/test.d/ftrace/tracing-error-log.tc
> > index 6c190620db47..2c900873ce3c 100644
> > --- a/tools/testing/selftests/ftrace/test.d/ftrace/tracing-error-log.tc
> > +++ b/tools/testing/selftests/ftrace/test.d/ftrace/tracing-error-log.tc
> > @@ -10,6 +10,6 @@ fail() { #msg
> >      exit_fail
> >  }
> >  
> > -ftrace_errlog_check 'event filter parse error' '((sig >= 10 && sig < 15) || dsig ^== 17) && comm != bash' 'events/signal/signal_generate/filter'
> > +ftrace_errlog_check 'event filter parse error' '((sig >= 10 && sig < 15) || ^dsig == 17) && comm != bash' 'events/signal/signal_generate/filter'
> >  
> >  exit 0
> 
> This causes older kernels to fail.
> 
> Is there a way to have it check both?

Yes, I made a patch [1] to support multiple carets.

[1] https://lore.kernel.org/all/179622480672.618733.5201288220652463257.stgit@devnote2/

Let me update remaining patches with this test updates.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

