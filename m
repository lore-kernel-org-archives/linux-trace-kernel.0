Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158216;
	b=N+M7hTp7d+536JH6/fdZtCF+R2Wdj+mXEoYHdKW8IUbTSqStVqL08VLOIjkWBEdGLwhl
	 dqvevI1J1AItj1nzLyymL4WJbc9+S6xdcoNOW/uv3leaVWUTNublpyASYWyb1L3lQ/Iu2
	 +ljGI2cy3MSd5TbUK3RwZPn9eEbNwqI7NHG7RC63bDsrlc0Q8bMEbub4pIQiDcf4WbtJK
	 Pfihlb1TmnrlxOTKQkI/lRS68FctkQ8SMScf878o0CNjMXGj1rFPb/z+IEnx2rmom976d
	 pdl07C+HJGxvQguOp6Cs9iAzZwsUmnLWnEaAd7r1JjKWQzP/lmo6XxqBYSoF33dtKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158216;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=9O+L3yEDUZS7eaF4oOvOAitU4YcSJMHg6CO7QqaU9fU=;
	b=bpp0HCaQSIwP/qwJf06+NslREWbVzixszhRhEBckAnY9N6PfG98qIBiJYC9TdQUy4W5f
	 P6p08WEGcnv4kRVrLWNyRiu3Pfw0NqzJStIwblqjo6B43zfaSuT4tqiDBPAvaBJHWbwLi
	 kHG9MW9gd88HgOCZf7aT8xuhKmUgeFmkXCMjplC/tK76UntXrnz0o3OSt6QoCQ+IWwTTv
	 kvav8sWlnc8F5Bx/aIGsQEQS+g2NDwMYMg5NjGG0otslpmsc1Optds1rBkk2XMZsM669L
	 FBVdOiCEKv3VNYrXqPtWmLLddR443K6xwmkEEvA1BH4ivWH3j7EIA0xqrBqAUAxz+ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=0FbiJ11E;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96686606A31A;
	Tue,  1 Dec 2026 20:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96686606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=0FbiJ11E
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA54012104E;
	Tue,  1 Dec 2026 20:50:13 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id 0FE462002B;
	Tue,  1 Dec 2026 20:50:11 +0000 (UTC)
Date: Tue, 1 Dec 2026 15:50:10 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Antoine Tenart <atenart@kernel.org>, Tom
 Zanussi  <zanussi@kernel.org>
Subject: [PATCH v2] tracing: Free all event filters after RCU
 synchronization
Message-ID: <20261201155010.3f9d268d@gandalf.local.home>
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
X-Rspamd-Queue-Id: 0FE462002B
X-Stat-Signature: 446zbnd8sk1rwa6uzhuyio4tjuun1obo
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19KOPivmRqhgWCDwmVI3Pg2i9cV5PS2MNQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=9O+L3yEDUZS7eaF4oOvOAitU4YcSJMHg6CO7QqaU9fU=; b=0FbiJ11Er1qzyx8uqBoyx1hIRddRwRdW/lj994HmbIIdTVL+QpSGE6tqahrfIPVOnd6ISfnhUMJRkUD7vwxAhE+89N35R4HOmtiWltJYZfQQIOUa30pgsYwqLEitfP8OJhftmbrhcsbEU38Mw1lgKrEI46z/WMrxWXCOyE8pxv8=
X-HE-Tag: 1796158211-180806
X-HE-Meta: U2FsdGVkX1+c0T4jMPgX+4+ZwGk0nmlTnT5acRufmRMVliJ9TsKoVEr0Z4VfT/je4uF49M9pO0K0wqDjwJdR7ytL9dH/vzhoVrhXvIGTFPg5zgGn5XRGZuUhUpvkHYs7a6KOjRSc0078opbW/D0Dk9skxijTmL9haNwcStNgT/rLBBtGbt/vqkMEr1abq2oMUlJidaDFFiEZ3fa9Egu5phguD6pC3/IKl1YOMtAYAZX6SLW2KxZ/7T+DXS8iai4GMT7O2yP4XSevM963NFgkoAn2XBcV1dHTuSopY+lEJQ/Uf/AqvNEnWoWD44mL3mhlH6zbsr8d9Crumi0+jke1n6Pb6c3hY7KK8cgnnQqYyd1uTLRHiug4tQMxseqxQLUoYOBnKs89EHg4vfP/p6sqmcHvIR8mSrPRrpHIJ2kvNXLbYRyxyyF18JR1shcRuf6zXMLyBpwQKaAD0qY15dFLwVxudZGdNJk/itabykEIIKlpnWE6+B34vspBic2q9keK

From: Steven Rostedt <rostedt@goodmis.org>

The global functions free_event_filter() and ftrace_profile_free_filter()
do not wait the full tracepoint synchronization needed before freeing a
filter. That is, if a tracepoint was activated and disabled, there could
still be an in-flight reading of the tracepoint that accesses the filter.
If the filter is freed before that RCU synchronization, it could cause a
use-after-free bug.

Most of the filter freeing code uses a delay_free_filter() call or uses a
try_delay_free_filter() to wait for the synchronization period to finish
before freeing the filters.

The try_delay_free_filter() allocates a temporary list object to use to
hold the filters to attach to the RCU and work queue callbacks. If the
allocation fails, it simply calls the trace RCU synchronization needed in
the function (causing the caller to wait).

Since filters are only created when used there's no reason to create a
separate descriptor to hold the RCU and work queue fields. Just add them
to the struct event_filter structure and then use the filter itself to
add it to the RCU lists for freeing. This means that the
try_delay_free_filter() call will always succeed.

Instead of having a separate item and list head descriptor for the freeing
of the filters, the event_filter itself is used. For freeing a list of
filters, use the first one as the list_head and attach the rest to that
filter and send that first one to the RCU function callbacks.

The try_delay_free_filter() is replaced with a free_filter_init() that
will initialize the filter->list to be an empty list and send it through
the delay logic.

Now update the free_event_filter() and the ftrace_profile_free_filter()
functions to use the new free_filter_init() so that their filters wait the
necessary duration before being freed. This also removes a lot of code and
makes it simpler.

Cc: stable@vger.kernel.org
Fixes: a9d0aab5eb33 ("tracing: Fix regression of filter waiting a long time on RCU synchronization")
Reported-by: Antoine Tenart <atenart@kernel.org>
Link: https://lore.kernel.org/linux-trace-kernel/20261126132830.14992-1-atenart@kernel.org/
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
Changes since v1: https://patch.msgid.link/20261201151540.797d15a0@gandalf.local.home

- Remove newly unused function __free_subsystem_filter() (Sashiko)

- Initialize the temporary filter_list variable with kzalloc_obj() (Sashiko)

 kernel/trace/trace.h               |   5 +
 kernel/trace/trace_events_filter.c | 153 +++++++++--------------------
 2 files changed, 54 insertions(+), 104 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index ff08474d6e79..0e63332a664c 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1589,6 +1589,11 @@ struct prog_entry;
 struct event_filter {
 	struct prog_entry __rcu	*prog;
 	char			*filter_string;
+	struct list_head	list;
+	union {
+		struct rcu_head		rcu;
+		struct rcu_work		rwork;
+	};
 };
 
 struct event_subsystem {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 588215f7252f..9f3040f9a62a 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1370,11 +1370,6 @@ static void __free_filter(struct event_filter *filter)
 	kfree(filter);
 }
 
-void free_event_filter(struct event_filter *filter)
-{
-	__free_filter(filter);
-}
-
 static inline void __remove_filter(struct trace_event_file *file)
 {
 	filter_disable(file);
@@ -1393,45 +1388,31 @@ static void filter_free_subsystem_preds(struct trace_subsystem_dir *dir,
 	}
 }
 
-struct filter_list {
-	struct list_head	list;
-	struct event_filter	*filter;
-};
-
-struct filter_head {
-	struct list_head	list;
-	union {
-		struct rcu_head		rcu;
-		struct rcu_work		rwork;
-	};
-};
-
-static void free_filter_list(struct filter_head *filter_list)
+static void free_filter_list(struct event_filter *filter_list)
 {
-	struct filter_list *filter_item, *tmp;
+	struct event_filter *filter_item, *tmp;
 
 	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
-		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
-		kfree(filter_item);
+		__free_filter(filter_item);
 	}
-	kfree(filter_list);
+	__free_filter(filter_list);
 }
 
 static void free_filter_list_work(struct work_struct *work)
 {
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
 
-	filter_list = container_of(to_rcu_work(work), struct filter_head, rwork);
+	filter_list = container_of(to_rcu_work(work), struct event_filter, rwork);
 	free_filter_list(filter_list);
 }
 
 static void free_filter_list_tasks(struct rcu_head *rhp)
 {
-	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
+	struct event_filter *filter = container_of(rhp, struct event_filter, rcu);
 
-	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
-	queue_rcu_work(system_dfl_wq, &filter_list->rwork);
+	INIT_RCU_WORK(&filter->rwork, free_filter_list_work);
+	queue_rcu_work(system_dfl_wq, &filter->rwork);
 }
 
 /*
@@ -1440,43 +1421,25 @@ static void free_filter_list_tasks(struct rcu_head *rhp)
  * Instead of waiting for it, simply call these via the call_rcu*()
  * variants.
  */
-static void delay_free_filter(struct filter_head *head)
+static void delay_free_filter(struct event_filter *filter)
 {
-	call_rcu_tasks_trace(&head->rcu, free_filter_list_tasks);
+	if (!filter)
+		return;
+	call_rcu_tasks_trace(&filter->rcu, free_filter_list_tasks);
 }
 
-static void try_delay_free_filter(struct event_filter *filter)
+static void free_filter_init(struct event_filter *filter)
 {
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc_obj(*head);
-	if (!head)
-		goto free_now;
-
-	INIT_LIST_HEAD(&head->list);
-
-	item = kmalloc_obj(*item);
-	if (!item) {
-		kfree(head);
-		goto free_now;
-	}
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
-	delay_free_filter(head);
-	return;
+	if (!filter)
+		return;
 
- free_now:
-	/* Make sure the filter is not being used */
-	tracepoint_synchronize_unregister();
-	__free_filter(filter);
+	INIT_LIST_HEAD(&filter->list);
+	delay_free_filter(filter);
 }
 
-static inline void __free_subsystem_filter(struct trace_event_file *file)
+void free_event_filter(struct event_filter *filter)
 {
-	__free_filter(event_filter(file));
-	file->filter = NULL;
+	free_filter_init(filter);
 }
 
 static inline void event_set_filter(struct trace_event_file *file,
@@ -1495,47 +1458,33 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 					  struct event_filter *filter)
 {
 	struct trace_event_file *file;
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc_obj(*head);
-	if (!head)
-		goto free_now;
+	struct event_filter *filter_list = NULL;
+	struct event_filter *efilter;
 
-	INIT_LIST_HEAD(&head->list);
+	if (filter) {
+		filter_list = filter;
+		INIT_LIST_HEAD(&filter->list);
+	}
 
 	list_for_each_entry(file, &tr->events, list) {
 		if (file->system != dir)
 			continue;
-		item = kmalloc_obj(*item);
-		if (!item)
-			goto free_now;
-		item->filter = event_filter(file);
-		list_add_tail(&item->list, &head->list);
-		event_clear_filter(file);
-	}
-
-	item = kmalloc_obj(*item);
-	if (!item)
-		goto free_now;
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
 
-	delay_free_filter(head);
-	return;
- free_now:
-	tracepoint_synchronize_unregister();
+		efilter = event_filter(file);
+		if (!efilter)
+			continue;
 
-	if (head)
-		free_filter_list(head);
+		if (!filter_list) {
+			filter_list = efilter;
+			INIT_LIST_HEAD(&efilter->list);
+		} else {
+			list_add_tail(&efilter->list, &filter_list->list);
+		}
 
-	list_for_each_entry(file, &tr->events, list) {
-		if (file->system != dir || !file->filter)
-			continue;
-		__free_subsystem_filter(file);
+		event_clear_filter(file);
 	}
-	__free_filter(filter);
+
+	delay_free_filter(filter_list);
 }
 
 int filter_assign_type(const char *type)
@@ -2377,14 +2326,14 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 				char *filter_string)
 {
 	struct trace_event_file *file;
-	struct filter_list *filter_item;
 	struct event_filter *filter = NULL;
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
+	struct event_filter *efilter;
 	bool fail = true;
 	int ret = -ENOMEM;
 	int err;
 
-	filter_list = kmalloc_obj(*filter_list);
+	filter_list = kzalloc_obj(*filter_list);
 	if (!filter_list)
 		return -ENOMEM;
 
@@ -2413,18 +2362,16 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			fail = false;
 		}
 
-		filter_item = kzalloc_obj(*filter_item);
-		if (!filter_item)
-			goto fail_mem;
-
-		list_add_tail(&filter_item->list, &filter_list->list);
 		/*
 		 * Regardless of if this returned an error, we still
 		 * replace the filter for the call.
 		 */
-		filter_item->filter = event_filter(file);
+		efilter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
+
+		if (efilter)
+			list_add_tail(&efilter->list, &filter_list->list);
 	}
 
 	if (fail)
@@ -2623,7 +2570,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 
 		event_clear_filter(file);
 
-		try_delay_free_filter(filter);
+		free_filter_init(filter);
 
 		return 0;
 	}
@@ -2646,9 +2593,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 			filter_disable(file);
 
 		event_set_filter(file, filter);
-
-		if (tmp)
-			try_delay_free_filter(tmp);
+		free_filter_init(tmp);
 	}
 
 	return err;
@@ -2702,7 +2647,7 @@ void ftrace_profile_free_filter(struct perf_event *event)
 	struct event_filter *filter = event->filter;
 
 	event->filter = NULL;
-	__free_filter(filter);
+	free_filter_init(filter);
 }
 
 struct function_filter_data {
@@ -3145,7 +3090,7 @@ static __init int ftrace_test_event_filter(void)
 
 		mutex_unlock(&event_mutex);
 
-		__free_filter(filter);
+		free_filter_init(filter);
 
 		if (test_pred_visited) {
 			printk(KERN_INFO
-- 
2.53.0

