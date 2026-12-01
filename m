Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137016;
	b=aVFtzLVRz5m6DxlJ8pXIxV/Ic2ocIGP7n9YWIJ2O2nFuTLTgEGi2hSHvaI7yCm3oMDuk
	 Cz/G9bfB2HU0Kb5H61FDmVcjan4Y2ed5Kt0NoAQdvoUdrkyFzFfPlMMEug0dZx73BKFD8
	 uNNYUgjLJkeyuzkgKVvGWCJmRHWYypSPtXBuIbY5kXI2O4k7HU5wch/kkgk2IPbUKc31f
	 rD1hGF1RIaDRg6DFIctH10a5wUIBEWKT8RSk7bp1kpDwe0Yl/YoXHf4un73qKmk6TqQ0e
	 kIELFvUR5LoLflNF+/P1xQfsHnpZ0EdJI/mW20Hw9TsWHSdl34B+id3dFFAxJd0FfEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137016;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Rspamd-Server:X-Stat-Signature:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=u5xay1nlCMMktNDsNCvJxixhlfy+WY3dCX34vBL4F08=;
	b=4C6+qqt5nLF7DX7h7yGln95uz/x3TYEimM/ZSc/S9QpZL0B9j/lXaUAe4BJ/eeFO2Nsj
	 qv18f3b7Ffx7YAek5dLTc2whjWIpv+u4hZZkFSioTdwgGBmFrJqdrRVNbh7Z18GBhhGdU
	 t3wHNkReMNj8nzVaZ/UWAqdzkErDmNFQ7aVXJRsGRB7Tj6wI+9XcrWOOJLsKRpWzsK4sd
	 6aSaVUJPNURmgb+PofA/27f/YoYyc1CNESFD/kqEylRHV0vVjKU8owEWctniPJZgeKHxe
	 kvtjp8a4l+1MZWRXoJgkZT9j/SGreM7z/APaF6fvkdrocue9J2Hz3wwa/Tt3Rci9LtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jBEcTwG9;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD9A606A327;
	Tue,  1 Dec 2026 14:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD9A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jBEcTwG9
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 73746A04AB;
	Tue,  1 Dec 2026 14:56:54 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 9B5B62E;
	Tue,  1 Dec 2026 14:56:52 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:56:51 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 Frederic Weisbecker <fweisbec@gmail.com>, Joel Fernandes
 <joel@joelfernandes.org>
Subject: Can rcu_tasks_trace be used for *all* tracepoints?
Message-ID: <20261201095651.436e5a48@gandalf.local.home>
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
X-Rspamd-Queue-Id: 9B5B62E
X-Rspamd-Server: rspamout08
X-Stat-Signature: 6s8i9nrgid7imq5neswamotsca1eath1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/uYxqg4bJpd4JkSiq0L3utS/J95rKR7nY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=u5xay1nlCMMktNDsNCvJxixhlfy+WY3dCX34vBL4F08=; b=jBEcTwG9VDvCvHKttHAO2XcFNH9DBZcgPf98FWdmc4YKk85s+738PUcQxqVW9zknWHdDG4zBjs6wuZlhP22DCQ4TfdcEOhiC0pBTVuM0XidMdqRha8eL9BH1btPJmI7CCeRzLDq5uNCOT9SZBCMrPOkCAbRTQAcelXcQLA6w6TY=
X-HE-Tag: 1796137012-949304
X-HE-Meta: U2FsdGVkX1+hcpUh9zahTUolGEdLPuHDy0LmZWQqNUMskka9+nhxslN9xszueDaqPkDKd5D4bf+JJGZGQTglhhFp8izDMU0EGQe6cqZe9gvrC5lG+arVfmoQ4OHdSOcfkDULnlLTnHhMfCAEQ650BuBegsGFmZVxwA496lY0Ncs1KEdLvzBNgUaRFnTKj0Uefg+Q/Qn+hb62t3wFvRWyO5XBD/5pDbO0ai8D9+BloiLFX09F8ndeZ4MO9h5Mt71MzTnxAxp8mApeOhBetWP8DdbdKu+sFDpXCNvKCCDjdbfYnUCwSVkMAilzUBC9KVu/

Paul,

We currently use two different RCU flavors to synchronize tracepoints. One
for normal tracepoints and one for "system call" tracepoints (AKA,
tracepoints that can 'fault').

When we added the system call tracepoints, normal tracpoints used
preempt_disable to synchronize them, but we needed the system call
tracepoints to be able to fault to read user space and could not use
preempt_disable().

For system call tracepoints we used rcu_read_lock_trace() and
synchronize_rcu_tasks_trace() for synchronization. But to handle all
tracepoints (normal and system call ones), when unregistering a tracepoint,
we had to call both synchronize_rcu() and synchronize_rcu_task_trace().

Shortly after, we updated normal tracepoints to use SRCU fast. Today normal
tracepoints synchronize after waiting for the tracepoint_src grace periods
to end.

My question is, what is preventing us from using rcu_read_lock_trace() for
all tracepoints and remove the SRCU tracepoint_srcu implementation?

This would simplify things tremendously if we can do that.

Thanks,

-- Steve
