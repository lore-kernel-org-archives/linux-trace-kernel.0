Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056280;
	b=1oSrKVHtmJam9+4V6gSVGtA/MKZ2pknUxaQvn3yHzWcrwA9gTc7ffI/P82n03ESTIxVm
	 5o+SqZJ6a1RUoILnE0nmz+b8PN4brkiyc8Mn0xcM5iSlqb+UHNyc77i7fvESyYPweDBvH
	 4VmqWGX7H0ZpoC1d1mecHyCm7BqDs0TWz3IbaZAdEV03MpG2JfnqpsSo+5ZX2beyHhoUW
	 iDLwAytE/1MNKKJzdAqDnZrRsQCsLLyN0w9kjs517t+NwS7G5EXH9AG2XwLOwASvsjopC
	 z4XVvOzKBHj9yLWigWj+U6CdxvEKTyUyv8wWEnOQVdLsdK4yfAYInlRUgsH1EjERe6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056280;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=VW3WED34LGsUsufb8Yw9IvbV9ZlmylxF2P/HkeopVdc=;
	b=hw4T4R/k+5x+mtLkgOEud7eDCEyfwa0wxLN60C3mfFpV3O3GFCSzpgJP3I8iJfihGKiI
	 /E2BkxsX3Xb7F0MubqsO0iCQk6qHElqMR+DAtuewmim3jx9lCUGTaTHq/odeLCl2c2+Ay
	 iwjFSmuWPTqXgM1zHY2yLhQSadnO3lOuDPQLBege3O4F0L+j/+84DhoMCAyetPasntq3+
	 I1n7HwaQibsqKJfpN+t+WtMKRfjX87It4ZTC8nsbvRIiu6Dt9VJqsoJxf1jml5X5VosOb
	 w+P0zGl7+ak1gSTvWlBjiHClmvn97DAgY9WqPBWWVLRQKchRcBZbqSbZtOUrwT6OYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=E4Ap4roR;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEE0606A31C;
	Mon, 30 Nov 2026 16:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEE0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=E4Ap4roR
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CD2211A0A63;
	Mon, 30 Nov 2026 16:31:11 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id A9A9220027;
	Mon, 30 Nov 2026 16:31:09 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:31:08 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Song Liu <song@kernel.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Keep preemption disabled until the recursion
 bit is cleared
Message-ID: <20261130113108.293e4d1d@gandalf.local.home>
In-Reply-To: <awymd-hlDBuj_JRD@gmail.com>
References: <20261113011333.20813-1-kmehltretter@gmail.com>
	<20261124111425.487a2ec8@gandalf.local.home>
	<awymd-hlDBuj_JRD@gmail.com>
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
X-Stat-Signature: ubim8s4r99yuruydn7fu5k36b6uyr6ic
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: A9A9220027
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/tHZV0PixzRF0wyrtdgrxqtxgtiND4fuw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=VW3WED34LGsUsufb8Yw9IvbV9ZlmylxF2P/HkeopVdc=; b=E4Ap4roRQzo+3RsfKGmxhMI2JkHGd7qZXqELPSsfZbQa3vROgWxDjDfHDYgUL4Nsr0dQnnH1aNL99cPtNfigOhhiUC37L25thXlkTTkeEVOArbuBM7ptANpfKnHdNnujl+v3w2YpvGjsNx28+BUhTnbYxBQS8N/vhD5KowOftDQ=
X-HE-Tag: 1796056269-412570
X-HE-Meta: U2FsdGVkX19/w2cCWyqLi+E9ORRuDFqYz1S7Bn9aFNKLn1qRE79Zj3RIUDFTKZvQekQoRA0gbId5KDKDrNlTVkl1lKCTnkgs+oCAyiDzKcCxZzpU4OBTzmXJtnXm1+4DiNt1l6VAFHXKmKoxW+/GJcb6Mh+YYzFVAAkirve1/vz+o3rc1540lUX1vHNv5bWKc1R41RMX87COVbaK0sYHkbyTWtCjHZeOVco4N3MdmRQO/z7iPsPCoqj4Ai2mXLrqZ8275r6poQEEuVKwpEH5v3SpYnKVw9RnJZIF+l992cPRdYqvCPkNOS2dir0pAe1+AXnqOYpwLYDZ+baX0njVijYOZrFqZiUO

On Sun, 29 Nov 2026 23:34:57 +0100
Karl Mehltretter <kmehltretter@gmail.com> wrote:

> Would you rather drop the patch, or go with one of these?
> 
>   1. Send the partial fix above as v2 (keeps your check, fixes >99%,
>      leaves the two short interrupt windows).
>   2. Reorder as in my patch using small noinstr helpers for the count
>      updates (closes both windows, objtool checks noinstr on x86, loses
>      the runtime check, adds a helper call).

Why are disabling preemption before the checks anyway. It's not the checks
that are causing the issue, it's the setting of the bits themselves.

Why not this patch which disables preemption *before* setting the bits,
which should give you the same results?

-- Steve

diff --git a/include/linux/trace_recursion.h b/include/linux/trace_recursion.h
index e6ca052b2a85..95c3a066dab7 100644
--- a/include/linux/trace_recursion.h
+++ b/include/linux/trace_recursion.h
@@ -149,12 +149,12 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
 		}
 	}
 
+	preempt_disable_notrace();
+
 	val |= 1 << bit;
 	current->trace_recursion = val;
 	barrier();
 
-	preempt_disable_notrace();
-
 	return bit;
 }
 
@@ -163,9 +163,9 @@ static __always_inline int trace_test_and_set_recursion(unsigned long ip, unsign
  */
 static __always_inline void trace_clear_recursion(int bit)
 {
-	preempt_enable_notrace();
 	barrier();
 	trace_recursion_clear(bit);
+	preempt_enable_notrace();
 }
 
 /**
