Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797647482;
	b=KXTwnvRoi6I9Uhp7zuQXGffFxXZZ0aoNzuURQ0aMBWqfvHvf3LwO3e9eXrdS714HeEQL
	 bsPznxJaliiFiirVxr2f+vKxRF6VktkElcWZ+1rZbx5amevX0nKVW6vMWThGjuIBEwC4n
	 YgOjKHhGQPNq5QzqO0d5UZRoCo/1ywzG3kFi/b7Uvm0GvhkISteW3te5sy0r+Y/F5SHVs
	 j/yOQVYoYN2izqwhz8ZtPmbWX0Zp/MTgZFaUVkPscWLb+Sxr/TOO1FsT8wt5xSqVMlRB0
	 0jWVd9k8ljSIX/MTKoCMT7woYi2AJaSj82EJKQV0Zvp0YjUQ0Fep7ECFfc43PDEvx/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647482;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K+pQqxoWyCgnoeR9FUbm7B7C/B+PN1tQk34Tjx6jupg=;
	b=n3mSvzbEh36c5OJ+PG83d0mJTIkV8h3hienXKeLH14l+DcPvJ7z4UOCW+vAU7cO6RvdO
	 wYteOSDKlrkO6aWaZipzljIliIhdaz0XONbZmFPuzT63V8eWwLdpQRHh5znR4FsZtiab8
	 fjA4BavaxbrLwCEtp3FcuDTmP9Mn74/Ms6840+aAHq0VQViQUqykBDBHj19yWgo+euXa2
	 G3Ozllos8JevWraia43bjcR1NYiiOijuTjLwp9ghpf/iC1vb8bnzecLyiV7fJZ2sEKRyo
	 bTr8XLsq/uXmyX1qCZ3jsYbB39+TliRHJ4Fh6sCMwUDNx/GSy6dgYV+PWMqWiORXmSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLC5sIFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A83606A334;
	Sat, 19 Dec 2026 02:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLC5sIFn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797647482;
	b=M53+NR5iwbe0zp5GAzKJU12Fr/emEByZ/bZ5JsFfqlkLzlZ8lmngWrs65xITJEmjmRfh
	 PMcbobQzYJE4jPgAoaIQHRTwhgV66BAxVWUlg0mmCNOR1gGer4eB6pWQfnjrQWSQs3D/h
	 3WcWwiekBC//bLCRaWRkE2Io172fmsESiz3HxsqfoWLIHOas0rEkiW/JU9oiAupXZWpTA
	 UQLR4W1XLQKRfMwRUtttl5Q2SvPMVk4f1Mt/E0du2jxBTOOrqlqQN45kTxYQCt5hDMQBu
	 FtO1FPY6pwIOSNj4RY1L8MHURLQgK6M9k4cP81LUbwU7hy7ulvcH9mv51RtHLN+5wQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797647482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K+pQqxoWyCgnoeR9FUbm7B7C/B+PN1tQk34Tjx6jupg=;
	b=Fk3nf2NVYSlBafvafK/b+nxcgVa+kb73VTB+E1Fu1+McKcfxpxgcBYULjS3w9HUFn5uO
	 SawbWfOemaXgiqC8cfTVeOvCWBM7JUzP0tua5Xw/+svd1dSGms7l5Wyou38YtCQo2x9yW
	 G8vvHgU3IDF8PcULTXON4C76+EuIUFAsaQCTrpBWG8c9idAnh0QQvvatQZiigsM24OD0Z
	 pct05FyQHOQGYBW+FvNu9hGwLks6uqITBZ2/Sgga5NM1OJoKuJBCWXCmh5usrppFmZsJL
	 sLrUnrwcs9li1hrj1M1M86uVXCweXPUcm/J/OG0Uh4/JQh3H/EMYDOovqUv6k+BIeGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 463A21F000DC;
	Sat, 19 Dec 2026 02:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647482;
	bh=K+pQqxoWyCgnoeR9FUbm7B7C/B+PN1tQk34Tjx6jupg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BLC5sIFn45PrCEp6zuuTsbotCuJzYSbCZ9nskKbkWvTQLZYddYjyLdyDWfB56ew5k
	 Iu7cDYTdzvFZMe1Qr2eOCew6A4gAP3O+EIrkyDRTimIawSGSEV+39hqtwq3LFgZ89z
	 Tl5hzdlQaKGiy3PBle3KbMGZcQvBeQP7uWCwnddo45eKZcT4pR+hR/lL8ucc0m/ZHA
	 eVFMlwa/6oWWWLiImxQdx9/GCNYG2lrHo/8oSEbRA+wLshZjCZrW/XPH8Rm+Wt4oRi
	 W9rqNjMkewDVmy7o8WfQKakKw5GCoCfRXiLM7dTIERiaap0WL47Df7FnTTSCiHnMFw
	 hcoakgOfQ5lPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CC7A65568C;
	Sat, 19 Dec 2026 02:31:21 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:31:14 +0800
Subject: [PATCH 2/2] tracing/user_events: Fix underflow and bounds checks
 in user_event_validate()
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-fix-user-events-p0-v1-2-a79b9532b6e4@gmail.com>
References: <20261219-fix-user-events-p0-v1-0-a79b9532b6e4@gmail.com>
In-Reply-To: <20261219-fix-user-events-p0-v1-0-a79b9532b6e4@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Beau Belgrave <beaub@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797647480; l=2833;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=Gl4Jd9nLA+kAOCWjY/NUnAh++OINAKj+QPvYupACu+o=;
 b=QNGRIfuIjuHeIIXy4iRHWh6LzF3fDM40G4vmMe4Z4dB6WaFMdkhpCB1O1KIo91nTvvlQSCBMw
 Q/0mG0WBy34BqrXPLOdjIJJ2TT3BeegT78tYGf8ikiZ0W7a6k8etFZ8
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

user_event_validate() checks that dynamic fields do not extend past the
end of the event buffer, but it does not validate that size is non-zero
before dereferencing *(char *)(pos - 1) under VALIDATOR_ENSURE_NULL, nor
that non-relative __data_loc offsets start at or after struct
trace_entry.

This causes three defects:

1. For a __data_loc char[] field with loc set to 0 (offset 0, size 0),
   pos equals data and *(char *)(pos - 1) reads one byte before the
   event buffer. In user_event_perf(), data points to offset 0 of the
   per-CPU perf_trace_buf allocation, causing a 1-byte out-of-bounds
   read; in user_event_ftrace(), it reads the preceding
   ring_buffer_event header.

2. For any VALIDATOR_ENSURE_NULL field with size 0, *(char *)(pos - 1)
   inspects the byte immediately preceding the field rather than the
   string data (for __rel_loc with loc 0, the MSB of loc is always 0;
   for __data_loc at offset sizeof(struct trace_entry), it reads the MSB
   of trace_entry.pid), allowing non-NUL-terminated dynamic strings to
   pass validation.

3. For non-empty __data_loc fields with offset < sizeof(struct
   trace_entry), the field overlaps the trace_entry header, which in
   user_event_perf() is not yet initialized before
   perf_trace_buf_submit().

Reject non-empty non-relative __data_loc fields whose offset falls
before sizeof(struct trace_entry), while still allowing empty binary
__data_loc arrays with loc 0. Require size to be non-zero before
dereferencing *(char *)(pos - 1) under VALIDATOR_ENSURE_NULL.

Fixes: 2467cda1b5c9 ("user_events: Validate user payloads for size and null termination")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 kernel/trace/trace_events_user.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index bb03661bb170..8c251999efdb 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -1612,10 +1612,13 @@ static int user_event_validate(struct user_event *user, void *data, int len)
 		offset = loc & 0xffff;
 		size = loc >> 16;
 
-		if (likely(validator->flags & VALIDATOR_REL))
+		if (likely(validator->flags & VALIDATOR_REL)) {
 			pos += offset + sizeof(loc);
-		else
+		} else {
+			if (unlikely(size && offset < sizeof(struct trace_entry)))
+				return -EFAULT;
 			pos = data + offset;
+		}
 
 		pos += size;
 
@@ -1623,7 +1626,7 @@ static int user_event_validate(struct user_event *user, void *data, int len)
 			return -EFAULT;
 
 		if (likely(validator->flags & VALIDATOR_ENSURE_NULL))
-			if (unlikely(*(char *)(pos - 1) != '\0'))
+			if (unlikely(!size || *(char *)(pos - 1) != '\0'))
 				return -EFAULT;
 	}
 

-- 
Git-157)


