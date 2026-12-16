Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392221;
	b=anm1zOMZZBM2NFPmpS9HM4M7BybOxyXdBZWES5Aa2grreaXvelBbz9a5PhDjyzYxYk9Y
	 7AR0pfmsex4Sh6VFoGwoIJvtQjUW4XWtqWTmZpvN/DidhOU/JnDg9+Bga2jR6/N+SX0rO
	 IGB42Ig7B9j+540n/bSgt1z083dIgKMxBhgdne8JlXN99MiXgU+UYoJ0B11fAZ8AV+n8T
	 8w8nstZT7WzTP2vFnDUJ7/pTix63fyZGCky/L6KGHKAcT8QyTm8b+6GfxKXKt6L5TMsyN
	 F6be5jeo+7gmV1ipj/3k8jh7b+rQwTTd0okh1YGSnu1zmQLZNDaSpY8a7/UmlBGMOjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p/6m1cAVFsbzZLeH+5f5zDrKoPJBpyByaGoDWjjVf+U=;
	b=3HdGFholbLWph9iYbLtfc/qJpceraenSg+I2vEw4Il3UB205h4KgCUAy+460TIVws408
	 g/IHvLdTKeRYnEgR6EmMSAZ7m2wW3y8P1xo+HwTpsFacMMjnGwzAOddq2eDVys7TNrkC+
	 8MmPqiO0zBFudqYZPw3TQgLcBRqlsk5gfIHd2JCHa4fKVAiKybs3kHk2PZCzWRKDE8uNE
	 aFaaTcU7XUBCmJQ1QQkp3AJOXGMW38VMeLbFxbz0KGtfvNXc/B+r6Men+KJAhhPZ8KQ+5
	 F4JAxiHfekOU09UQb1gdNHQP4Wc3DwzG2cVVRl3jsYlCZVCwV/hNJcvQcbg9Ew8xldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPfBjex2;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C996D606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C996D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPfBjex2
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1038942b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392220; x=1797997020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/6m1cAVFsbzZLeH+5f5zDrKoPJBpyByaGoDWjjVf+U=;
        b=hPfBjex2XVvRwT4QmXzEC6HHu7h5sAqZsM3Y8lx8kWMC1hGqUCIHn5ILb/Q40arEZ7
         hfcLpV1sXN3ZA0kssPHJPKXAy5jvN5vmv5SUrvqpjSGXPDSaxafQhtTlg4+2vtbYW8iG
         qbG3F3fSu3rHkuV1FVXcGFOughSGZQXcf4HKUpuAWpMWYvAVMAIDAj5rLIJRMLIHSZr9
         xiLyE7O7r9l3/FKXek0pfFISN1jnEqe097fKELWrSKGZPCQ706kVC55LgIBIvt7d7s/q
         hiwoYcQhp4CFhvPSL99XE5xueGq4Oz71odxTHXFbT0pzDzT7RagHqNRoc/FPASCWTo1N
         P+UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392220; x=1797997020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/6m1cAVFsbzZLeH+5f5zDrKoPJBpyByaGoDWjjVf+U=;
        b=hDe4CyYOQZRqBMCFZVYD9vgsAFhRI2Eb3UY6rbKUb1Hkr5c0UxzzcyfUSGRzSo9Q9e
         I3EmzL/1FW5PoE51w8uwy9R7qJcXgW2aWh3IxijzsRUBLKgJ7cgUzSvZlvCSRYptLqtd
         cKU3uzamFnsah2cyEROl8kdBKggXYP7i4eJg/cA4SmsWmt2cVA5eASoEaZs3JGf3GnS9
         L7hB84WmJr8VZ00WQJmiHKfH4fby1ipDw9xEPLRTFkfnMuGnO21XFVmlItuL/uSjRWOe
         u5yN0gYBpdGueFeyfjFLPK3JF9QXxmK5GqXTfFKZnWdNBRJYJn5WLqKcdLIzJpD9Gu2C
         B9HA==
X-Forwarded-Encrypted: i=1; AL+hErGsURbHe9GG5XqCTc0jBJscYVFvrgH/OzkeoduveaLl/66oKqbo/lF60DxUkO88dW1qOiSfLBxuVF2Y5jgulMfZ5Bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8gFyeAFFJ/3PGFWtIkHJHxLPDysb3RKXA68wRDDjuWvvSKu8W
	yLNaGRBJhRUcA6NjV5xJeZmpyXXA7Lp1wRa/u5Y+nZcjWzmZlVyRtfA=
X-Gm-Gg: AZFdTZfMKUhDVKjwE/+e4+lhEtL/QC12XB5amDovdWPQzt+BhEkdGzjeemDPec2ddIr
	fbIH2Lq87hYEfYXP3Yk4wpcQGcO6Wm8WWDfiF5vkWFbKszCXKCKmoMX0GU125K+Ng6g7VY+7zis
	UuU+LATuXyMqQBUozo5nBGu9vCaYj3Ha4pmw029JCIfTCrW1OOcLzPPSwZQlg8TtN5PzmIFiHNa
	e2ZiytZdtvJFIJnGAzYcN3E2dUH1Tfazb4Iz44mRVBvIe6ekmhOJIIldYJ62Frcb2MB1FZG5Bx8
	6uH7ji4Jp6xEXI9yBIv74Sx2IFeBevDMYyJDi+juTwPscpnGtK97Cjp1sZYNGDvg91KA/pHqTpT
	+C1w58GwDejUNnyvnq27/6NPdPJQYLTodGFwfuw8xyoAGZRjKR1d1YaZkeEN437JhpmYxmJTGpv
	6TQIRout4AZMC0O2L/Jg0u+1Yxv5bmM3dsNgrWlj5r/lPeDyr60Bhvlf2VOMX+43TeqjNBKhN08
	0pWXoFlWPODG+aWpSNwpZKOKEdVQ8lRfETpnQSHAWGjw6XRYXE2u2RVjQQtKGLjcgPxw9mWCvZT
	SfjsX6gK03mHlZxi6RJ6rFFeXOZ77Kwjg32b678xlKyuaw4AzZ7RHUYgWtTv7Rv4LMVO6N3S9BB
	A
X-Received: by 2002:a05:6a00:800c:b0:88b:9eca:951a with SMTP id d2e1a72fcca58-8f0a0586d10mr749044b3a.1.1797392220091;
        Tue, 15 Dec 2026 19:37:00 -0800 (PST)
Received: from Jinwoo-Park.tailf4dc5a.ts.net ([220.73.47.51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm3487585b3a.57.2026.12.15.19.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:36:59 -0800 (PST)
From: Jinwoo Park <jinwoopark2202@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinwoo Park <jinwoopark2202@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing/syscalls: Zero the padding of perf syscall event records
Date: Wed, 16 Dec 2026 12:33:48 +0900
Message-Id: <20261216033348.1971-1-jinwoopark2202@gmail.com>
X-Mailer: git-send-email 2.34.1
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

perf_syscall_enter() and perf_syscall_exit() build their record in the
per-CPU buffer returned by perf_trace_buf_alloc(). That buffer is shared
by the perf handlers of all tracepoints and is not cleared between uses:
perf_trace_buf_alloc() only zeroes the trailing u64.

On 64-bit, struct syscall_trace_enter and struct syscall_trace_exit have
a 4 byte hole between 'nr' and the first 8 byte member. Neither handler
writes it, so the record keeps whatever an earlier tracepoint record left
at that offset, for example the upper half of a kernel pointer.

Syscall events are TRACE_EVENT_FL_CAP_ANY, which lets an unprivileged,
task bound event use PERF_SAMPLE_RAW on them, and the raw record is
copied to the ring buffer as is. The stale bytes therefore reach user
space.

Clear the fixed part of the record before filling it in.

The problem was found with the help of an AI coding assistant during a
review of the perf tracepoint code and confirmed with a reproducer.

Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
Cc: stable@vger.kernel.org
Assisted-by: ClaudeCode:claude-mythos-5-2
Signed-off-by: Jinwoo Park <jinwoopark2202@gmail.com>
---
Notes (not part of the commit message):

Tested on x86-64 with a mainline build from 2026-12-09 (7.4.0-rc6, KASAN):
without the patch a PERF_SAMPLE_RAW sample of syscalls:sys_exit_munmap
taken by an ordinary user (perf_event_paranoid=2) carries non-zero bytes
at offset 12..15 of the record; with the patch they stay zero. The build
is warning-free. kernel/trace/trace_syscalls.c is unchanged up to
741be8d29b7e (2026-12-14). The same behaviour is seen on v6.12.121
(e.g. 0xffff8d67 and 0xffffe01d there), where the fix was not built.

A reproducer exists. It is not posted here; I will send it to the
maintainers separately.

An alternative would be to clear the whole record in
perf_trace_buf_alloc(). I kept the change local to the two events whose
raw data an unprivileged user can read.

 kernel/trace/trace_syscalls.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d92..f1adcde8235bc8 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1485,6 +1485,13 @@ static void perf_syscall_enter(void *ignore, struct pt_regs *regs, long id)
 	if (!rec)
 		return;
 
+	/*
+	 * The per-CPU buffer is shared with every other perf tracepoint
+	 * handler and is not cleared between uses. Clear the fixed part of
+	 * the record so that the padding between ->nr and ->args does not
+	 * hand stale data from an unrelated event to user space.
+	 */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	memcpy(&rec->args, args, sizeof(unsigned long) * sys_data->nb_args);
 
@@ -1608,6 +1615,8 @@ static void perf_syscall_exit(void *ignore, struct pt_regs *regs, long ret)
 	if (!rec)
 		return;
 
+	/* See perf_syscall_enter(): do not leak the padding after ->nr */
+	memset(rec, 0, sizeof(*rec));
 	rec->nr = syscall_nr;
 	rec->ret = syscall_get_return_value(current, regs);
 
