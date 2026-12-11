Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954098;
	b=0UpAytELaIbi/iKz9N3v+Wf2uGubm2B1YdGluOiWO4fVO22ak4q9AsaC8oGE9IWvsVEF
	 +Ler343xuLklJQzDexk/r4gatqS8Zp4bo6i/CD+zuD6Y5ztj7n7m7NbFs52Ne9iGoAsft
	 Blujc52R/bdzGhjVpQWfvyb46riOonupnJmNzfFwmjXd/xj+proqXWU7wC6xwPTGiJXxQ
	 lMp9p4gtU87O3X3v7he8NrojnbEEXq6/I56BZIcbP6MFo07halBhJxZuBZOGKl+we8e9+
	 bpNMlrO7sXYFSKQDR6E3KuldTGNYvQMX+ftLInN3AYUnya9X0vIKKUfzHLB2UmlAdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HaLbpyP8jFYsvd6zFYygKEeUdA8iH1yHx4wNszXxn0=;
	b=ivkQs/7fFK91rhqdmONV7sFBYzYSB9fPWjqOQqg6TfdqiotnCLrA1EtQwI//A2z1/aGG
	 0xkZ7/yTbqgWEbEZnLicjottnzYTx/ndkHvKDPj3W4hyLAvfOtVcL/L75VT7/VJnkyoxT
	 EdV7Gxaok/DtuEiJV294IgOTOxc1zwCWTNpNGB2w+eSW10dIUfUOb2MW/heYg4UJ07gx5
	 QpwKAWxUbKdk6usANsGyftUoKbBT9Jv6xIZMVfFj4U9aZD3N1KzdBe+2qIYwIcN0Dq2of
	 0xw8ImP2KO0VoeWonh/zCU5VE5tO4wlit6Cxm9HnC4REPwVevuluKu4eaY3oq8/gW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH72wEEE;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF776606A31A
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF776606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH72wEEE
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949657a20d7so41296485a.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954097; x=1797558897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HaLbpyP8jFYsvd6zFYygKEeUdA8iH1yHx4wNszXxn0=;
        b=IH72wEEEba6l3yZCfxwrzLs+6SQLWEqMLUBTSlLZkKBrHDDpBUxZvZEJ+PpeCJ/Lti
         PJr06r6gytYFjJGzKUufwMYCqi+o4Vh2gPJqlp3ru3BrMgLghJiF4QM/yMPpdiHDGtAh
         ERwUlr9H1uU8cxzsY28a3i8ohaNU/1yBBwhPW8WBoENFtSlI1ykqHbO5bQ8lMfzJwyGX
         fq02QbvO5oVcF097vFmSCGcpZ5a96ws7Yv0z+Wks3rszmm68tLUOIdbJfEYSkdDRZx+1
         ptS4ReaBdNst/Urfljf9F+cWwQ5AtxFrTK5xa3UCg9lTtXTMcWLPNOLEOct+7tqF6Ws6
         JN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954097; x=1797558897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HaLbpyP8jFYsvd6zFYygKEeUdA8iH1yHx4wNszXxn0=;
        b=OlbZw1c0WUVyY6CUmtuC+LG+xnu0UY0nW4ajZTum4O3QIlRrOtkrdFGlrpy9ku9xqy
         bmFZAoHEIjCDBSIArPE0fd3MqmrmZwsp6vYkUdvWzR06zwLLIIT0YW1RBX55nqY8O5BY
         THY7nNCslH3EnNViEpuUnK6Llg5EEjwbSCmjX4v/LO8KfH4cZRBYB/Rd+jfEeQ6mjUFj
         mijEhusyMZL2EaMuJJb5XsTv4hYmvmB8/bUgjwLjnP7e7NLvqQIQMfXnIPHAgO1R14YL
         fomygCPDDKbXXrLiW8epg7W7vLy6zcIP67EHJWCQymarCe4JLWfHbWR1HUwQxvigtU8P
         KnBA==
X-Forwarded-Encrypted: i=1; AL+hErFK/MigMwCPw/hd/5Mf2kkzhe3uglzVIZTnQREL906v58nafDQRSJ32omc4gq06oCOrV/bj4OsIRFcubmTZ0zDV2D0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZtQOKc/p9Z92RxLerlNF6/6nTFsUD6OLAc28v3pgPOC5D6HNy
	gpL9l1J6M4Z5Qp6eJiartRhH/aQZixqYSrexXRzE/VM1LzkD/ul2tI5z
X-Gm-Gg: AZFdTZeQF3xTECSbeN9aUSOPLuFhKp+F1dhqme3x3rrksv8+UAfZMnaJn2I1b8R2PmO
	WI9AtE+3cmm8HOv/s+of+PpqF2FQ6KioktA4qScJSzbRvdUOVgqTut4uyWc0NaKbhNjmd4+JZlG
	wetLtQD4L1Re8xKDzXq3UZAWn9IyubptegrQ1MAaEQaAUjMAWZc3b8Z0fMZ8zAX03X9oZXKXeen
	2YQuKy5qYxb8mBwFR04XoSIiKYvsYwDwIlyfTY08rbWIoliBi/Mpgz7LfuhfvG3ww7HzIipmikA
	7YtY5pL6X8yZxwdfGFDMap10WP5YXSr5qzIScDsbKI+9xT0seVjAgG3TgMZvxJG8CHBxS3p1lTF
	fl8xz7aqqy3LUh/CWRAM46iCYUhGZsXEEtBwX8QR490o+IGjS44TegRL9zN16mbatEhD3VR4+to
	4JUL/RqnsnrxiaNR3iEdnAtDAuk/C1CGwskGz9VOydUvvP/RITFKLeM0bWzWjB7nK0kvRyXeex3
	0QknUoa0+JiJJQZfMeFNzWTBWJae561f9dNJUC21tNgUfJftzZl+wLnT8vCnb0qIWA4yONxDJBr
	WGVXNcKPWmh0za4XabnPGT4PtGV1BXmVtJVcw0fbSI71uO9qb/DoIQE34fVzwpHp6C4yLYstRi6
	/kJw4oqf2Dy0NJN/+EfkMLV8DFqUYWLfhDg==
X-Received: by 2002:a05:620a:45a5:b0:949:bed0:b895 with SMTP id af79cd13be357-94ae6f0b917mr150188185a.72.1796954096766;
        Thu, 10 Dec 2026 17:54:56 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f0892sm104742185a.35.2026.12.10.17.54.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:54:56 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind: Recover the fgraph return address behind a rethook
Date: Thu, 10 Dec 2026 17:54:50 -0800
Message-Id: <20261211015450.54854-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207101214.GJ2668564@noisy.programming.kicks-ass.net>
References: <20261202001852.71375-1-evanfengff@gmail.com> <20261207101214.GJ2668564@noisy.programming.kicks-ass.net>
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

On Mon, 7 Dec 2026 11:12:14 +0100 Peter Zijlstra <peterz@infradead.org> wrote:

> So what is the point of unwind_recover_ret_addr() at this point?

Not much.  With this patch it is one ftrace_graph_ret_addr() call in
front of unwind_recover_rethook(), which then does both lookups.  The
two can be one function.

> And if the unwinder is supposed to handle all this, why is there a
> 'naked' ftrace_graph_ret_addr() in dumpstack.c ?

show_trace_log_lvl() reads every word of the stack itself, to print the
'?' entries, and translates what it reads on its own.  It does that for
fgraph only (since e18bcccd1a4e), so a stack dump is wrong for a frame
with a kretprobe.  v7.4-rc5, kretprobe on hrtimer_nanosleep(), a task
sleeping in it, sysrq-t:

   do_nanosleep+0x72/0x130
   ? srso_alias_return_thunk+0x5/0xfbef5
   hrtimer_nanosleep+0x73/0x100
   ? __pfx_hrtimer_wakeup+0x10/0x10
   trace_clock_x86_tsc+0x20/0x20
   do_syscall_64+0xe7/0x4c0

trace_clock_x86_tsc+0x20 is arch_rethook_trampoline().  /proc/<pid>/stack
has __x64_sys_nanosleep+0xa3/0xe0 in that place.

> Thirdly, since this is all conditional on is_rethook_trampoline(), I
> find it very odd we need to go call ftrace_graph_ret_addr(), rather than
> rethook_find_ret_addr() doing it all.

ftrace_graph_ret_addr() needs the address of the return address on the
stack and the fgraph index of the unwind state.  rethook_find_ret_addr()
has neither.  It gets the frame value that the arch code stored in the
node, and only on x86 is that the address of the return address (it is
r1 on powerpc, s0 on riscv, r15 on s390 and 0 on loongarch).  So it
would need both as new arguments, and the s390 unwinder calls it as
well.

> IOW, its a sodding mess, please clean up.

Would this be the right clean-up for v3?

 1. A single unwind_recover_ret_addr(), which asks fgraph and rethook in
    turn until the address is neither of the two trampolines.
    unwind_recover_rethook() goes away, and the two pt_regs cases in
    unwind_orc.c call unwind_recover_ret_addr() as well.

 2. show_trace_log_lvl() prints the address that the unwinder recovered
    for the entries that the unwinder reports, and keeps its own fgraph
    lookup for the '?' entries only.

If you prefer the lookup of 1. inside rethook_find_ret_addr(), with the
two extra arguments, I can do that instead.

Thanks,
Yifan
