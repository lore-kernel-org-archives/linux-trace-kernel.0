Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651237;
	b=FQxj5z341DNg90NEE18WGopKb/ahSmwQ+IU8CFyKJIm0Dgz7Mw0CjOMV1QFzXEZa3XI6
	 2L2gBOSG9PxgoI4r3/pkYoELAbavM0roaghN1bXh+JXOpy9j/z986IaJHNEpyshCGaXgs
	 6DrPOvR749I/3AyPfAeWV9oDe57xuvjQv8sWT1R5Xo5AwB6Hh5vV1TRktXR4n4x8mTRI+
	 Sd4/jj7GQWnB4L6RFD0GGeDp8VrBbL6Qpuyi44FwGlV2/16ldYV0YGRPYSNX2/eWjOk/V
	 nIU194+97JQQ44An3JOaUOgJg3xE0jdyi5if9oeiXOLd7EfLBw0WrSK9HFB7GvdunTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651237;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=nlKXsvJkzo1z4u+ZCLMU5p9Edcs8WbOIOKeO8Fqf9ew=;
	b=sjzRbNA8iZDGNPzpjDC8UrXfhwaywWJCjdDG2YLMMWVzzmkX7df4LmwybJk30sw+q9Aw
	 njUsRB0Vz5aKj9jsFsVd0kJphR+JubWVlC2h5vvia3uT08rbnyE/I9ZV5YTI5kcfSqAUj
	 KykfdoBwwpCFjVnxRSMyc5itOQx1KZ2BxFhrEk5MHNw7DCoyS0LmaBSjKQPHWGQkvExRi
	 it6KCp71qtxYMJc6Hnlvyc0J1j2K8m9WIa83wa5AzKLRGSHeDyidSCAIDiM5NSDLE/UAN
	 6Tk2CTUzruJpQFbxIvpsq+e72T3SqcXzpUKSUSnWbS9hed+8jPFK6v5VPACC+/bQDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNUJW692;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6068606A324
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNUJW692
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8141F0093B;
	Mon,  7 Dec 2026 13:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651237;
	bh=nlKXsvJkzo1z4u+ZCLMU5p9Edcs8WbOIOKeO8Fqf9ew=;
	h=Date:From:To:Cc:Subject;
	b=LNUJW692OJJnFJ8HRf+62NKmYAgMOQPoWJ19O+JwonDdCB7pdcO0L1R1FNjJOH46w
	 FwsHSvljU3m3+sN8fdaZymVFS2SmDqEYUEeGBPWcHVMdjMskshatknQ0o4hPJOQ75/
	 KpuJecyFbvnAhgP4eNmffgvzH3IwJVr/5xx4PdVstKDS9sKW7l0L4znbeAIQlKvyUd
	 VE4Z4VXiytq9xoIRDocRzK04eOk34eYvYMH3YIFfcKf4XV+NRBhf0cgasRVW9mcGSt
	 vzo9JVGcWzwyScXjD0TWdxP+fbpDD94rxNkls81hkcHK24gdUOOr0UQwqpB8AxHAj6
	 O4PacCh24IdQQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 06B35780068;
	Mon,  7 Dec 2026 08:47:17 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 08:47:17 -0500
X-ME-Sender: <xms:5LgWa6KQ859j27f5mI2NWquBF39uIzOvf7HE6jUdWZU3w8jh7CL5uQ>
    <xme:5LgWa8_0jJtYafFQFm9LNahAcyeypM3Qpik8u4ec64pmq-8FpT0l3DlsmuOeURxL1
    ks9qc54d3x1mGf5RSJ2YZxUChM4y2W4xvAcq8Bn21oajYr9Mqn1Clo>
X-ME-Proxy-Cause: dmFkZTFmaN84CHcKSS/e2eXSiJJR0c7KBrW+7YIC1CSBDL1de6JpkACWtZ7buSUn+YZ507
    bei2Y7jnbVOWpU7IOU9ZMdnLhcJHg3CMtld81HtzGuPe50XEijdAXwkrc6oldn5d8VtIdx
    xcvG2F9kiOzR8eSTsk+XmvsVy4npRlC4PmIHOhyuMNQawpRgzjawNr7JWcsttBiWVxOUQH
    AcNdoh3oyXUbqqImBx4Mo4x6I/tW5FDA1FN6TAKWPn9pcRZY53HvmNCOdSZrD90AmcgUnN
    YeMjcnlL73ycjpmueWmaZmFQkiuptaRBKQS03kwksQ7rSgi56LJHYdvpLVfpTkLjEBcMNG
    vDfRAS8vvd2gGMSSKpQqBOd28EUqSznrUE7w1Y/S16F2UjQvLAFQuk85KMmobkofv6KkQG
    2+F+fs0tyl0IphIkEGaJNpiKj3Ferp6Cb1IIuIdastZW/o8LXUyZ84lpEfrrbVnBe923OX
    5vupFsjafSNgqkL9v8a3DcyYSy2hhtakYkD5yYfyRhd4pT7+0JUrTpLHMH4xoXxtgzQry6
    Al0XTM+3+Iq/xLsssO7jcffpSB5EIxSl45nUrF3fWRVgb9Oj3ErRXKoTPe55xesQ23nYFa
    4Eaal/gyiCCgnCg6ACKQL/KyczK9WSndbBVNuaDp4wSTv9AukgyjXUjYLQ0w
X-ME-Proxy: <xmx:5LgWaxN9nApLHxCKLQWZSQT0r5GqZsa69-SX4Bq9JhSc4Mr814RtWA>
    <xmx:5LgWazBO7XIZRDM0Ygk6IBQ4XbwS7PIou0MqsynrzAhDdOPR1rMUtA>
    <xmx:5LgWa2coFmtx4ai8oGJKSdhBSnRGazazb7ALtIwx5zAODWoPeQyQ4A>
    <xmx:5LgWa6PbmIadzrYBBLuh9j85jvj-4Vvmo-xEsAg7ieYHsRsMY3klcQ>
    <xmx:5bgWa-KE7KAjdk-pxsohlDKfuLH-w7X9vvPtPIxdCSLhQ0S4d5hGtkJ5>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id AAF73F60088; Mon,  7 Dec 2026 08:47:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AdjxucATSelw
Date: Mon, 07 Dec 2026 08:46:56 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261207012423.15984-1-mason@kernel.org>
Subject: [PATCH] fprobe: Use unique IDs to tell fprobes apart
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

fprobe_return() can call the wrong fprobe's exit_handler, or a NULL
pointer, if an fprobe is unregistered while the traced function sleeps.

fprobe_fgraph_entry() stores a pointer to the fprobe on the shadow stack.
If that fprobe is freed and a new one reuses the memory, fprobe_return()
can't tell them apart:

    traced function             tracefs
    ===============             =======
    fprobe_fgraph_entry()
      write_fprobe_header(old)
    schedule()
                                unregister_fprobe(old)
                                register_fprobe(new)  /* same memory */
    fprobe_return()             /* other fprobes still need it */
      fprobe_registered(old)    /* true, finds new */
      new->exit_handler()       /* NULL if new is entry-only */

The fix used here is to store a unique ID instead of the pointer.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc5.  These commands crash the
kernel without it:

  cd /sys/kernel/tracing
  echo 'f:keep hrtimer_nanosleep%return' >>dynamic_events
  echo 'f:old hrtimer_nanosleep%return ret=$retval' >>dynamic_events
  echo 1 >events/fprobes/enable
  sleep 5 &
  sleep 1
  echo 0 >events/fprobes/old/enable
  echo '-:old' >>dynamic_events
  echo 'f:new vfs_fallocate offset=$arg3' >>dynamic_events
  echo 1 >events/fprobes/new/enable
  wait

The ftrace selftests give the same results as before.  Nothing uses
asm/fprobe.h any more, and it can go in a later cleanup.

 include/linux/fprobe.h |  2 +
 kernel/trace/fprobe.c  | 85 ++++++++++++++++++++++--------------------
 2 files changed, 46 insertions(+), 41 deletions(-)

diff --git a/include/linux/fprobe.h b/include/linux/fprobe.h
index be1b38c981d4d..7cecca1a12f76 100644
--- a/include/linux/fprobe.h
+++ b/include/linux/fprobe.h
@@ -58,6 +58,7 @@ struct fprobe_hlist {
  * @entry_handler: The callback function for function entry.
  * @exit_handler: The callback function for function exit.
  * @hlist_array: The fprobe_hlist for fprobe search from IP hash table.
+ * @id: The unique ID. This must be 0 before the first registration.
  */
 struct fprobe {
 	unsigned long		nmissed;
@@ -68,6 +69,7 @@ struct fprobe {
 	fprobe_exit_cb  exit_handler;
 
 	struct fprobe_hlist	*hlist_array;
+	unsigned long		id;
 };
 
 /* This fprobe is soft-disabled. */
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 47d565a1e2c56..21c1c049adcde 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -15,8 +15,6 @@
 #include <linux/slab.h>
 #include <linux/sort.h>
 
-#include <asm/fprobe.h>
-
 #include "trace.h"
 
 #define FPROBE_IP_HASH_BITS 8
@@ -29,7 +27,7 @@
 
 /*
  * fprobe_table: hold 'fprobe_hlist::hlist' for checking the fprobe still
- *   exists. The key is the address of fprobe instance.
+ *   exists. The key is the ID of fprobe instance.
  * fprobe_ip_table: hold 'fprobe_hlist::array[*]' for searching the fprobe
  *   instance related to the function address. The key is the ftrace IP
  *   address.
@@ -108,21 +106,29 @@ static void __delete_fprobe_node(struct fprobe_hlist_node *node)
 	}
 }
 
-/* Check existence of the fprobe */
-static bool fprobe_registered(struct fprobe *fp)
+/* Find the registered fprobe with this ID */
+static struct fprobe *find_fprobe(unsigned long id)
 {
 	struct hlist_head *head;
 	struct fprobe_hlist *fph;
+	struct fprobe *fp;
 
-	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
+	head = &fprobe_table[hash_long(id, FPROBE_HASH_BITS)];
 	hlist_for_each_entry_rcu(fph, head, hlist,
 				 lockdep_is_held(&fprobe_mutex)) {
-		if (fph->fp == fp)
-			return true;
+		fp = READ_ONCE(fph->fp);
+		if (fp && fp->id == id)
+			return fp;
 	}
-	return false;
+	return NULL;
+}
+NOKPROBE_SYMBOL(find_fprobe);
+
+/* Check existence of the fprobe */
+static bool fprobe_registered(struct fprobe *fp)
+{
+	return fp && find_fprobe(fp->id) == fp;
 }
-NOKPROBE_SYMBOL(fprobe_registered);
 
 static int add_fprobe_hash(struct fprobe *fp)
 {
@@ -134,7 +140,7 @@ static int add_fprobe_hash(struct fprobe *fp)
 	if (WARN_ON_ONCE(!fph))
 		return -EINVAL;
 
-	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
+	head = &fprobe_table[hash_long(fp->id, FPROBE_HASH_BITS)];
 	hlist_add_head_rcu(&fp->hlist_array->hlist, head);
 	return 0;
 }
@@ -151,44 +157,38 @@ static int del_fprobe_hash(struct fprobe *fp)
 	if (!fprobe_registered(fp))
 		return -ENOENT;
 
-	fph->fp = NULL;
+	WRITE_ONCE(fph->fp, NULL);
 	hlist_del_rcu(&fph->hlist);
 	return 0;
 }
 
-#ifdef ARCH_DEFINE_ENCODE_FPROBE_HEADER
+#ifdef CONFIG_64BIT
 
-/* The arch should encode fprobe_header info into one unsigned long */
+/* Encode fprobe_header info into one unsigned long */
 #define FPROBE_HEADER_SIZE_IN_LONG	1
 
 static inline bool write_fprobe_header(unsigned long *stack,
 					struct fprobe *fp, unsigned int size_words)
 {
-	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD ||
-			 !arch_fprobe_header_encodable(fp)))
+	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
 		return false;
 
-	*stack = arch_encode_fprobe_header(fp, size_words);
+	*stack = (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
 	return true;
 }
 
 static inline void read_fprobe_header(unsigned long *stack,
-					struct fprobe **fp, unsigned int *size_words)
+					unsigned long *id, unsigned int *size_words)
 {
-	if (!*stack) {
-		*fp = NULL;
-		*size_words = 0;
-		return;
-	}
-	*fp = arch_decode_fprobe_header_fp(*stack);
-	*size_words = arch_decode_fprobe_header_size(*stack);
+	*id = *stack >> FPROBE_DATA_SIZE_BITS;
+	*size_words = *stack & MAX_FPROBE_DATA_SIZE_WORD;
 }
 
 #else
 
 /* Generic fprobe_header */
 struct __fprobe_header {
-	struct fprobe *fp;
+	unsigned long id;
 	unsigned long size_words;
 };
 
@@ -202,23 +202,17 @@ static inline bool write_fprobe_header(unsigned long *stack,
 	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
 		return false;
 
-	fph->fp = fp;
+	fph->id = fp->id;
 	fph->size_words = size_words;
 	return true;
 }
 
 static inline void read_fprobe_header(unsigned long *stack,
-					struct fprobe **fp, unsigned int *size_words)
+					unsigned long *id, unsigned int *size_words)
 {
 	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
 
-	if (!*stack) {
-		*fp = NULL;
-		*size_words = 0;
-		return;
-	}
-
-	*fp = fph->fp;
+	*id = fph->id;
 	*size_words = fph->size_words;
 }
 
@@ -228,8 +222,8 @@ static inline void read_fprobe_header(unsigned long *stack,
  * fprobe shadow stack management:
  * Since fprobe shares a single fgraph_ops, it needs to share the stack entry
  * among the probes on the same function exit. Note that a new probe can be
- * registered before a target function is returning, we can not use the hash
- * table to find the corresponding probes. Thus the probe address is stored on
+ * registered before a target function is returning, we can not use the IP hash
+ * table to find the corresponding probes. Thus the probe ID is stored on
  * the shadow stack with its entry data size.
  *
  */
@@ -664,7 +658,7 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 			  struct ftrace_regs *fregs)
 {
 	unsigned long *fgraph_data = NULL;
-	unsigned long ret_ip;
+	unsigned long ret_ip, id;
 	struct fprobe *fp;
 	int size, curr;
 	int size_words;
@@ -682,11 +676,12 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 
 	curr = 0;
 	while (size_words > curr) {
-		read_fprobe_header(&fgraph_data[curr], &fp, &size);
-		if (!fp)
+		read_fprobe_header(&fgraph_data[curr], &id, &size);
+		if (!id)
 			break;
 		curr += FPROBE_HEADER_SIZE_IN_LONG;
-		if (fprobe_registered(fp) && !fprobe_disabled(fp)) {
+		fp = find_fprobe(id);
+		if (fp && !fprobe_disabled(fp)) {
 			if (WARN_ON_ONCE(curr + size > size_words))
 				break;
 			fp->exit_handler(fp, trace->func, ret_ip, fregs,
@@ -903,6 +898,11 @@ static void fprobe_fail_cleanup(struct fprobe *fp)
 /* Initialize the fprobe data structure. */
 static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 {
+	/*
+	 * This sets the top bit of 64-bit headers, to tell them from timestamps
+	 * left on the shadow stack by an earlier fgraph_ops with the same index.
+	 */
+	static unsigned long next_id = (LONG_MAX >> FPROBE_DATA_SIZE_BITS) + 1;
 	struct fprobe_hlist *hlist_array;
 	unsigned long addr;
 	int size, i;
@@ -920,6 +920,9 @@ static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
 		return -ENOMEM;
 
 	fp->nmissed = 0;
+	/* Re-registering keeps the ID, for functions that have yet to return */
+	if (!fp->id)
+		fp->id = next_id++;
 
 	hlist_array->size = num;
 	fp->hlist_array = hlist_array;

base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
