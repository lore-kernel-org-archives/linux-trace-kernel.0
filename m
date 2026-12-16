Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381493;
	b=oO1tn3Pjq4pwDNv7iCmlAJ2f+X9cs7EgGaqnZi1gpYLMab07Q4LK6Euz0LhJl5wKs9I4
	 aLJ3MBuCLu6w6gpOT1Pb6YsaQJP9DG04q1l3BPeFX8v+bKRMXV3e3uF5NtwLEexPW8SRm
	 U9kJO79o5AnoNmWZS0sQmcfdSrJwcpzibznF5aibAbbqJLxZS1NRBNm0CiSxYUfD8eoKW
	 eFnQ+wiRnqL4eB8eYWxhJp/YZ4rAwZu0oEREt01mZLwIMwx6LOcFq7dXKHP/xX/2zJ3BZ
	 J4eoTEOK7nW+UJ4RILV9kUTSdJop21XBwgiUG9nd90vtBZgm3EpiMnqrtnkMMu1KhSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e36/l6NbDgiYKh0DfoYO32CEytnUm6CEFzUH3ERIYBM=;
	b=VQxfMEEqXJ+8vWZX/SSXwFcluqi1AP80CCkrwy1vUcj1Xa8S8oRTJyOUgXNgwPGAzgDN
	 0a5PqrAVfGWFw+pGgqwcuWBhPKKo2/e0FZnyG4cUoOK3j09BgCA4FkDzCJiM23mrgtx8q
	 1P6Q4cXe/ysfY3HFoOlensniikZm+N4aCahju6lUTmSU384emW/J3OMD+GlnxqwN8FflI
	 V8brWaJKeKevdcyfIL4KW6i6QJ9A9g2SR4CAWlbx8w41Bq4BexNkEMwF20aq1Zx5s59x/
	 RoHqKavBTkDvUs45zD1tJPqMFQJkgSJxqbp+jthfiHfRfQQOgv3G/aCca+x1TUGj9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KweD20z2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEED606A322;
	Wed, 16 Dec 2026 00:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KweD20z2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519C91F01562;
	Wed, 16 Dec 2026 00:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381493;
	bh=e36/l6NbDgiYKh0DfoYO32CEytnUm6CEFzUH3ERIYBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KweD20z2xPc2q1cVek6e2O4IiASq5NcPmzbL261du2EssqyboPX6JkGcDof3HLpTN
	 pGV/TgEuz6tGq92V8IrIE0dkvKoZeInjKkgk9xRsqEbYIg4oW+lJYtZ1r8cHOEa82l
	 ttb88D/zm+79lRCKv+b3ccB0qN0bKsWi/uLt2y57SuWlI+R+wY+3Y3xkCKZMPNwq4D
	 B5JftKaWbH+otuj28sp8LjNelx/OSRc7X9b/6e60TmWgnznJTj7IsKGDZLHs52Ism5
	 BZptLxXDKOez4YTgPYNR0Ak/ugiXeTJ+EKggX09oF+n1frTUtokxtPzGwwg3ZJuvnG
	 b+2op+tM1hjLg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] tracing: Publish trace_buffered_event with release barrier
Date: Wed, 16 Dec 2026 09:38:09 +0900
Message-ID: <undine-1797381489481069659-33d70136f31c5a66@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261215163924.38e75e1c@gandalf.local.home>
References: <20261206215935.55714-1-mhiramat@kernel.org> <20261206215935.55714-4-mhiramat@kernel.org> <20261215163924.38e75e1c@gandalf.local.home>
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

On Tue, 15 Dec 2026 16:39:24 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> > trace_buffered_event_enable() allocates a per-CPU page without __GFP_ZERO,
> 
> Would this still be needed if we allocate with __GFP_ZERO?
> 
> I think we should anyway as we don't want stale data in the event as well.

Yeah, even if the writer uses __GFP_ZERO + smp_wmb() / smp_store_release(),
the reader still need another barrier on weakly-ordered arch (such as
arm64), especially for hot-path which uses __this_cpu_read(). To fix this
in the writer side, it needs to use IPI to set the per-cpu variable.

BTW, `READ_ONCE(*this_cpu_ptr(&trace_buffered_event))` looks a bit ugly. We
eventually need `this_cpu_read_once()` macro for this kind of use case
(update per-cpu variable from other cpu).

Thank you,


