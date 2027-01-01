Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792210;
	b=uD2gJBJ/ymp4Kf0+72zBl1xocYj5zmAIhO/0aVKFOxgeXVq4oYcwztqnDnOrsqYdx9Dk
	 KEYpidZRexh7kaIqIdqGs+FlI2sgVrZhBydvdEKoAgRw3nM35RPY2YYXnpOEhp3NdX4TR
	 MB40MmiuzPJuHegCEtYZOpXDEbzjSqVI5vkRB60m8uavZ6VaxkAYQPIejVsjnR1yVH7Kd
	 rNx4Ho2NU1CZgUhInVc9JQ2yUiIYdbg+rVyFO53H0Y540UZw4lXww3VsgXHtnefkWjM96
	 5sF3gZVRM/xvWhlg/ZcYOHMedUVxVM5XfcplLjSdyXCQC5D+YI7VP32WtRAape3yMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
	b=t4U2WsCJdYiF0sfUq0ctjbjDhe50c4Nqv8XWcqeDs8H5P6lN5h0OROJ7CcY0pdWnfFu0
	 7pQW/nCZTAKhQ/PYIZz+uPVhhQd8CkTVCa5+vPKiwT2YYYVroqwhmiS01qwK2zDZaNE17
	 RAIFEfdkgGd+5KkjKExIB9BhXNazDS2ODhxJQ4+I7fyrqFqh2v74448SfR2RT3Ll1b9Gg
	 mkbIRYqwnt9s0dicoP+M5x/MCDxinOKADjbW4Qn0XzkFIl29sgZaYE+NGCbz/NQRU/WgP
	 VJu08wmPzuMdWf+FZ03CSVWFhwsF5u/VM0nqt7S5z4KxFG9903J488WGSg4cMdo/eQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LkFK/FAT";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883FB606A689
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883FB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkFK/FAT
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so57898125e9.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 00:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792208; x=1799397008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=LkFK/FAToLBrrSqOE3DVLNRbJTdCRGO/jjrpsXPBbxvNmZNHqTe93xki3D3XQmPhro
         oMx95CTq1v8TkbJnyPyP/Ipbud2XkyYztacgGaG0vWYCQ0XAEJNsRIm81R6qvy27jdKn
         9Bm383foTANkwE4S8AnltAHKmwBT/rddVSw1r94TBnXCeB499Yv9/ZTX4t+kpyubnVfW
         a1GDrYrl5IaomDCWDBcImqBF3VYe73+oBT0+ccajYAmq/Jq3Rjlb6bu0OP4LntIBQUJu
         9YL05GzmPIxfPRPe+Uz7LsOzb67VAvIGM29sOqcUPvXYXkDmX8qGQBbYoACgfbf7cwYp
         0w7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792208; x=1799397008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=1cXIafvsR4rjAQnHGqKo7aW191l6DYPyLC+QqQXzfpLIw8BURSBfM4jrRBGlRBXojW
         j+VOiWPp8tMcennYX+/qsbFhfsaIg372W1oKmdj+GN89UJHaWlgby1csNVMkA6J6oCih
         43YBfXCZL/2GSZgzCiaTsOXk16BYqUgzeHUeBfrBEkn8yW4OzM45gwGMzumAf7Y8b4JK
         OGfVsICZ1KTj0NHFjElaXx7QcEMlDztyUQ4bNLcUYmtUSRpwA8jWH3tP8K5qlChZoYJU
         /rZkHk6WVNUCro5QTAjs+uIN/dFHS9hg5/Wj0Cm7fbPhJbRONEkvUWCU+fudrfBoHRP+
         CuPw==
X-Forwarded-Encrypted: i=1; AL+hErHaGT5Bs7yV3C+tpbB68Y0dkxxKZqiD04JIVHmYREXsqkEjFewm1RCfWggivNWIfCZoNhrLbZStj0B8pjucWefm85s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcl1EvJ24vkF3aCQXn2Imhn3eCfoQvutMpPRRkvhCSE/dDVUxb
	g5eRFSbPLGhbfEF1DtltV7OT/3A2ovq39FkVkchX77/5bdl6ccih3ZJS
X-Gm-Gg: AZFdTZchYUXaYkrgcFtbpF1oofUxo5v1blnv3aq4/p+W8iF7LIktGc48GKw1th62Pao
	BcCWyoQ8hp3nabFx4757jzPsuTBor3ZhOruv5txUOZ0jYQsKHFJpK8GkFn7jnbMbGG8II8JVvfY
	lgA5oQVOthsgvPbnfT7NrobYBZocKT6hVaIeFu1zGDfpT2nuue7JJahqpHMwy6uqXWsSQlLvots
	rlZ4KRQQIt/DMtoKBkk/NyciTNokgOCix4odMqKquE3Zgcmjc47da1KbGLv6mxIzbXwxo2qDBQ3
	le685vjwqo5SO/RgRi53epTswFTwCShIocbTUHnvjIOA6n0ZCn05Gz3d/113Yu0tN+uKTmsV3AR
	FHIwcnEukSqiNHfx1t5MrPH0yBnRl8veYhULIQuYA2/AJuDQyS4wkEFFkHNgZLAvktlOacucLUr
	Iz9Tc9qjNg0zYOtVViQDEMOGohMDfvVCc9ZOqp4ybzlu3CTUiyml4oBIArBE5IGAeixARNRXZY0
	fLw9JG4ivOXkKSXof9oilvBa2wtCuhlgBNOqjGKDY7Bmhi3B03CXxWlaXKe49gZTge+zi9unpPI
	UrxdeBPk0ml8oqd1/9hS7lBoXalSysn33njoNvD23lyXIptoQSab0U55Hd5Ds1RA/Sk2777vh6V
	XqpqEeGFTbBs/1XVsxEpVecX+oE90FPQQ12LZIZmsY2qsTT1rQwZi0JnVxFKnA/56J2obm7DX4w
	k=
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr483892695e9.27.1798792207533;
        Fri, 01 Jan 2027 00:30:07 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm74480260f8f.38.2027.01.01.00.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:30:05 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	live-patching@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 6.1.y] ftrace: Fix BPF fexit with livepatch
Date: Fri,  1 Jan 2027 10:29:57 +0200
Message-ID: <20270101082957.105780-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

From: Song Liu <song@kernel.org>

commit 56b3c85e153b84f27e6cff39623ba40a1ad299d3 upstream.

When livepatch is attached to the same function as bpf trampoline with
a fexit program, bpf trampoline code calls register_ftrace_direct()
twice. The first time will fail with -EAGAIN, and the second time it
will succeed. This requires register_ftrace_direct() to unregister
the address on the first attempt. Otherwise, the bpf trampoline cannot
attach. Here is an easy way to reproduce this issue:

  insmod samples/livepatch/livepatch-sample.ko
  bpftrace -e 'fexit:cmdline_proc_show {}'
  ERROR: Unable to attach probe: fexit:vmlinux:cmdline_proc_show...

Fix this by cleaning up the hash when register_ftrace_function_nolock hits
errors.

Also, move the code that resets ops->func and ops->trampoline to the error
path of register_ftrace_direct(); and add a helper function reset_direct()
in register_ftrace_direct() and unregister_ftrace_direct().

Fixes: d05cb470663a ("ftrace: Fix modification of direct_function hash while in use")
Cc: stable@vger.kernel.org # v6.6+
Reported-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Closes: https://lore.kernel.org/live-patching/c5058315a39d4615b333e485893345be@crowdstrike.com/
Cc: Steven Rostedt (Google) <rostedt@goodmis.org>
Cc: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-and-tested-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Song Liu <song@kernel.org>
Reviewed-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/r/20251027175023.1521602-2-song@kernel.org
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Steven Rostedt (Google) <rostedt@goodmis.org>
[ Backport to 6.1.y: the functions are still called
  register_ftrace_direct_multi() and unregister_ftrace_direct_multi(), and
  the error path already calls remove_direct_functions_hash(). ]
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
Hi Greg and Sasha,

I ran into this while testing live patches on Debian 12, and I think
6.1.y is missing one half of a two-patch series.

6.1.160 picked up 3e9a18e1c3e9 ("ftrace: bpf: Fix IPMODIFY + DIRECT in
modify_ftrace_direct()"), but not the patch before it, which was only
marked for v6.6+. With just the one, attaching a BPF program to a live
patched function can turn ftrace off:

  WARNING: CPU: 1 PID: 577 at kernel/trace/ftrace.c:7660 arch_ftrace_ops_list_func+0x193/0x1d0

After that the live patch no longer does anything until the next reboot,
although sysfs still shows it as enabled.

As far as I can tell, modify_ftrace_direct_multi() can now return
-EAGAIN, and bpf_trampoline_update() then clears tr->fops->func while
the ops is still registered. This patch moves that reset into ftrace, to
the places where the ops really is no longer registered.

It is easy to reproduce with the livepatch selftest module:

  insmod test_klp_livepatch.ko
  bpftrace -e 'fentry:cmdline_proc_show { @a = count(); }' &
  bpftrace -e 'fexit:cmdline_proc_show { @b = count(); }' &
  cat /proc/cmdline       # shows the original text again

I saw it on 4 out of 4 boots with Debian's 6.1.0-59 (6.1.195). One of
them also crashed with a NULL pointer dereference in
bpf_trampoline_update() when I disabled the live patch afterwards.
Without a live patch, the same two programs were fine in 3 boots.

The latest 6.1.197 (Debian's config, cut down to the modules my VM
needs) shows the same: the live patch was lost on 4 out of 4 boots, and 3 of them also hit a NULL pointer
dereference. With this patch on top, 4 out of 4 boots were fine: no
warnings, and the live patch stayed in force the whole time.

Song, Jiri, could you please check that I got the backport right? There
are two small differences: 6.1 still has the _multi names, and it already
removes the hash entries when the registration fails, so that part of the
patch is smaller.

Thanks a lot for your time, and happy new year!

Seke

 kernel/bpf/trampoline.c |  4 ----
 kernel/trace/ftrace.c   | 19 +++++++++++++------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index b509357..bb5af4c 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -496,10 +496,6 @@ again:
 		 * BPF_TRAMP_F_SHARE_IPMODIFY is set, we can generate the
 		 * trampoline again, and retry register.
 		 */
-		/* reset fops->func and fops->trampoline for re-register */
-		tr->fops->func = NULL;
-		tr->fops->trampoline = 0;
-
 		/* reset im->image memory attr for arch_prepare_bpf_trampoline */
 		set_memory_nx((long)im->image, 1);
 		set_memory_rw((long)im->image, 1);
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 2369a91..01fa120 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5668,6 +5668,17 @@ static void remove_direct_functions_hash(struct ftrace_hash *hash, unsigned long
 	}
 }
 
+static void reset_direct(struct ftrace_ops *ops, unsigned long addr)
+{
+	struct ftrace_hash *hash = ops->func_hash->filter_hash;
+
+	remove_direct_functions_hash(hash, addr);
+
+	/* cleanup for possible another register call */
+	ops->func = NULL;
+	ops->trampoline = 0;
+}
+
 /**
  * register_ftrace_direct_multi - Call a custom trampoline directly
  * for multiple functions registered in @ops
@@ -5737,7 +5748,7 @@ int register_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
  out_remove:
 	if (err)
-		remove_direct_functions_hash(hash, addr);
+		reset_direct(ops, addr);
 
  out_unlock:
 	mutex_unlock(&direct_mutex);
@@ -5765,7 +5776,6 @@ EXPORT_SYMBOL_GPL(register_ftrace_direct_multi);
  */
 int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 {
-	struct ftrace_hash *hash = ops->func_hash->filter_hash;
 	int err;
 
 	if (check_direct_multi(ops))
@@ -5775,12 +5785,9 @@ int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
 	mutex_lock(&direct_mutex);
 	err = unregister_ftrace_function(ops);
-	remove_direct_functions_hash(hash, addr);
+	reset_direct(ops, addr);
 	mutex_unlock(&direct_mutex);
 
-	/* cleanup for possible another register call */
-	ops->func = NULL;
-	ops->trampoline = 0;
 	return err;
 }
 EXPORT_SYMBOL_GPL(unregister_ftrace_direct_multi);
-- 
2.51.0.windows.1

