Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676844;
	b=qprdAkkg9mpPVy8wAtDxOxGyhE2itMKFSmqXjO2FjQ1TnqpfCa4uT9dXS14mJQfOqWdD
	 iAlfDZoB6sBj1LUfd1P9APsdNa9nS2WTrVCP5PNydXKZpPDWyjZr58bNftgk3n0DRBUUR
	 3jLqI58pzj4GfyoINLYqEwK2uH2bV+Zek7XTrg4ueM7dvZ6BzqudZ/eK7EZqmcaqmJBrW
	 f7uWs8h9RxHTe/0e6bZEt5yU/BJRb0qz6n6HTlMrTVv/6ha0oFIV99ifcjS1IXVm0caIa
	 2JFKctf/+aVSpwTN1aGrdTYP3FvvaO35R80eMGGX4eRv5dHMXkf4e5AThO/WtTjZVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676844;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=fL4JOzdigCTuZBmV59H7N6ZCu1fWMHYBTmqCaeORaVQ=;
	b=wbjXIXefJjCRokuRiunbQTjztWExdRP2F8w/VT3mBKd6CqAvzfAppunowGpQ12ebACtE
	 p9KPdTQbMrT/Wb8o3BCdOs1TaQwDJ/oSQqcx9/xbKsCsC9P2FywtyqTrRcPU9Oo+bw7yq
	 5iwal2bBPX5eOLrhzr48AgAenAXAdJ6s1Q+gWSbYTakv2I4nYJjKbXEyS3iHWpBxUPR4E
	 ENobHJ61DBx0sVjxID0KRLLozreP949lttyWV6CQi4pMrPVwBuIsXGuoyuTJU/W8EgE8L
	 om7+3TQCIONKd9TFghp2ZGR15vjUWEmAnMy0Lr/V4+joCx/0hPeFSQ4pIAMmQ0uWnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ykt8lylQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F00606A31C;
	Mon,  7 Dec 2026 20:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ykt8lylQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D2E1F0093B;
	Mon,  7 Dec 2026 20:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676843;
	bh=fL4JOzdigCTuZBmV59H7N6ZCu1fWMHYBTmqCaeORaVQ=;
	h=Date:From:To:Cc:Subject;
	b=Ykt8lylQfsmLUCgDEV+D9cGq/zMrel/xk8JuAQpSAPoGisNi4iJn7ypz8q4fFnCTs
	 GJ7q6fiRz9fNeRVFFGXM+NnxqsQhqxRzQ8MIZKwQyTIqQx9tIkeLhVecal1i7Cif4A
	 /fbp9tZihEKqCyfSjJs16Hx03TNmJ6yMiLkqdTMAif3UJ0o+UuWJDBe6MbJPRIacFQ
	 kxWSRmzjXGx8uwMTuhHuh0BNS7In9ebKYoeh5k3HWCIj+tHY+woDhfqDIbB9C3polf
	 zxbE0GXRU8Xqj8slqXFRrvfpWiDZw8IIoFDryNcLOip1RDiIFISxWBIH2Op4z8TeX+
	 96S0GM7zR0vkQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 06372780043;
	Mon,  7 Dec 2026 15:54:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 15:54:03 -0500
X-ME-Sender: <xms:6hwXaxQoatPmEg2vIE_5-_wTaC89dGfDKZsUnE790cu40hwfENIXjw>
    <xme:6hwXa1ncM4os1iVh_ffOWZ2B0osSVPEkPzfqdXjy0PXhOQ1I50VtZZvBy0r1gH5wX
    qs6_-CtUYf0WC4QrPYZ_Wn_t6ddLklO1BauB-tzyL2ReAZBTWmuGqA>
X-ME-Proxy-Cause: dmFkZTEZPHtLGSItCw05T08T4TWrvkeDP6DcvMDh9sXEb5wG9SeuZgMUc6BuVFYjBcRJVF
    1XVE7YOhwNShYVdmRwTCFD80dSExdjKufqkzCp+F0SQDXhU063KcyJF4cYRMDg+HrGo+Mx
    OWYtLxzR+R7AoZ5tSlunYHSharNXO0RK6mfSiTlpZYRGVDwqM7CiQSIopJ0FrNtJ/3XeUb
    0Ar723UhQdMqgjnBF2uj02sMP/l5XNk+pm0MucBIsGQ2vrd3k/tCX7ubEHqjRi4jOeEAfY
    LxPQ+1IPt7S9sfuZEFdG37Y/M8/jwOS+lyEtCZBIqfx6NEyptiK7H/ZbbCxAPxMPecXsK0
    40GB8+uqpdoHC2JXSImw7V+acGOiUJLlJE14wov48CR/TeqSxQ87ygVgSVFlSy7oNdcYeq
    wdLmrQZiEDnZNqg/hCEyz7qv2ihFvw09BQpDBVHcQHHsMTdClBeSIUuwq39bkiPuw1kpHh
    NoCp66ALCvr48eoqb3eBlOlWYuaQtVz4VND5C3nt1e1Ica2wvrL6M8AdvlLdvGtNgE5tYg
    Im0yts+8nDt76hcTuKPIm1BEL3+evIuKAaEH7Sc9gDiNf8ie0eigUVBqGU+9OI0NCOeXIX
    RLDEyVfmf+HZtMJrAa3Zu1ptv/ae/5teZj5aY2iGhDx6enls/b6mBCMtkRVw
X-ME-Proxy: <xmx:6hwXa1VMdfi9w9nBn34kANakHyWUTa1kDPH4SHDvG_ZdBIgZt4obHQ>
    <xmx:6xwXa0rZSs_Sgx-QJv9sIxSA7CPyVkrUFMC0kTJqvlz9OXEU436qlA>
    <xmx:6xwXa3m-25GfFQpdr4dN2wHUqjF6Dg52q_fUMYOqgcPASIKeR9iCJQ>
    <xmx:6xwXa03tJYLsnyi1bTDl72U6lq8Jv5wK2xUJ7-zu31S6N1AdUxrmFg>
    <xmx:6xwXa0TGky6mqI9_0KP-L8-SsoBPwPdl-xF24wfeTObBv2RUZ1r7hTLP>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C44CAF60088; Mon,  7 Dec 2026 15:54:02 -0500 (EST)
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
X-ThreadId: AztNmrv4Qq4N
Date: Mon, 07 Dec 2026 15:53:42 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261207202447.15984-1-mason@kernel.org>
Subject: [PATCH v2] fprobe: Use unique IDs to tell fprobes apart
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

If an fprobe is registered again while the traced function sleeps, it no
longer sees that function return.

Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is v2 of an AI generated fix, and it applies to v7.4-rc6.  AI generated
tests reproduce the bug, and it's gone with this patch.

v1->v2:

- Each registration gets a new ID.  v1 kept the ID if an fprobe was registered
  again.
- Move id to a cacheline that is read anyway (Sashiko).
- On 32-bit, don't read past the data on the shadow stack, and never hand out 0
  or an ID that is in use (Sashiko).

v1: https://lore.kernel.org/all/20261207012423.15984-1-mason@kernel.org/

 include/linux/fprobe.h |   8 +++-
 kernel/trace/fprobe.c  | 101 ++++++++++++++++++++++++-----------------
 2 files changed, 66 insertions(+), 43 deletions(-)

diff --git a/include/linux/fprobe.h b/include/linux/fprobe.h
index be1b38c981d4d..5371d566994b8 100644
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
+	unsigned long			id;
 	int				size;
 	struct fprobe_hlist_node	array[] __counted_by(size);
 };
@@ -52,21 +54,23 @@ struct fprobe_hlist {
 /**
  * struct fprobe - ftrace based probe.
  *
- * @nmissed: The counter for missing events.
+ * @id: The unique ID of this registration.
  * @flags: The status flag.
  * @entry_data_size: The private data storage size.
  * @entry_handler: The callback function for function entry.
  * @exit_handler: The callback function for function exit.
+ * @nmissed: The counter for missing events.
  * @hlist_array: The fprobe_hlist for fprobe search from IP hash table.
  */
 struct fprobe {
-	unsigned long		nmissed;
+	unsigned long		id;
 	unsigned int		flags;
 	size_t			entry_data_size;
 
 	fprobe_entry_cb entry_handler;
 	fprobe_exit_cb  exit_handler;
 
+	unsigned long		nmissed;
 	struct fprobe_hlist	*hlist_array;
 };
 
diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 47d565a1e2c56..b6beaff7c12cf 100644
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
@@ -108,24 +106,46 @@ static void __delete_fprobe_node(struct fprobe_hlist_node *node)
 	}
 }
 
-/* Check existence of the fprobe */
-static bool fprobe_registered(struct fprobe *fp)
+/* Find the registered fprobe with this ID */
+static struct fprobe *find_fprobe(unsigned long id)
 {
 	struct hlist_head *head;
 	struct fprobe_hlist *fph;
 
-	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
+	head = &fprobe_table[hash_long(id, FPROBE_HASH_BITS)];
 	hlist_for_each_entry_rcu(fph, head, hlist,
 				 lockdep_is_held(&fprobe_mutex)) {
-		if (fph->fp == fp)
-			return true;
+		if (fph->id == id)
+			return READ_ONCE(fph->fp);
+	}
+	return NULL;
+}
+NOKPROBE_SYMBOL(find_fprobe);
+
+/* Check existence of the fprobe */
+static bool fprobe_registered(struct fprobe *fp)
+{
+	struct fprobe_hlist *fph;
+
+	lockdep_assert_held(&fprobe_mutex);
+
+	/* Only a registered fprobe has an ID, so look for the address */
+	for (int i = 0; i < FPROBE_TABLE_SIZE; i++) {
+		hlist_for_each_entry(fph, &fprobe_table[i], hlist) {
+			if (fph->fp == fp)
+				return true;
+		}
 	}
 	return false;
 }
-NOKPROBE_SYMBOL(fprobe_registered);
 
 static int add_fprobe_hash(struct fprobe *fp)
 {
+	/*
+	 * This sets the top bit of 64-bit headers, to tell them from times that
+	 * an earlier fgraph_ops with the same index left on the shadow stack.
+	 */
+	static unsigned long next_id = (LONG_MAX >> FPROBE_DATA_SIZE_BITS) + 1;
 	struct fprobe_hlist *fph = fp->hlist_array;
 	struct hlist_head *head;
 
@@ -134,7 +154,13 @@ static int add_fprobe_hash(struct fprobe *fp)
 	if (WARN_ON_ONCE(!fph))
 		return -EINVAL;
 
-	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
+	/* The counter can wrap on 32-bit, so skip 0 and the IDs in use */
+	do {
+		fp->id = next_id++;
+	} while (!fp->id || find_fprobe(fp->id));
+	fph->id = fp->id;
+
+	head = &fprobe_table[hash_long(fp->id, FPROBE_HASH_BITS)];
 	hlist_add_head_rcu(&fp->hlist_array->hlist, head);
 	return 0;
 }
@@ -151,44 +177,38 @@ static int del_fprobe_hash(struct fprobe *fp)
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
 
@@ -202,24 +222,22 @@ static inline bool write_fprobe_header(unsigned long *stack,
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
+
+	/* No header has such a size, so an earlier fgraph_ops left this data */
+	if (*size_words > MAX_FPROBE_DATA_SIZE_WORD)
+		*id = 0;
 }
 
 #endif
@@ -228,8 +246,8 @@ static inline void read_fprobe_header(unsigned long *stack,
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
@@ -664,7 +682,7 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 			  struct ftrace_regs *fregs)
 {
 	unsigned long *fgraph_data = NULL;
-	unsigned long ret_ip;
+	unsigned long ret_ip, id;
 	struct fprobe *fp;
 	int size, curr;
 	int size_words;
@@ -681,12 +699,13 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
 	guard(rcu_sched_notrace)();
 
 	curr = 0;
-	while (size_words > curr) {
-		read_fprobe_header(&fgraph_data[curr], &fp, &size);
-		if (!fp)
+	while (curr + FPROBE_HEADER_SIZE_IN_LONG <= size_words) {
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

base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
