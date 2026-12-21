Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859612;
	b=FT9lICkeJUeco6OZtyTMu3e09QsshSA+bJa5aJaTzjt/MUAoJxgfiX5qA/WD6vjExwcx
	 vKTVe3gmLgt1bzQIlhxEDrik3cikw7k418OsnMSutFmQnrIx5pq8jx/3ZQZaVPQ/QPYNl
	 tRSmCtMVaY8gDP90oGfDyaJ9Ln244QjqgBTbDmV2UVF95cPIH+twFzxpMyjDuq2IjmSBt
	 rBQvunh4AhYFp4uNVZR3aCDIbFKAcGL4EzeFiZ9dA+O4avgsuHLTi6YzlaIJbWMgV0CEp
	 rRebOPGK4jwlnLUEfG7xuAccUMeJ4t52ttxLq8zx2Hqa0xD83K0QuNLPyCNuwDgizIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j7oxC7Fra2UKQ9Gkm+V9jWny1Ro3N9PCL/f71mzMo6g=;
	b=xsAGZZ9EqyZR427IP0qVY+EE4w215iejWPjNx1M27VMeQod6e3GU5YsFRxc3YrCKkHLE
	 x0ceuUcIIL6F190hhJgVBKHojQiqY1W600A8S+GM38Os8FVwiSDu0Zbie8V3cUQML1ZhK
	 Lcgmu/V+KGgxLAJpkO0zqREyZ66iNCp0y6EsAfKn6S1OnbBYV3cqYDizABcmfNPlS1LGb
	 GlDBakkO4eHLsbfyokH0Cv+d5I9re8rW2j4dkUOlvzQmsTbdVstRJxhvxNHEkVVZa85xo
	 w9zRvEYXDkRMsOVvradjH8j36Eph6FnS8aZtbqaM/yFPJbUXgdsdoJ7MHRy1ZdwCHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4j7oORx;
	arc=none smtp.remote-ip=91.218.175.178
Received: from mta0.migadu.com (out-178.mta0.migadu.com [91.218.175.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE81A606A33F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE81A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4j7oORx
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YUCebQ1UTZx79RKnNq7Ks2Vo3GuZiyTOxKPSSaR0DcA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797859609; v=1; x=1798464409;
 b=X4j7oORxFLlsYUT8jl71MlTRW48YAu4I/OE/AHhvhuQuoqLnsDIEBQge/MMFw+26O4W2zKfA
 TRgQEw/p7Ab4mt2tjlz/0rXY2nM0/Um8yJZS3P/jnKgDmMqVpHnqKL1v5lPKlFofbufHvVWQCdv
 ed+PGZiZBepIfNkiulbvR8Qc=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46c8f1cf7bb90b85;
	Mon, 21 Dec 2026 13:26:49 +0000
X-Mizu-Trace-ID: 46c8f1cf7bb90b85
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Drop the grace period before resetting a ring buffer
Date: Mon, 21 Dec 2026 08:26:39 -0500
Message-ID: <20261221132639.3924439-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aykifpek-RwLlnNI@google.com>
References: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev> <aykifpek-RwLlnNI@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 12:58:38PM +0000, Vincent Donnefort wrote:
> On Sun, Dec 20, 2026 at 09:35:15PM -0500, Qiliang Yuan wrote:
[...]
> >   operation                     before (ms)           after (ms)  change
> >   clear trace           16.92 (16.82-17.91)    9.93 (9.15-10.25)  -41.3%
> >   clear instance trace  16.94 (16.48-19.57)    9.98 (8.79-10.23)  -41.1%
> >   trace_clock x2        47.35 (47.02-47.62)  31.21 (30.47-31.37)  -34.1%
> >   kprobe event cycle    58.65 (53.78-60.76)  49.16 (48.94-50.14)  -16.2%
>
> Resetting the CPU is just slow path. Does saving a few ms really matter here?

It is a slow path, but every tracing session goes through it at least
twice, and the tracing tool waits on it:

- Perfetto clears the buffer when it sets up the first ftrace config
  and again when it removes the last one: FtraceConfigMuxer::SetupConfig()
  and RemoveConfig() call Tracefs::ClearTrace(), which truncates "trace".
- atrace truncates "trace" right after starting a capture and again
  after dumping it (clearTrace() in cmds/atrace/atrace.cpp).
- trace-cmd record and start truncate the trace file of every instance
  they use, via tracecmd_disable_all_tracing() -> clear_trace_instances().

Each of those truncations waits for two grace periods back to back
today and for one with this patch, about 5ms less per clear on the
32-vCPU guest. So it is start/stop latency for tools that collect many
short traces rather than a throughput gain.

[...]
> > -	/* Make sure all commits have finished */
> > -	synchronize_rcu();
> > -
> >  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>
> As pointed-out by Sashiko, we must make sure all commits are written before we
> sample time_start.

Agreed. v2 reads time_start after the reset, so that an event committed
during the grace period on a CPU that went offline, and thus was not
reset, still predates it.

Thanks,
Qiliang
