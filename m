Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133534;
	b=MpHxwnuOEE3ykr8BeZIRw8b4DKCHlVZSDaoS0VVXqlRNZfrwwtfp8g2Sdp8A9zXHXYlr
	 ovTWgAvhSGNlul5kdX7uCxvVqs0ORkESmHy3Zb8rGooADnIzDfv+ml/LRnub9JcujWHtj
	 85O/vmiaxDo5vaOD3z67y1LtZi6nm7TnyRybW525K3/nrNL75GpV1dl1kTX4/n8W+0JZz
	 X2YtOTcDnTiCuVow/4Zqdl5cP97eGi3sEk5CxhclB/fvFw09sDNYBTczCqMXSD2uvjYum
	 TNZG8O53VsWoQAD/BfmnZLYI6CIauuJzxiCzRSUW1zdAcSV0xMploI4BtD3dYe0uEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133534;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=GQouFE1vPkw9YyviWZvr+x/OkitEVQDLb16Nyab4He0=;
	b=d1CmEOvtZjRxK+xGMPcrOQgdNUF41pHJ5u0+fAVxhYKSE9YF/Q2mgYtPjx8LVfxDUzsN
	 IzLzrkRbuHUOij7J6CvWsOPYrBTfEPSxH3KMgMTxfuU2WAI2nf5oh926RT+EE55BGj3Ab
	 ST/3LxiPeS9LUKxQ4i+zcTVp+NnWJVm/FFeUAlgsQro8I7+uHyVpoflhkKpdwXte7s6jw
	 fAMTBxD6e+fL7BtlqGcRz09JnaJ1IdyT1BBaDCLfoH5H539VSh3JbBvArhQpkiN0IvH1T
	 Ss4D/clYD8+esTuz7B0a7a3XCe5CctrhRWVBxNqck0ne4nsS0lYgH1WPEZgfYwkPJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=AGAEPATJ;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CB6606A31A;
	Tue,  1 Dec 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=AGAEPATJ
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 66F7540E8F;
	Tue,  1 Dec 2026 13:58:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id 7D7A21D;
	Tue,  1 Dec 2026 13:58:49 +0000 (UTC)
Date: Tue, 1 Dec 2026 08:58:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Antoine Tenart <atenart@kernel.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, vmalik@redhat.com,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: Re: [PATCH] tracing/probes: fix race between probe execution and
 event unregistering
Message-ID: <20261201085848.33796693@gandalf.local.home>
In-Reply-To: <aw6PuVUNR81ggXMP@toolbx>
References: <20261126132830.14992-1-atenart@kernel.org>
	<20261127140616.20616c68@gandalf.local.home>
	<aw6PuVUNR81ggXMP@toolbx>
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
X-Stat-Signature: hdyctrxypezxq41dpu8gydgo1jck5ts7
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 7D7A21D
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/pOsrikgCPb5nalpzFs3ncsAtSjzOPLNc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=GQouFE1vPkw9YyviWZvr+x/OkitEVQDLb16Nyab4He0=; b=AGAEPATJe/WDotLIklSOFqRVdRfwykggcaVv++1097eWWwO+5JAgvKR0/jyRlZlfsBL5Lw/qJg6ZmLRinAIT3+3XJ+ILQvDKed6Ego0Kjj6H3XG7fIEuiHlxQvW3sE4WcWsFRqSg/8Byu4c5Hl7EEpyfN4PIiiCXD8Cl4s54MzQ=
X-HE-Tag: 1796133529-940024
X-HE-Meta: U2FsdGVkX18r7NTSZgwMijSqvNxocv/jkGvwNewNbegOXLOndbQZSAfTZcN0IV+VHUYm3BknK6NX+JfmSdwkz8d9n9+99SJd0grb/xsxjjw7OhyLOx/7HfQkiOtaISbt00y4cMxT3r4r2hbKSIORfuO3WvM9/qoej6s3AcXMkePAfNgjFZEp3jm/QdbiC+Yh5c+bajSrgNnG1XrHo6sws9pbwjr5Oleatn9a0F1kwvaDADTFNzOI0KEhS8g4BAewfN1atTsq3QOK4HZsleF6iKAsf3p1I7QPgQljmc8+I0wMZ6PyuofwHAJ2/kbtEZi/9Ru1RhRnun6D91n5wdHE+n8+zDAcVvXA

On Tue, 1 Dec 2026 14:21:21 +0100
Antoine Tenart <atenart@kernel.org> wrote:

> > @@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
> >  		return -ENOENT;
> >  
> >  	list_del_rcu(&link->list);
> > -	kvfree_rcu_mightsleep(link);
> > +	call_rcu(&link->rcu, free_link_rcu);  
> 
> While this defers freeing file, this unfortunately won't work because
> this is not only about struct trace_event_file but also the pointers it
> contains and the lifetime of those objects. E.g. accessing file->filter
> will also cause UaF in trace_event_buffer_commit ->
> __event_trigger_test_discard. (I haven't looked at the other pointers,
> they might be problematic too).

Then those need to be fixed as well.

Like this (for the filter):

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index ff08474d6e79..75766b86458b 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1589,6 +1589,7 @@ struct prog_entry;
 struct event_filter {
 	struct prog_entry __rcu	*prog;
 	char			*filter_string;
+	struct rcu_head		rcu;
 };
 
 struct event_subsystem {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 588215f7252f..2a63aa27fcc8 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1370,11 +1370,26 @@ static void __free_filter(struct event_filter *filter)
 	kfree(filter);
 }
 
-void free_event_filter(struct event_filter *filter)
+static void free_filter_rcu(struct rcu_head *rcu)
 {
+	struct event_filter *filter = container_of(rcu, struct event_filter, rcu);
+
 	__free_filter(filter);
 }
 
+static void free_filter(struct event_filter *filter)
+{
+	if (!filter)
+		return;
+
+	call_rcu(&filter->rcu, free_filter_rcu);
+}
+
+void free_event_filter(struct event_filter *filter)
+{
+	free_filter(filter);
+}
+
 static inline void __remove_filter(struct trace_event_file *file)
 {
 	filter_disable(file);
@@ -1411,6 +1426,7 @@ static void free_filter_list(struct filter_head *filter_list)
 	struct filter_list *filter_item, *tmp;
 
 	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
+		/* Synchronization already happended */
 		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
 		kfree(filter_item);
@@ -2702,7 +2718,7 @@ void ftrace_profile_free_filter(struct perf_event *event)
 	struct event_filter *filter = event->filter;
 
 	event->filter = NULL;
-	__free_filter(filter);
+	free_filter(filter);
 }
 
 struct function_filter_data {
@@ -3145,7 +3161,7 @@ static __init int ftrace_test_event_filter(void)
 
 		mutex_unlock(&event_mutex);
 
-		__free_filter(filter);
+		free_filter(filter);
 
 		if (test_pred_visited) {
 			printk(KERN_INFO


Each fix should be a separate patch. In fact, the above really needs to be
added, because it looks like this is a bug elsewhere too.

I'll add this patch separately.

-- Steve
