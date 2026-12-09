Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845741;
	b=Od80ZccHi0MElKQKJQkGyucVTWwh4QMi9LYz4eFOQGtl9uwm/V1tRcSOo6VOuRyiLP5Y
	 fXPEXQx1jJgHC/8a1U5OAbP7hXQrvAg3EFKEQa4p2oTKVEPlKxcORbordFKJKZt+o3P1W
	 lU0RjfuLVytBkmMdy9M+W9wID3djf63Qe1ECFXBoDAAcJV+za10sA1Kjq9fk+VgAoJ4sV
	 3UhgsXesnhhRitwqJuHpLG2ZePXkN6S15A0LapVbybW5ZZoB/ENL8CLkmuoZ3smmwuIVT
	 XJjUnXa/UhUM1hIsDgNURMy86ugvHpY2dDk/rnPkT9mDvcH+NgSvrUJehmhsT/4IaZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845741;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ue1hbLZd6ubIqL89HSvI8HIt3LqWhSCsCS+OXW1Bjig=;
	b=Y4u3oKNLED6l4RhbLwS+x8v/C0rGw1whuyMBb2JFMpHvMqQJyvVe8TDJMEga72U3eVm5
	 PKg1h8igylwXd0JBqb09bfvj7XKqo0TZNj19Sm7Qx+LqdcZVTMHH+70xaBkdnalS4stzB
	 tmnzmZQFlLtV62oF8dh4NSfnFczjqgbqKx0/u74UGWtQrR6f5YGr0cSE2HbsOg/4BDAIt
	 FfGEpqL+Sb0eT8moTl9okNQVCr6nMZgzIWiaumnZaFoihLQOP8Fmas1qIZCmsUk0dvGOT
	 vdLMAnWR36J3Gxxq7vdEpUi9T/VLacBMEypQ2z2sXljzo5r1LC5atpNgRkHBGrxHhqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af3eXfnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E615E606A330
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af3eXfnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DC01F00A06;
	Wed,  9 Dec 2026 19:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845740;
	bh=ue1hbLZd6ubIqL89HSvI8HIt3LqWhSCsCS+OXW1Bjig=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Af3eXfnSih9fV+g9DtSIYQjRunu2DEOvy9njXbRZ8HYJUDhmKK1uUtG7jo0tJWRzf
	 /dJ3xpYDJxl0KcVZscfSw9KYsdzxLpALM40BXz7k73xK8vb1q6PJdVfgltAjSLd55/
	 dUFl7Xut7nrayFPspq1SO5zYD8xmz6M2wV6fcmqNcJlA4ixIJ+ZAsvNH2O2b4CKWUM
	 ePR8y8yE93uNAUh9wMjfaPztZdb7VK68Eb8VTWKjERA5EIn6AX8tbWBpDlvHx4Eelr
	 C+HYeMl/HEH+fG+P82wYaZGkGUQP2ZGtaxdxWiv4zt1tCUS67prmO5Kog+KRRoKmej
	 yPVWKSPMQfIug==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D6790780043;
	Wed,  9 Dec 2026 14:48:59 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:48:59 -0500
X-ME-Sender: <xms:q7AZa1uEF-XBS3AZ4bzOYoRwnkHl4v_mcykdQNprP9VDSp7pxBMQJw>
    <xme:q7AZa5TwX3XaVDGvHMjlpIpeCse-ptrQhnQ8NEui0fvjTmTyqt8kVbJs30alXOeue
    0UHY-yQGWJnVDQnujwq8YJQDgoIhw988yMZr8XtMngRS09TkzKpxUmC>
X-ME-Proxy-Cause: dmFkZTGcBkAXzTCtGAmtrrwg2Hu+ucwcNdN84P3PFej/ImPa9DfmrTxOoNZIZ7Z4GKTQ9X
    1Jlsv0hz4N/7+NqZIq0kMFgZDJ/uDDzAdyLFTlN3KMIj/O3j8m7JgWFzSd4kKsr+zTsyxq
    cR3YBw7Ru+ERSRjFcU21ZJbTg9+p8OlOXxvI/kN0R7rYa0oibeIooK+Le8cDnIJQSxEKD1
    qdngPP208eYrzCF8cdFlJWCdepm18ctAx119biQhxCAAiEfTe3pr/ajD1S8siDYgCZUpW/
    t9vGGHNqvjWbtVKpInwWl41stbGmoQBl13anwW0L7k9leaaBgfRg6hFSSXh+yNrG3G/MhY
    WTrt3z8zcAdLgTMjTu7lHiAqkM9g3WGQUAB7RRt58vl1dJxTBfm0zsa75+mhj/a98jNSGu
    OfsmUBNd5/6FTceWqj2BBCICT4ba7PZvXawE3SJIph2qtdxbDqDq3lHwaescmya+askyrD
    79OyNufoZR/c0HXkTIDndnrDnGgqPSWM+q7AIjAkD7hAQ0Ga0qvKPTTCuXG4hNkST3NNTe
    o8O9afKm1G2iX+aQlJbjrA28YqEisVDJ5UYbwxtPlyDuzG3exU/POWXlwmH2JB1ry4nA7k
    KdH/T/3jDws6xLpW4PB5NqPGnwPecf9Iy+b5VcTntg258NyXdII8ad1n9cpA
X-ME-Proxy: <xmx:q7AZa7TMo7SKhdGclr_LSh1feXJy2ownsOuRgrY0K-Hgfp2gbOECeg>
    <xmx:q7AZa73bAHCx4WrSp0iajFoUkOaWZQucDdMFU5VXfUf9tsu1v9ebIg>
    <xmx:q7AZa3AbkoHNj3KnG3-soMMD0LHO-S0YqeUB0Ig21sjc1oVJ9NzlLw>
    <xmx:q7AZa3hsBVAQ42qFtFl9etNcFpcCy5ErOf6HFxhEjoO0pBKIYXVi2w>
    <xmx:q7AZa5ONoSgB909KwKie-CJyTnxmyvqxok8jYFgwRl3b8yGXgOK20ZF->
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A5D1FF60088; Wed,  9 Dec 2026 14:48:59 -0500 (EST)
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
X-ThreadId: ARGbHQpDctHN
Date: Wed, 09 Dec 2026 14:48:39 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261208213303.15984-2-mason@kernel.org>
In-Reply-To: <20261208213303.15984-1-mason@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org>
Subject: [PATCH v3 1/2] fprobe: Use unique IDs to tell fprobes apart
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

The fix used here is to store an ID instead of the pointer. Each
registration gets a new one.

fprobe_return() can find an earlier tracer's timestamp where it expects an
ID. To tell them apart, IDs are stored with the top bit set.

If an fprobe is registered again while the traced function sleeps, it no
longer sees that function return.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/fprobe.h |   4 ++
 kernel/trace/fprobe.c  | 116 +++++++++++++++++------------------------
 2 files changed, 51 insertions(+), 69 deletions(-)

diff --git a/include/linux/fprobe.h b/include/linux/fprobe.h
index be1b38c981d4d..25105a04f40ee 100644
--- a/include/linux/fprobe.h
+++ b/include/linux/fprobe.h
@@ -38,6 +38,7 @@ struct fprobe_hlist_node {
  * @hlist: The hlist node for existence checking hash table.
  * @rcu: rcu_head for RCU deferred release.
  * @fp: The fprobe which owns this fprobe_hlist.
+ * @id: The ID of @fp.
  * @size: The size of @array.
  * @array: The fprobe_hlist_node for each address to probe.
  */
@@ -45,6 +46,7 @@ struct fprobe_hlist {
 	struct hlist_node		hlist;
 	struct rcu_head			rcu;
 	struct fprobe			*fp;
+	u64				id;
 	int				size;
 	struct fprobe_hlist_node	array[] __counted_by(size);
 };
@@ -57,6 +59,7 @@ struct fprobe_hlist {
  * @entry_data_size: The private data storage size.
  * @entry_handler: The callback function for function entry.
  * @exit_handler: The callback function for function exit.
+ * @id: The unique ID of this registration.
  * @hlist_array: The fprobe_hlist for fprobe search from IP hash table.
  */
 struct fprobe {
@@ -67,6 +70,7 @@ struct fprobe {
 	fprobe_entry_cb entry_handler;
 	fprobe_exit_cb  exit_handler;
 
+	u64			id;
 	struct fprobe_hlist	*hlist_array;
 };
 
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 47d565a1e2c56..7b34a0fc8e6c1 100644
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
+ *   exists. The key is the address or the ID of fprobe instance.
  * fprobe_ip_table: hold 'fprobe_hlist::array[*]' for searching the fprobe
  *   instance related to the function address. The key is the ftrace IP
  *   address.
@@ -124,18 +122,38 @@ static bool fprobe_registered(struct fprobe *fp)
 }
 NOKPROBE_SYMBOL(fprobe_registered);
 
+/* Find the registered fprobe with this ID, see add_fprobe_hash() */
+static struct fprobe *find_fprobe(u64 id)
+{
+	struct hlist_head *head;
+	struct fprobe_hlist *fph;
+
+	head = &fprobe_table[id & (FPROBE_TABLE_SIZE - 1)];
+	hlist_for_each_entry_rcu(fph, head, hlist) {
+		if (fph->id == id)
+			return READ_ONCE(fph->fp);
+	}
+	return NULL;
+}
+NOKPROBE_SYMBOL(find_fprobe);
+
 static int add_fprobe_hash(struct fprobe *fp)
 {
+	static u64 next_id;
 	struct fprobe_hlist *fph = fp->hlist_array;
-	struct hlist_head *head;
+	unsigned int bucket = hash_ptr(fp, FPROBE_HASH_BITS);
 
 	lockdep_assert_held(&fprobe_mutex);
 
 	if (WARN_ON_ONCE(!fph))
 		return -EINVAL;
 
-	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
-	hlist_add_head_rcu(&fp->hlist_array->hlist, head);
+	/* The low bits of an ID are its bucket in fprobe_table */
+	fp->id = next_id | bucket;
+	fph->id = fp->id;
+	next_id += FPROBE_TABLE_SIZE;
+
+	hlist_add_head_rcu(&fph->hlist, &fprobe_table[bucket]);
 	return 0;
 }
 
@@ -151,85 +169,44 @@ static int del_fprobe_hash(struct fprobe *fp)
 	if (!fprobe_registered(fp))
 		return -ENOENT;
 
-	fph->fp = NULL;
+	WRITE_ONCE(fph->fp, NULL);
 	hlist_del_rcu(&fph->hlist);
 	return 0;
 }
 
-#ifdef ARCH_DEFINE_ENCODE_FPROBE_HEADER
-
-/* The arch should encode fprobe_header info into one unsigned long */
-#define FPROBE_HEADER_SIZE_IN_LONG	1
-
-static inline bool write_fprobe_header(unsigned long *stack,
-					struct fprobe *fp, unsigned int size_words)
-{
-	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD ||
-			 !arch_fprobe_header_encodable(fp)))
-		return false;
-
-	*stack = arch_encode_fprobe_header(fp, size_words);
-	return true;
-}
-
-static inline void read_fprobe_header(unsigned long *stack,
-					struct fprobe **fp, unsigned int *size_words)
-{
-	if (!*stack) {
-		*fp = NULL;
-		*size_words = 0;
-		return;
-	}
-	*fp = arch_decode_fprobe_header_fp(*stack);
-	*size_words = arch_decode_fprobe_header_size(*stack);
-}
-
-#else
-
-/* Generic fprobe_header */
-struct __fprobe_header {
-	struct fprobe *fp;
-	unsigned long size_words;
-};
-
-#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(struct __fprobe_header))
+/*
+ * An fprobe's header on the shadow stack has its ID and the size of its data.
+ * The top bit tells it from the times that other tracers leave there.
+ */
+#define FPROBE_HEADER_FLAG		BIT_ULL(63)
+#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
 
 static inline bool write_fprobe_header(unsigned long *stack,
 					struct fprobe *fp, unsigned int size_words)
 {
-	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
-
 	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
 		return false;
 
-	fph->fp = fp;
-	fph->size_words = size_words;
+	*(u64 *)stack = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
 	return true;
 }
 
-static inline void read_fprobe_header(unsigned long *stack,
-					struct fprobe **fp, unsigned int *size_words)
+static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
+				      unsigned int *size_words)
 {
-	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
+	u64 header = *(u64 *)stack;
 
-	if (!*stack) {
-		*fp = NULL;
-		*size_words = 0;
-		return;
-	}
-
-	*fp = fph->fp;
-	*size_words = fph->size_words;
+	*id = (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
+	*size_words = header & MAX_FPROBE_DATA_SIZE_WORD;
+	return header & FPROBE_HEADER_FLAG;
 }
 
-#endif
-
 /*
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
@@ -651,8 +628,8 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
 	}
 
 	/* Terminate the list, fgraph_reserve_data() does not clear it. */
-	if (used && used < reserved_words)
-		fgraph_data[used] = 0;
+	if (used && used + FPROBE_HEADER_SIZE_IN_LONG <= reserved_words)
+		*(u64 *)&fgraph_data[used] = 0;
 
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
@@ -668,6 +645,7 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 	struct fprobe *fp;
 	int size, curr;
 	int size_words;
+	u64 id;
 
 	if (!rcu_is_watching())
 		return;
@@ -681,12 +659,12 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 	guard(rcu_sched_notrace)();
 
 	curr = 0;
-	while (size_words > curr) {
-		read_fprobe_header(&fgraph_data[curr], &fp, &size);
-		if (!fp)
+	while (curr + FPROBE_HEADER_SIZE_IN_LONG <= size_words) {
+		if (!read_fprobe_header(&fgraph_data[curr], &id, &size))
 			break;
 		curr += FPROBE_HEADER_SIZE_IN_LONG;
-		if (fprobe_registered(fp) && !fprobe_disabled(fp)) {
+		fp = find_fprobe(id);
+		if (fp && !fprobe_disabled(fp)) {
 			if (WARN_ON_ONCE(curr + size > size_words))
 				break;
 			fp->exit_handler(fp, trace->func, ret_ip, fregs,

