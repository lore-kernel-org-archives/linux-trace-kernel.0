Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472877;
	b=Z7KYsDqZGSGLoAR1bcCyl4S/GfFJsYJ3ZNmYmbxyZCzdCKW3AxCWcJY3xZfkJluwttEZ
	 K3PgAgUc+1w+6Iu3YitePVMm9PGDkmPgVghSkrXT9Yh454Yiwqs6zUQH30xCQpMGCBl5k
	 Ukle8bKOiFzBP2PhhWxmdE34hdKWzqEuS2fzomIkExnWsgPSSd9DJ2M4wr6BR9IEPbBZ4
	 PriXOA4ddhT7ML8HEoc48lNIeOz7Rvzrvf70q+xhPjU1TrPGsONWLXUySN7X7sqoAUVTl
	 dG2ASEy/jMetyabqwsBWesCT9Syuck6QMnvnn5rqVhNlHngl3BeW6812yQLDOc/KpdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yw1Nl4Bj0/1oFvybn2LKt9ZAmJHT0p7B+Pxp00vPgU4=;
	b=qNsFnY1x+q7rV+CAWGDavTBLSd+2bjA6FCXghMsZK8ptZTybUpP0qlBPCJSzo6MfuLwm
	 HibaxBMntU7dyELxgnpkXFEm5MQtJRpLJTxNpZ6BsjRg8SLvosjBZRT2w1HcaB3rMRAco
	 wlmm4cuhDmmhZtlK/oQRnhuig8EH8XlMSADJ4BVzRnlJo6xFVUgmBaJiWvwD/9G5pXHlB
	 hKlstmTYpsBUKDwcd+G3v0TMnFAB7kJFv7ITzhHrd0iq6yXZD45Bqo2UP/BrSO3HkT04l
	 NzuLiRQpK5WzocKQbFGDgspCv2n2Iaj5Msoqi5wFRCQ9nakuAQfhAgwaQ//73qOPS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDlVRooT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E235606A320;
	Thu, 17 Dec 2026 02:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDlVRooT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E571F01565;
	Thu, 17 Dec 2026 02:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472876;
	bh=Yw1Nl4Bj0/1oFvybn2LKt9ZAmJHT0p7B+Pxp00vPgU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nDlVRooTwq8Peyeepga/6aOeTdvJ+YneHYZjFeWB+epUePgH22evr58UU9usgRYSi
	 AGyEbwmdNbTG2PB4wmUn28qOcPosYMQviSzvol6l9yEMziVWn3SkaMwCkv08/H23yH
	 ZMI3bW3o1UZCNoH4MMmkiw8R16B6HxeuH6EH+jf0rlP7q0d/adV6e2hh/RQioUGvML
	 hsMa4ccRNukW6ssUsTCy6bkXNXJkMJZkE2doHUh5npAPNjo1Z8xEr14JSCh1JnKFjh
	 VKAntcmeKyCVsEiLn7VpPiV/qg8uGu7S2R1kMCaoDpWN8Wr2ZXNyIXBiO6MtNmHrkG
	 9QXn/vn/wa8Ew==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v5 5/6] tracing/hist: Do not call event_trigger_unregister() on hist_trigger_enable() failure
Date: Thu, 17 Dec 2026 11:01:13 +0900
Message-ID: <20261217011654.75655-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261217011654.75655-1-mhiramat@kernel.org>
References: <20261217011654.75655-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Commit 92383cef6679 ("tracing: Undo the registration when enabling the
histogram trigger fails") made event_hist_trigger_parse() call
event_trigger_unregister() when hist_trigger_enable() fails, which in
turn calls trace_event_trigger_enable_disable(file, 0) to compensate for
the tm_ref and sm_ref leaks on registration failure.

Now that trace_event_trigger_enable_disable() rolls back file->tm_ref
and file->sm_ref itself on failure, calling event_trigger_unregister()
from event_hist_trigger_parse() double-decrements and underflows both
refcounts and can trigger an unmatched trace_buffered_event_disable().
In addition, hist_trigger_enable() currently masks the real registration
error with -1 (-EPERM).

Unlink the trigger and update the cond flag directly in
hist_trigger_enable() on failure, propagate the real error code, and
release filter buffering and trigger_data at out_unreg instead of calling
event_trigger_unregister().

Fixes: 92383cef6679 ("tracing: Undo the registration when enabling the histogram trigger fails")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Split trace_events_hist.c changes out of v3 [4/4] into a separate
   patch.
 - Keep `goto out_unreg;` in event_hist_trigger_parse() and place the
   cleanup there.
 - Refine the commit description.

 kernel/trace/trace_events_hist.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..3c018d4cdcfc 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6704,18 +6704,17 @@ static int hist_register_trigger(char *glob,
 static int hist_trigger_enable(struct event_trigger_data *data,
 			       struct trace_event_file *file)
 {
-	int ret = 0;
+	int ret;
 
 	list_add_tail_rcu(&data->list, &file->triggers);
 
 	update_cond_flag(file);
 
-	/*
-	 * On failure the caller undoes the registration, and
-	 * hist_unregister_trigger() can only find the trigger here.
-	 */
-	if (trace_event_trigger_enable_disable(file, 1) < 0)
-		ret--;
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		list_del_rcu(&data->list);
+		update_cond_flag(file);
+	}
 
 	return ret;
 }
@@ -7004,8 +7003,11 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 
 	return ret;
  out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
+	hist_data = trigger_data->private_data;
+	if (hist_data->enable_timestamps)
+		tracing_set_filter_buffering(file->tr, false);
+	if (trigger_data->cmd_ops->free)
+		trigger_data->cmd_ops->free(trigger_data);
 	goto out;
  out_free:
 	remove_hist_vars(hist_data);
-- 
2.43.0

