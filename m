Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701934;
	b=NmbFq5Qm9y3U5u8PDA3Ep5y+2qTC75qPRVKhs5pJSnZN8n9wANsK17PtDc1iBV2rDigs
	 0pbsrzN/Qrq+Sb7/iB2pAnLhYvE7uON+tafhz8rzoTcwP7o53tZb/dfdBZS0YIZg9uc5N
	 0ZUYNtoBzRPLmHWjsaIe+MOJ562x+a/K9LnLnLJAqfV7gC7AjojYyizgmAn3J5FjtKRGD
	 6A7iqYYyWt1GFb1oCEXLmi58f1CJgWjoM6dXMNxIJxaO1k/hTXZ703Zg4iCsNtnlUPXHA
	 +kKugwcQTN8MIN0pRChlZ+DfFArdElsxwvlCNueJ5dfhxo2gl498RVO4vO20zN3d3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YyFFEgrIzbe89LO2NKnlpgXodDQuwfCClQtpNz60BBc=;
	b=HJ0XBxUg4KF7TrAX/WKRFNomkrzQKR2h7oaxIKPczziwR7V6FTrILaAMtdeXBfjEc872
	 EHAuNdvwztkBDe4LS6PTwL0UQLptlj/Qur6E7aIy9EB+Hy1PaG+LDVkrt0+8fFQJtoHH9
	 hg9K8xkf3dH0xDEobXnyAqimDOWkzr4T3kEa7DV71ZpDbzmewawokRffOAfczgJQvFhWA
	 5eiLWsauquOJ96SvOpB7D4Oq8pp2An3eLjHanPRPJyqE18H0JJcyOBsvuINap3sPQthpv
	 IeK9wFsT+yGWELv835AtlhxpMqDetAJw3qDnA39KRK1pE7Rtt79NYgoVCDf3BAVL6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs4fcQgn;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA6F606A335
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA6F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rs4fcQgn
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f07a960666so41306635ad.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701932; x=1797306732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyFFEgrIzbe89LO2NKnlpgXodDQuwfCClQtpNz60BBc=;
        b=rs4fcQgn8CtlsM049VjxA4YcbYUpnx7YQMcNeihTCouGj5paazGTgSIZTY5b0oyPqs
         YVy+Gc7IZXF6qz0CSmE5hnvopD3KuZFbem9PwMANegXyQv+QsaXC9jZ6FbE5C3o99KcI
         Gz3gbi75fMC+7aqe8dk6J82EZ87OA61CLkmYGeRo8pNvncq0MI47XAfz2FXZNRjDT+Ty
         ybZU+bbPwYlJcBI3oAB794JsOnhWCQ5y7rJa1Fw5Umhn3fAV6i2HT8mqsK6cyw0OF1hL
         moM6TdQhGyFO/K6isY41uJq5rGCQV2yVLIs88BU9wNJP7onFSHf1IBQ0rIAsj0u/zq91
         2kEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701932; x=1797306732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyFFEgrIzbe89LO2NKnlpgXodDQuwfCClQtpNz60BBc=;
        b=gV5G0sWRBdvCFY3hZV9qPJU97xKSjHWg94J2n9XPFRas6P+yp+JZqc8vBDx3pvXAQn
         abmV4rRbfDCqakLyaKmqEoyqRfFg3I5az+jB407y9eYgVHFxD9fGNkVG2hWcGZrOOlfx
         HQhFZc2U5DxsRn1tX4VA4HA9UFqrZBc9VhWvylFO/8diYp6Js/95dKIR0sxm/loilmrN
         bEG5UVbsWV8J9AlUS3RFZvbgndA+KLxA2DdFNJgZTBAuR2Bm1VS/dpISTG4YLUctKSCf
         K5VUa6Xdzs6pzxZcGXVZLHmeS2KssVW+9DKdmKA7Z6/eM8jF+a1h0XvfzRGxkTcPT2WC
         5tdw==
X-Forwarded-Encrypted: i=1; AL+hErEfEU7rg68HNlSYOpDzFkOtomhLKa0QZwGXfEstSKYExt5LkVLu3IsulCtRSgK1co2AKd775k4UdRXPXFFnRqRsHLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uERa8Tjtfx+yDW8YXBU5Ml0kpW//eXfZIHf7KhnrKdVjX0gzc2g
	bfH/IVrb12bOWi78+KYDOJ5YMTYD1V74fZIjMWFk9g/uPMuovSwUR0gV
X-Gm-Gg: AZFdTZchHp6XySXtgRWP8laU7OQGI8ugtpdg8AwJstmIL60VvoDB6OzZsbQNMYCeUdX
	nmVaXjkOKCfvdpo6CJAn2yyuAsaxM3xBzF3YkEoGuPGXTMLofIMSiaNEpuwzRUw4pqhhoIz78Wz
	lFEA7aWT6D8eS1//QJQndf9QMbMLW7d0If472N5on1y6x11rLctMwkHkTSSAnjeZBObUFL0kdVz
	MgRgzh+J0x5N2jrj1pdnCPrITmEhqPeWYtKD6VAwtFrJaJEOlY2JMsDTUpPPdt6k5DIrBGR19hh
	D+GXPCmwB4iQjvPYjZL1f3E7mdehXalAXAdCAesr4lGyTBTkHYyBS7esINN0QwkBQeePcDsUfnY
	gi/uU1CeHH9ZbcZAG/qQvH/sAB5jbceIw3Wd5fH+UI3RNeZBpPPV6wxww3vODC4cQUEhxaApb+y
	iSh/a7cDBUh0GsN8sSgZWHH+nw94OE/BS4rz6cbgW8mkkLd1UE2ktaMmma0Dj5koPhLGkWfLqhf
	Ao0y5IoToXBpvBSVvkXurP0/Wlm9Ft5ITWIXYR3q6Sj7bNphxbo85vCIqoTvA6LNscrG0luekto
	8RHkXUzVviN/e9E5Wf4/5KGPwgbiIM9v5yqYz/hAo8nYM1JDCjvzjoYERdZ4h+hYfosXRwPS
X-Received: by 2002:a17:903:41c3:b0:2ed:379:159f with SMTP id d9443c01a7336-2f1ba139d91mr120218585ad.20.1796701932204;
        Mon, 07 Dec 2026 19:52:12 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:9507:148b:5e4e:9e0c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm59246215ad.7.2026.12.07.19.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:52:11 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: [PATCH v9 3/5] tracing: Add stackmap statistics interface
Date: Tue,  8 Dec 2026 11:51:11 +0800
Message-Id: <20261208035113.853398-4-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035113.853398-1-lipengfei28@xiaomi.com>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

Add stack_map_stat to report the map generation, the elements used, the
stacks recorded as a cookie, and the stacks the map could not store
because the element pool or the probe limit was exhausted, so that users
can tell when the map is too small.

Assisted-by: LLM
Signed-off-by: Pengfei Li <lipengfei28@xiaomi.com>
---
 kernel/trace/trace.c          |  4 ++
 kernel/trace/trace_stackmap.c | 84 ++++++++++++++++++++++++++++++++++-
 kernel/trace/trace_stackmap.h |  1 +
 3 files changed, 88 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index ced7c65943a9..d80efb5ff880 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -2211,6 +2211,9 @@ static __init void stackmap_init_tracefs(void)
 		return;
 	}
 
+	trace_create_file("stack_map_stat", TRACE_MODE_READ, NULL,
+			  &global_trace, &ftrace_stackmap_stat_fops);
+
 	guard(mutex)(&trace_types_lock);
 	stackmap_state = STACKMAP_INIT_READY;
 	/* trace_options=stackmap on the command line */
@@ -4416,6 +4419,7 @@ static const char readme_msg[] =
 #ifdef CONFIG_FTRACE_STACKMAP
 	"  stack_map\t\t- Stacks recorded as cookies with options/stackmap\n"
 	"\t\t\t  Write '0' to reset it, 'free' to release it\n"
+	"  stack_map_stat\t- Usage of the stack map\n"
 #endif
 #ifdef CONFIG_DYNAMIC_EVENTS
 	"  dynamic_events\t\t- Create/append/remove/show the generic dynamic events\n"
diff --git a/kernel/trace/trace_stackmap.c b/kernel/trace/trace_stackmap.c
index 55ce8df6d2db..076e82dbc4d1 100644
--- a/kernel/trace/trace_stackmap.c
+++ b/kernel/trace/trace_stackmap.c
@@ -42,6 +42,8 @@ struct ftrace_stackmap {
 	atomic_t		resetting;
 	u32			generation;
 	refcount_t		ref;
+	atomic_long_t __percpu	*successes;
+	atomic_long_t __percpu	*fallbacks;
 };
 
 /* Serializes tracefs readers against reset. */
@@ -73,6 +75,8 @@ static struct stackmap_elt *stackmap_get_elt(struct ftrace_stackmap *smap)
 
 static void ftrace_stackmap_destroy(struct ftrace_stackmap *smap)
 {
+	free_percpu(smap->fallbacks);
+	free_percpu(smap->successes);
 	vfree(smap->elts);
 	vfree(smap->entries);
 	kfree(smap);
@@ -100,6 +104,14 @@ static struct ftrace_stackmap *ftrace_stackmap_create(void)
 	if (!smap->elts)
 		goto fail;
 
+	smap->successes = alloc_percpu(atomic_long_t);
+	if (!smap->successes)
+		goto fail;
+
+	smap->fallbacks = alloc_percpu(atomic_long_t);
+	if (!smap->fallbacks)
+		goto fail;
+
 	smap->hash_seed = get_random_u32();
 	smap->generation = stackmap_next_gen;
 	refcount_set(&smap->ref, 1);
@@ -149,6 +161,7 @@ static void stackmap_put(struct ftrace_stackmap *smap)
 static void stackmap_reset(struct trace_array *tr)
 {
 	struct ftrace_stackmap *smap = stackmap_locked(tr);
+	int cpu;
 
 	if (!smap)
 		return;
@@ -161,6 +174,10 @@ static void stackmap_reset(struct trace_array *tr)
 		memset(smap->entries, 0, sizeof(*smap->entries) * smap->map_size);
 		memset(smap->elts, 0, sizeof(*smap->elts) * smap->max_elts);
 		atomic_set(&smap->next_elt, 0);
+		for_each_possible_cpu(cpu) {
+			atomic_long_set(per_cpu_ptr(smap->successes, cpu), 0);
+			atomic_long_set(per_cpu_ptr(smap->fallbacks, cpu), 0);
+		}
 		smap->generation++;
 	}
 
@@ -194,6 +211,11 @@ static int stackmap_free(struct trace_array *tr, struct ftrace_stackmap *self)
 	return ret;
 }
 
+static void stackmap_count(atomic_long_t __percpu *counter)
+{
+	atomic_long_add_unless(this_cpu_ptr(counter), 1, LONG_MAX);
+}
+
 bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 				unsigned long *ips, unsigned int nr_entries,
 				u64 *cookie)
@@ -228,8 +250,12 @@ bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 		if (test_key == key_hash) {
 			val = stackmap_load_elt(entry);
 			/* Insert in progress; from NMI it may be the interrupted one. */
-			if (!val)
+			if (!val) {
+				/* Or the pool ran out after the slot was claimed. */
+				if (atomic_read(&smap->next_elt) >= smap->max_elts)
+					stackmap_count(smap->fallbacks);
 				return false;
+			}
 			if (READ_ONCE(val->nr) == nr_entries &&
 			    memcmp(val->ips, ips, trace_len) == 0) {
 				atomic_add_unless(&val->ref_count, 1, INT_MAX);
@@ -258,8 +284,10 @@ bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 		probes++;
 	}
 
+	stackmap_count(smap->fallbacks);
 	return false;
 found:
+	stackmap_count(smap->successes);
 	*cookie = ((u64)smap->generation << FTRACE_STACKMAP_COOKIE_GEN_SHIFT) | idx;
 	return true;
 }
@@ -419,3 +447,57 @@ const struct file_operations ftrace_stackmap_fops = {
 	.llseek		= seq_lseek,
 	.release	= stackmap_release,
 };
+
+static int stackmap_stat_show(struct seq_file *m, void *v)
+{
+	struct trace_array *tr = m->private;
+	struct ftrace_stackmap *smap;
+	u64 successes = 0, fallbacks = 0;
+	int cpu;
+
+	/* Reset and free also take trace_types_lock. */
+	guard(mutex)(&trace_types_lock);
+	smap = stackmap_locked(tr);
+	if (!smap)
+		return 0;
+
+	for_each_possible_cpu(cpu) {
+		successes += atomic_long_read(per_cpu_ptr(smap->successes, cpu));
+		fallbacks += atomic_long_read(per_cpu_ptr(smap->fallbacks, cpu));
+	}
+
+	seq_printf(m, "generation: %u\n", smap->generation);
+	seq_printf(m, "entries: %d\n", atomic_read(&smap->next_elt));
+	seq_printf(m, "capacity: %u\n", smap->max_elts);
+	seq_printf(m, "successes: %llu\n", successes);
+	seq_printf(m, "fallbacks: %llu\n", fallbacks);
+	return 0;
+}
+
+static int stackmap_stat_open(struct inode *inode, struct file *file)
+{
+	struct trace_array *tr = inode->i_private;
+	int ret;
+
+	ret = tracing_check_open_get_tr(tr);
+	if (ret)
+		return ret;
+
+	ret = single_open(file, stackmap_stat_show, tr);
+	if (ret)
+		trace_array_put(tr);
+	return ret;
+}
+
+static int stackmap_stat_release(struct inode *inode, struct file *file)
+{
+	trace_array_put(inode->i_private);
+	return single_release(inode, file);
+}
+
+const struct file_operations ftrace_stackmap_stat_fops = {
+	.open		= stackmap_stat_open,
+	.read		= seq_read,
+	.llseek		= seq_lseek,
+	.release	= stackmap_stat_release,
+};
diff --git a/kernel/trace/trace_stackmap.h b/kernel/trace/trace_stackmap.h
index 9fccea9eeec6..f3360d0df98c 100644
--- a/kernel/trace/trace_stackmap.h
+++ b/kernel/trace/trace_stackmap.h
@@ -18,5 +18,6 @@ bool ftrace_stackmap_get_cookie(struct trace_array *tr,
 				u64 *cookie);
 
 extern const struct file_operations ftrace_stackmap_fops;
+extern const struct file_operations ftrace_stackmap_stat_fops;
 
 #endif /* _TRACE_STACKMAP_H */
-- 
2.34.1

