Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370775;
	b=qc+mIB35FtlgGmv2tTmf4kV3/HZAvoJ5mjfs3TS5mWiETeFJS615H3JP+2zLwSiqyNY6
	 UWmwAIATqakG+4lwb7fm9YLdDrSXRnISiFF4liU+ebTSNpcxEl19lMYfJlZE8P9NclSlf
	 h5U6AvXUCuwlaTnHVTugvt5tICbTcK2e6TGdmKmR5K0XiIzg+vC3B3cJ5FmHPEXG4MURY
	 L2w2OT7F6tpANyr8KvnlSMSYguqRGIEpMeXuRoYbDXB8uO82IwMaaDajpgT5T3ICcATFO
	 6+StKtpJ4VMk1BrXKZ8brx3tJtCtKbuUuhtwIrM3Q2d9cDEDfOKXvL5K33SwbxeaFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370775;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Pd0ixP1G1Fufb7/tR+IOqJH+zlyqn7/QKa2RPcUaT7I=;
	b=RIqrgCDUlgnfmd4dtLwEp3UIgACN0G1lgy2wHYk+qhOsL9+iXoLKPsUyuSVCHlD39CsQ
	 tRdJPT7v0/KUsQ/0CXCV7axMIVYmfqXLTF9UkgtmDZAt6BNTHeIIYxpcBQ7dPIijca8uP
	 pZTpAPvB7RKCGMJtRhMvVxQoncQXgeSECVco55RAnbvr47xA2uqs6U2SLwcOpfAY+bUev
	 Ao2WS0GxizAAGFfnwODlDOJDvuhD9hgA7OPn/SjFqtfhQdYt4rQvRdVzu9BW3MTVR93ZZ
	 jLwEo7aVRDhpMIwjlTFHWzHkf9GrTMU/zsov7ULsnLLVe1F2hvYCQiKrXHprGZ7mU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=fV25Y4TQ;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E31606A31D;
	Tue, 15 Dec 2026 21:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=fV25Y4TQ
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 432ADA8491;
	Tue, 15 Dec 2026 21:39:27 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 790F920026;
	Tue, 15 Dec 2026 21:39:25 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:39:24 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>,
 "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo
 <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] tracing: Publish trace_buffered_event with
 release barrier
Message-ID: <20261215163924.38e75e1c@gandalf.local.home>
In-Reply-To: <20261206215935.55714-4-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
	<20261206215935.55714-4-mhiramat@kernel.org>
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
X-Stat-Signature: s33ob68ihf1pdciosyhjm9ba8doh9o3t
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: 790F920026
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18PVan7x9mvE6NL1xDPzszgUUJBYxkbGJY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Pd0ixP1G1Fufb7/tR+IOqJH+zlyqn7/QKa2RPcUaT7I=; b=fV25Y4TQFbEtDC4TjudIkQzwxfmdqRGAufdMdjuQsqA94U+YhtSfAlg6Mok+/RrnwFFyoYtb4LXRqwPCPNvff+uW5nBFMHcB81NZB8+XMh3WWyFjDV7k7Hv+m384N75VTunx+f1GUSct9dxMT1qx3JgnTVXq/JZI1fEt+2jg2qo=
X-HE-Tag: 1797370765-491394
X-HE-Meta: U2FsdGVkX1/XCT8Pb7HkXPYO91fQu6Ta+z4Xn3dWPpwZx4nfNvvTmRT93UFqmL/3Eg9GHZZVhIpSt7VonibJr2qHvBrOm/pqCRDX4bHZbsNyVbFCmVva9otJVFZ6EEA8h0iUU33sFL6Bt5emN1jugEI6EG2qnf8pwfqCEtcxdBdqEVLdmxkDvK4lOzcA2twjM3E/HrnfJ6ePKRe/sbe87r6b9E//RyQymy7aIYkAYRJ9Jh/sj/nuOlA2bGPu6+4e7reEBeca37ElhM1IqiWMizUBYFgrq7fhQqsuNsZ3xL6QD9byjmVex6f7uOm+/9xyVNLKXnoysOZjVf3XLpeTWJBoEmEVbA0B

On Mon, 07 Dec 2026 07:29:55 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> trace_buffered_event_enable() allocates a per-CPU page without __GFP_ZERO,

Would this still be needed if we allocate with __GFP_ZERO?

I think we should anyway as we don't want stale data in the event as well.

-- Steve


> zeroes the ring_buffer_event header with memset(), and assigns the pointer
> to per_cpu(trace_buffered_event, cpu) without a release barrier. Remote
> CPUs running already-enabled events (for example when adding a filter or
> entering soft mode) read trace_buffered_event with a plain per-CPU load
> and immediately dereference event->type_len in trace_event_setup() ->
> rb_event_data().
> 
> On weakly-ordered architectures such as arm64, a remote CPU can observe
> the newly published pointer before the header zeroing is visible, reading
> stale event->type_len bits that can trigger WARN_ON_ONCE, corrupt the
> event header, or invoke skip_time_extend() and write past the buffer near
> max_len. This ordering guarantee is also required before deferring
> trace_buffered_event_enable() until after event registration succeeds.
> 
> Publish per_cpu(trace_buffered_event, cpu) with smp_store_release() in
> trace_buffered_event_enable(), clear it with WRITE_ONCE() before freeing
> in trace_buffered_event_disable(), and read it via
> READ_ONCE(*this_cpu_ptr(&trace_buffered_event)) on remote-CPU fast paths.
> 
> Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
