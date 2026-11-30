Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068361;
	b=a7vuiFpkJzZhUi2YIULotPofIeiOqdStGTKqrRkwfYK8ZSb0fKxOeA40hZ4rgSz1x+Oj
	 dpMxET4Fw2d+i4dYsC3iwjHMUTyHLAazlibMoMZPJ7qEH/lJgmn0xUj+41NFTp2Sx7s+U
	 bs7a3nfsWf4eZeyV3jRzk9FoCTomhg1Hl6qnga3prNrIlUvk3TJuWR4PMRLU1+uFUonLx
	 HMiAAOpwrlzvN92kLPC4aGJL52hYPrSxPa1kviRiEAyVT3vA9IClB08JaGorxFcTTXZCW
	 SDAq1E4n+LH9sK6rfnXfsJVb0h/yKWErINlrK8txzF54+ouqiOWUObV0i7eU7ZRz4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068361;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=0RD5f0PguKAPc2c6VcoYj5C6uM73HR+RQom/iV7JI2I=;
	b=l+8wyCtAWAOn9TpbUKlfruv9KA18JONoChkLtKGdSJg9u2Snec7E2dkaOMfVmnkZ8TYD
	 C2ZOYZCK30Azg7TSsKNOcKVwctd+TjDmyZe4mv5fgww9nsdV9qjfFaubWhI1+KjsL75Ne
	 rMq/piS+PGvIIJTIpxZJikyixii/METe996Y0GiMHJ5cVinLa0Se2jz5aS+x+qKLl+kJz
	 8ODQ6+xp2miXEUe0WZF106VNpEQlUKMEy4TuVbQVBIVizY/+M76wUpiTmucasqzzlgyxR
	 KWt7l9s1+qbhkx/7gQjvPX1XFlO+XChq5KetI61mJ0e71xZUZVzdKjngy12sSqP5fSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DWGCY9aj;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7327606A320;
	Mon, 30 Nov 2026 19:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7327606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DWGCY9aj
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5EE00160B84;
	Mon, 30 Nov 2026 19:52:39 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id CE40817;
	Mon, 30 Nov 2026 19:52:37 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:52:36 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>
Subject: [PATCH v7] tracing: Do not bother getting user space stacktraces
 for kernel threads
Message-ID: <20261130145215.347d42c0@gandalf.local.home>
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
X-Stat-Signature: 9p6is9zybgyxiwq8k7z3gcmbhexyr3pe
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: CE40817
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+qP1t3OlrSB9DLZ8cKT/ExRd5AbPHX0lA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=0RD5f0PguKAPc2c6VcoYj5C6uM73HR+RQom/iV7JI2I=; b=DWGCY9ajEQaGKVYxBRvnlUlPsz1oLaxTM/cxJFUYg8pqaI7NDEEO5PDayVOpbNQu3NEGk/1heVdbTcp/lrbWqTCFciS42AZjSVij8CcAjoSNx9NwzfqZxT+mLkpQBSlJmbS3tVzT1l24rAVz9gpqB4mGDQ7FTTX4DkWt0iCGcFo=
X-HE-Tag: 1796068357-724809
X-HE-Meta: U2FsdGVkX19DPpQi4O/QBboyyfBr3VUoyA2HOMXnWmVAKurX0RO1JqBqBmArLKqlDDQALtXpCLMzUbyDu9U7X7FE548y/uJjYJF8oHBWsnY4Yeem9Lv3EY+HFc8dXFpHk2/abc1wkGwNKrH826dVkoFB2xYYYrOZJpzy8fbWvp2B8w5fzGN1nBWkv1FkwFTiSL5L4VhflVLZ4TdMDCN6zLLvJO88w7Sp1WQYKeh0XNRCP6Oj7afJ++Dy7qTkfMNKHzeXgxmI/sqQEe1tAhY0DlFWkVqdhShYJQdbgjQTkiCr65Ig0eh67OX67xTyI/4FFN8wUXkwtiqBK5U3xKZn8jtFpVp61wbQz7k2205O4E2zET3/sECSkpSBmXxcdNqvjUSRKxXplCnbBWm4awtxEWDfJyvqSus3ZHm/w/rKjsWY0m0AVGmVl5CsIHyyfBo8NALQO8TUtZV0gktwhyJa57P2vdwEL/GsgvUkqFMkyyY=

From: Steven Rostedt <rostedt@goodmis.org>

If a user space stacktrace is requested when running a kernel thread, just
return, as there's no point trying to get the user space stacktrace as
there is no user space.

Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
Changes from v6: https://patch.msgid.link/20250828180356.546256287@kernel.org

- Make a separate patch from the user stack trace series. This patch stands
  on its own.

- Use the new "is_user_task()" helper function instead of open coding what
  makes a task a kernel thread.

 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 926a2eb247df..181b565786a9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -2280,6 +2280,10 @@ ftrace_trace_userstack(struct trace_array *tr,
 	if (!(tr->trace_flags & TRACE_ITER(USERSTACKTRACE)))
 		return;
 
+	/* No point doing user space stacktraces on kernel threads */
+	if (!is_user_task(current))
+		return;
+
 	/*
 	 * NMIs can not handle page faults, even with fix ups.
 	 * The save user stack can (and often does) fault.
-- 
2.53.0

