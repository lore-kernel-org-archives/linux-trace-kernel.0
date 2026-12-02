Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236517;
	b=YyC27p0xOh1uf8Ag/azbXqHAxx4gCLTtf8hGLDfeciL1hYW0RCUAxIFTI711cgqWG8r+
	 YMrgKQgVMRD7s1yXEMFLjs2S84Yccj4fWEvlUWu1TLZEs39YJqptl+dSUsLlBrK9KbK/z
	 xGd3n9HRGK95kzKbU6459TTU2ezUy5ISRANQ2S+kQqIkf+OXb72unAaYj7GgcSg6vSHzo
	 UKEUJTJZ7wBXZIeYv5dPxC4H2zA9J0yQ5FaRcPITEfwANzI/lVkxT+eOnoTrHF4mchIi9
	 TAyVIef5q2wAaxq/azzTNYbEqBaQ+ENC9DlpP+2rxxvB4V6/c0zVvNCtFMmTllA4Dfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236517;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Y80bcIw0BuVfu/BvVZPu1bKlZFpxyjk3F7oTRhh9OQY=;
	b=OZE5+F+wGg/D3yPYCiawzwON2GCZfz9eP/9hVk4YsmZ4mJK97mGpXKaWNi0tZ6CLJ8fs
	 9rGqOrLhrJw3Q06BsVRKR4DaDie5ACDzQFgltLw8TBWD++m3wzTL47S0x/wg+Rf0L17dn
	 E0cf6twopXhTmu13qfMZFUe/896bv2oQPhYCQ+leb3WdNy0Vqv0gZGdQOnLKrIpy6HCH5
	 khoMsUlLrEMiotpzS0E9116IvPA94U8Y0ntShNV+kiG4x9NH3N5vAR4CmrfIZVlYo0fK9
	 ETBJqwc8PcVOSmmipP6CDAtDLdmkcd3wodK1vjyxrL8CMGh24ugPd55y6HrDbJSCIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=p9e8QXFW;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D95E606A6A2;
	Wed,  2 Dec 2026 18:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D95E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=p9e8QXFW
Received: from omf08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 858F2140461;
	Wed,  2 Dec 2026 18:35:13 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf08.hostedemail.com (Postfix) with ESMTPA id CEB3E20027;
	Wed,  2 Dec 2026 18:35:11 +0000 (UTC)
Date: Wed, 2 Dec 2026 13:35:10 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] tracing: Fix deadlock and UAF when rmdir races with
 backup autoremove
Message-ID: <20261202133510.4005dcf9@gandalf.local.home>
In-Reply-To: <179622394255.9100.293386091590852963.stgit@mhiramat.c.googlers.com>
References: <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
	<179622394255.9100.293386091590852963.stgit@mhiramat.c.googlers.com>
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: CEB3E20027
X-Stat-Signature: 4g546ycf4j9kddihisqeeytqqgemqm98
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX197Qd5fgYuY514ia/aLnYQQ/QaIg24yhug=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Y80bcIw0BuVfu/BvVZPu1bKlZFpxyjk3F7oTRhh9OQY=; b=p9e8QXFWUHIWCOfvgjFa0kzI2vPQ/tNVk73kn/oDOhRWLyqthzYkyz/h31tB3jqFlXA/sqmJLqV8yewv6W1mtjbBZV3dy8LpxfPSr8qVT2hccWn0LaQ6pYx7gYAmSxUnqDmSt2CcY6b2+8M+8rXz1x08Kl3IuVIzVcKZZCYFfNI=
X-HE-Tag: 1796236511-724434
X-HE-Meta: U2FsdGVkX1/qTUzM8nZbILtkwSHqmEKNQmgZawZv+iJ2lC8vlxj31wqwvzVCO5nR/VgL72oEIWjsfpst8PFGP8RaHkElG7+nUiR4pM59FT26GxZZQzVSYC9PIzvkpVtTmN8TP1qzZkDzKqIbx0gJIYvpilNmQ5LHEDtFkujpfkJeyObtVlkVnjnxqnHgyQJ23MZ3LHGMa7UM2bTvLveb3axJruqNpk6cNsD0psUwN8GtnL4HAxDrH5aniyIjynxE6/D60gcbnczjP0MddmiOeRcZgaZUuCk4FAWRih1KzgniMoI+l7ulezdxx7g9r9ahTJuyxcQK7vMXvw0WFg4ieLBNET+KX5vK

On Thu,  3 Dec 2026 00:05:42 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
> Cc: stable@vger.kernel.org
> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> ---
>  kernel/trace/trace.c |   78 +++++++++++++++++++++++++++++++++-----------------
>  1 file changed, 51 insertions(+), 27 deletions(-)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 5914b970b34e..f4aa6c06ee8a 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -574,11 +574,14 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
>  	tr->ring_buffer_expanded = true;
>  }
>  
> +static int __trace_array_destroy(struct trace_array *this_tr,
> +				 bool from_autoremove);
> +
>  static void trace_array_autoremove(struct work_struct *work)
>  {
>  	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
>  
> -	trace_array_destroy(tr);
> +	__trace_array_destroy(tr, true);
>  }
>  
>  static struct workqueue_struct *autoremove_wq;
> @@ -593,16 +596,6 @@ static void trace_array_kick_autoremove(struct trace_array *tr)
>  	}
>  }
>  
> -static void trace_array_cancel_autoremove(struct trace_array *tr)
> -{
> -	/*
> -	 * Since this can be called inside trace_array_autoremove(),
> -	 * it has to avoid deadlock of the workqueue.
> -	 */
> -	if (work_pending(&tr->autoremove_work))
> -		cancel_work_sync(&tr->autoremove_work);
> -}
> -
>  static void trace_array_init_autoremove(struct trace_array *tr)
>  {
>  	INIT_WORK(&tr->autoremove_work, trace_array_autoremove);
> @@ -8942,7 +8935,6 @@ static int __remove_instance(struct trace_array *tr)
>  			set_tracer_flag(tr, 1ULL << i, 0);
>  	}
>  
> -	trace_array_cancel_autoremove(tr);
>  	tracing_set_nop(tr);
>  	clear_ftrace_function_probes(tr);
>  	event_trace_del_tracer(tr);
> @@ -8972,39 +8964,71 @@ static int __remove_instance(struct trace_array *tr)
>  	return 0;
>  }
>  
> -int trace_array_destroy(struct trace_array *this_tr)
> +static int __trace_array_destroy(struct trace_array *this_tr,
> +				 bool from_autoremove)

Nit, but do not do the line break here. Without it, it's only 84
characters. We live in the 21st century now and we can have lines up to 100
characters.


>  {
>  	struct trace_array *tr;
> +	bool wait_autoremove = false;
> +	int ret = -ENODEV;
>  
>  	if (!this_tr)
>  		return -EINVAL;
>  
> -	guard(mutex)(&event_mutex);
> -	guard(mutex)(&trace_types_lock);
> -
> +	scoped_guard(mutex, &event_mutex) {
> +		scoped_guard(mutex, &trace_types_lock) {

If you have two locks with the same scope, please only use one scoped_guard().

	scoped_guard(mutex, &event_mutex) {
		guard(mutex)(&trace_types_lock);

It does the same thing without the extra indentation.


> +			/* Making sure trace array exists before destroying it. */
> +			list_for_each_entry(tr, &ftrace_trace_arrays, list) {
> +				if (tr != this_tr)
> +					continue;
> +				if (!from_autoremove && tr->autoremove_queued)
> +					wait_autoremove = true;
> +				else
> +					ret = __remove_instance(tr);
> +				break;
> +			}
> +		}
> +	}
>  
> -	/* Making sure trace array exists before destroying it. */
> -	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
> -		if (tr == this_tr)
> -			return __remove_instance(tr);
> +	if (wait_autoremove) {
> +		/*
> +		 * Wait outside event_mutex and trace_types_lock for
> +		 * trace_array_autoremove() to finish destroying this instance.
> +		 */
> +		flush_workqueue(autoremove_wq);
>  	}
>  
> -	return -ENODEV;
> +	return ret;
> +}
> +
> +int trace_array_destroy(struct trace_array *this_tr)
> +{
> +	return __trace_array_destroy(this_tr, false);
>  }
>  EXPORT_SYMBOL_GPL(trace_array_destroy);
>  
>  static int instance_rmdir(const char *name)
>  {
>  	struct trace_array *tr;
> +	bool wait_autoremove = false;
> +	int ret = -ENODEV;
>  
> -	guard(mutex)(&event_mutex);
> -	guard(mutex)(&trace_types_lock);
> +	scoped_guard(mutex, &event_mutex) {
> +		scoped_guard(mutex, &trace_types_lock) {

Same here.


> +			tr = trace_array_find(name);
> +			if (!tr)
> +				return -ENODEV;
>  
> -	tr = trace_array_find(name);
> -	if (!tr)
> -		return -ENODEV;
> +			if (tr->autoremove_queued)
> +				wait_autoremove = true;
> +			else
> +				ret = __remove_instance(tr);
> +		}
> +	}
>  
> -	return __remove_instance(tr);
> +	if (wait_autoremove)
> +		flush_workqueue(autoremove_wq);
> +
> +	return ret;
>  }
>  
>  static __init void create_trace_instances(struct dentry *d_tracer)

Actually, instead of duplicating the logic, consolidate it to something
like this. Not tested nor compiled, but I created this on top of this
patch, so you can fold it into this commit.

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 842efb5efd22..35ee03a97617 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -574,14 +574,14 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
 	tr->ring_buffer_expanded = true;
 }
 
-static int __trace_array_destroy(struct trace_array *this_tr,
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
 				 bool from_autoremove);
 
 static void trace_array_autoremove(struct work_struct *work)
 {
 	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
 
-	__trace_array_destroy(tr, true);
+	__trace_array_destroy(tr, NULL, true);
 }
 
 static struct workqueue_struct *autoremove_wq;
@@ -8946,71 +8946,63 @@ static int __remove_instance(struct trace_array *tr)
 	return 0;
 }
 
-static int __trace_array_destroy(struct trace_array *this_tr,
-				 bool from_autoremove)
+static int try_remove_instance(struct trace_array *this_tr, const char *name,
+			       bool from_autoremove)
 {
 	struct trace_array *tr;
-	bool wait_autoremove = false;
-	int ret = -ENODEV;
 
-	if (!this_tr)
-		return -EINVAL;
+	/* Making sure trace array exists before destroying it. */
+	guard(mutex)(&event_mutex);
+	guard(mutex)(&trace_types_lock);
 
-	scoped_guard(mutex, &event_mutex) {
-		scoped_guard(mutex, &trace_types_lock) {
-			/* Making sure trace array exists before destroying it. */
-			list_for_each_entry(tr, &ftrace_trace_arrays, list) {
-				if (tr != this_tr)
-					continue;
-				if (!from_autoremove && tr->autoremove_queued)
-					wait_autoremove = true;
-				else
-					ret = __remove_instance(tr);
+	if (name) {
+		tr = trace_array_find(name);
+		if (!tr)
+			return -ENODEV;
+	} else {
+
+		list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+			if (tr == this_tr)
 				break;
-			}
 		}
+		if (tr != this_tr)
+			return -ENODEV;
 	}
 
-	if (wait_autoremove) {
-		/*
-		 * Wait outside event_mutex and trace_types_lock for
-		 * trace_array_autoremove() to finish destroying this instance.
-		 */
-		flush_workqueue(autoremove_wq);
-	}
+	if (!tr->autoremove_queued || from_autoremove)
+		return __remove_instance(tr);
 
-	return ret;
+	/* Return positive to flush autoremove work queue */
+	return 1;
+}
+
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove)
+{
+	struct trace_array *tr;
+	int ret;
+
+	if (!this_tr && !name)
+		return -EINVAL;
+
+	ret = try_remove_instance(this_tr, name, from_autoremove);
+	if (ret <= 0)
+		return ret;
+
+	flush_workqueue(autoremove_wq);
+
+	return 0;
 }
 
 int trace_array_destroy(struct trace_array *this_tr)
 {
-	return __trace_array_destroy(this_tr, false);
+	return __trace_array_destroy(this_tr, NULL, false);
 }
 EXPORT_SYMBOL_GPL(trace_array_destroy);
 
 static int instance_rmdir(const char *name)
 {
-	struct trace_array *tr;
-	bool wait_autoremove = false;
-	int ret = -ENODEV;
-
-	scoped_guard(mutex, &event_mutex) {
-		scoped_guard(mutex, &trace_types_lock) {
-			tr = trace_array_find(name);
-			if (!tr)
-				return -ENODEV;
-
-			if (tr->autoremove_queued)
-				wait_autoremove = true;
-			else
-				ret = __remove_instance(tr);
-		}
-	}
-
-	if (wait_autoremove)
-		flush_workqueue(autoremove_wq);
-
-	return ret;
+	return __trace_array_destroy(NULL, name, false);
 }
 
 static __init void create_trace_instances(struct dentry *d_tracer)
