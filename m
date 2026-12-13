Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144010;
	b=qdWZzxH4E79Sw05CSpYutRH3swtuYdVoUlxpfRgAz5sjoxC4J7X3j8BJ2YFzQxUGJXDI
	 WByCoH5Ie1GFD5PbdFW0sGIejIszAFJbH6azWToybxZ6UNyMbxbwh2RaE9wwSfatMusNd
	 ynwWxkTXxes/LABnSyyviZRskFii5FeIB2yyT1SVnh1KisVdZw/biDMbk2d5D4Hspob1I
	 0O+8wUKNGwCaLbX4QgrM4shvpaXNnrY7KBJM5MPBX50ywlUAdZWd+AvxzbT8Sk5ktCcJx
	 RyX3RFkPkc7QWccwwg7hI9fi63UZWRQTsCXqS7cg56VDdI4uEmIszzIQy6JWYV7n6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QVpu2XyIsQteMfeseBOEghPLy3M1H9kicBdzabeJNxo=;
	b=z+l5dIADCxcqxeOQkd+mWnftqaYYYAe9DDle/K0COSQVljV+RIWcDt9gbrUD688V2Xye
	 vsYtGJ3JZVM+8YucEwMwbZ8JtOdQk05V1IRszfEF+5fjYMucF4Jw5aFuLZMYPZIgz5RAP
	 ueBvfkuODzDpzFTbZsx7iY3TlwhGMGnjAKsQ0dBd4vnhVPz+FBcvFlfVOL2tSJgrOm1d3
	 8N8yYSUyYYjWlnczBlR3IVEa4FWlvZA3cuJEa1v4RUVhLW4MUSivbxWaRYqGF5l75DHtU
	 ikT5X5Hvqzq23o5eACZqsle+pW5zgyxrk/HxpA43TVP1BdJYoBnjBRPS8Mw2vJewRVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WroCNqyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F064606A31D;
	Sun, 13 Dec 2026 06:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WroCNqyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45EC81F00936;
	Sun, 13 Dec 2026 06:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144009;
	bh=QVpu2XyIsQteMfeseBOEghPLy3M1H9kicBdzabeJNxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WroCNqyqP0/3bNovpap0q/fUjopPgLdGz6rvU7y7DP/j1Ak4dOZPu4Wtd8hnHCODS
	 Dq7OeMaz5soNe5JsZc+mnXoNwstdDeZZ1+unrJs7j/3sNCD7lZAXfad8TML1VAIbW6
	 /t2+7XjL3Yq8MmJEZZtQLPVvCptDmc4sRz1OsBCiphNLTrJmv6MAauUvgjZZOC6QMG
	 RTtiAeVPsydss+H9/kpCHmSZlE2ZRYRrpGaVxY+VfSa774HsAFv2kkC/Xwrdn9DDpg
	 uMHSRHIsB7FgYtyKkXz8Azq1j9wHIg7MUQCc+TRdf1Nzx50v0XL4f6tTdA8nRCnina
	 Q770NFkZcp3zw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] fprobe: Use unique IDs to tell fprobes apart
Date: Sun, 13 Dec 2026 15:40:06 +0900
Message-ID: <undine-1797144006259985957-8f95e46843a57357@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261208213303.15984-2-mason@kernel.org>
References: <20261208213303.15984-1-mason@kernel.org> <20261208213303.15984-2-mason@kernel.org>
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

On Wed, 09 Dec 2026 14:48:39 -0500, Chris Mason <mason@kernel.org> wrote:
> fprobe_return() can call the wrong fprobe's exit_handler, or a NULL
> pointer, if an fprobe is unregistered while the traced function sleeps.
> 
> fprobe_fgraph_entry() stores a pointer to the fprobe on the shadow stack.
> If that fprobe is freed and a new one reuses the memory, fprobe_return()
> can't tell them apart:
> 
>     traced function             tracefs
>     ===============             =======
>     fprobe_fgraph_entry()
>       write_fprobe_header(old)
>     schedule()
>                                 unregister_fprobe(old)
>                                 register_fprobe(new)  /* same memory */
>     fprobe_return()             /* other fprobes still need it */
>       fprobe_registered(old)    /* true, finds new */
>       new->exit_handler()       /* NULL if new is entry-only */
> 
> The fix used here is to store an ID instead of the pointer. Each
> registration gets a new one.
> 
> fprobe_return() can find an earlier tracer's timestamp where it expects an
> ID. To tell them apart, IDs are stored with the top bit set.
> 
> If an fprobe is registered again while the traced function sleeps, it no
> longer sees that function return.

Oops, good catch! Let me pick this.

> 
> Fixes: 4346ba160409 ("fprobe: Rewrite fprobe on function-graph tracer")
> Signed-off-by: Chris Mason <mason@kernel.org>

Cc: stable@vger.kernel.org

Thank you!


> ---
>  include/linux/fprobe.h |   4 ++
>  kernel/trace/fprobe.c  | 116 +++++++++++++++++------------------------
>  2 files changed, 51 insertions(+), 69 deletions(-)
> 
> diff --git a/include/linux/fprobe.h b/include/linux/fprobe.h
> index be1b38c981d4d..25105a04f40ee 100644
> --- a/include/linux/fprobe.h
> +++ b/include/linux/fprobe.h
> @@ -38,6 +38,7 @@ struct fprobe_hlist_node {
>   * @hlist: The hlist node for existence checking hash table.
>   * @rcu: rcu_head for RCU deferred release.
>   * @fp: The fprobe which owns this fprobe_hlist.
> + * @id: The ID of @fp.
>   * @size: The size of @array.
>   * @array: The fprobe_hlist_node for each address to probe.
>   */
> @@ -45,6 +46,7 @@ struct fprobe_hlist {
>  	struct hlist_node		hlist;
>  	struct rcu_head			rcu;
>  	struct fprobe			*fp;
> +	u64				id;
>  	int				size;
>  	struct fprobe_hlist_node	array[] __counted_by(size);
>  };
> @@ -57,6 +59,7 @@ struct fprobe_hlist {
>   * @entry_data_size: The private data storage size.
>   * @entry_handler: The callback function for function entry.
>   * @exit_handler: The callback function for function exit.
> + * @id: The unique ID of this registration.
>   * @hlist_array: The fprobe_hlist for fprobe search from IP hash table.
>   */
>  struct fprobe {
> @@ -67,6 +70,7 @@ struct fprobe {
>  	fprobe_entry_cb entry_handler;
>  	fprobe_exit_cb  exit_handler;
>  
> +	u64			id;
>  	struct fprobe_hlist	*hlist_array;
>  };
>  
> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 47d565a1e2c56..7b34a0fc8e6c1 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -15,8 +15,6 @@
>  #include <linux/slab.h>
>  #include <linux/sort.h>
>  
> -#include <asm/fprobe.h>
> -
>  #include "trace.h"
>  
>  #define FPROBE_IP_HASH_BITS 8
> @@ -29,7 +27,7 @@
>  
>  /*
>   * fprobe_table: hold 'fprobe_hlist::hlist' for checking the fprobe still
> - *   exists. The key is the address of fprobe instance.
> + *   exists. The key is the address or the ID of fprobe instance.
>   * fprobe_ip_table: hold 'fprobe_hlist::array[*]' for searching the fprobe
>   *   instance related to the function address. The key is the ftrace IP
>   *   address.
> @@ -124,18 +122,38 @@ static bool fprobe_registered(struct fprobe *fp)
>  }
>  NOKPROBE_SYMBOL(fprobe_registered);
>  
> +/* Find the registered fprobe with this ID, see add_fprobe_hash() */
> +static struct fprobe *find_fprobe(u64 id)
> +{
> +	struct hlist_head *head;
> +	struct fprobe_hlist *fph;
> +
> +	head = &fprobe_table[id & (FPROBE_TABLE_SIZE - 1)];
> +	hlist_for_each_entry_rcu(fph, head, hlist) {
> +		if (fph->id == id)
> +			return READ_ONCE(fph->fp);
> +	}
> +	return NULL;
> +}
> +NOKPROBE_SYMBOL(find_fprobe);
> +
>  static int add_fprobe_hash(struct fprobe *fp)
>  {
> +	static u64 next_id;
>  	struct fprobe_hlist *fph = fp->hlist_array;
> -	struct hlist_head *head;
> +	unsigned int bucket = hash_ptr(fp, FPROBE_HASH_BITS);
>  
>  	lockdep_assert_held(&fprobe_mutex);
>  
>  	if (WARN_ON_ONCE(!fph))
>  		return -EINVAL;
>  
> -	head = &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
> -	hlist_add_head_rcu(&fp->hlist_array->hlist, head);
> +	/* The low bits of an ID are its bucket in fprobe_table */
> +	fp->id = next_id | bucket;
> +	fph->id = fp->id;
> +	next_id += FPROBE_TABLE_SIZE;
> +
> +	hlist_add_head_rcu(&fph->hlist, &fprobe_table[bucket]);
>  	return 0;
>  }
>  
> @@ -151,85 +169,44 @@ static int del_fprobe_hash(struct fprobe *fp)
>  	if (!fprobe_registered(fp))
>  		return -ENOENT;
>  
> -	fph->fp = NULL;
> +	WRITE_ONCE(fph->fp, NULL);
>  	hlist_del_rcu(&fph->hlist);
>  	return 0;
>  }
>  
> -#ifdef ARCH_DEFINE_ENCODE_FPROBE_HEADER
> -
> -/* The arch should encode fprobe_header info into one unsigned long */
> -#define FPROBE_HEADER_SIZE_IN_LONG	1
> -
> -static inline bool write_fprobe_header(unsigned long *stack,
> -					struct fprobe *fp, unsigned int size_words)
> -{
> -	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD ||
> -			 !arch_fprobe_header_encodable(fp)))
> -		return false;
> -
> -	*stack = arch_encode_fprobe_header(fp, size_words);
> -	return true;
> -}
> -
> -static inline void read_fprobe_header(unsigned long *stack,
> -					struct fprobe **fp, unsigned int *size_words)
> -{
> -	if (!*stack) {
> -		*fp = NULL;
> -		*size_words = 0;
> -		return;
> -	}
> -	*fp = arch_decode_fprobe_header_fp(*stack);
> -	*size_words = arch_decode_fprobe_header_size(*stack);
> -}
> -
> -#else
> -
> -/* Generic fprobe_header */
> -struct __fprobe_header {
> -	struct fprobe *fp;
> -	unsigned long size_words;
> -};
> -
> -#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(struct __fprobe_header))
> +/*
> + * An fprobe's header on the shadow stack has its ID and the size of its data.
> + * The top bit tells it from the times that other tracers leave there.
> + */
> +#define FPROBE_HEADER_FLAG		BIT_ULL(63)
> +#define FPROBE_HEADER_SIZE_IN_LONG	SIZE_IN_LONG(sizeof(u64))
>  
>  static inline bool write_fprobe_header(unsigned long *stack,
>  					struct fprobe *fp, unsigned int size_words)
>  {
> -	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
> -
>  	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
>  		return false;
>  
> -	fph->fp = fp;
> -	fph->size_words = size_words;
> +	*(u64 *)stack = FPROBE_HEADER_FLAG | (fp->id << FPROBE_DATA_SIZE_BITS) | size_words;
>  	return true;
>  }
>  
> -static inline void read_fprobe_header(unsigned long *stack,
> -					struct fprobe **fp, unsigned int *size_words)
> +static inline bool read_fprobe_header(unsigned long *stack, u64 *id,
> +				      unsigned int *size_words)
>  {
> -	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
> +	u64 header = *(u64 *)stack;
>  
> -	if (!*stack) {
> -		*fp = NULL;
> -		*size_words = 0;
> -		return;
> -	}
> -
> -	*fp = fph->fp;
> -	*size_words = fph->size_words;
> +	*id = (header & ~FPROBE_HEADER_FLAG) >> FPROBE_DATA_SIZE_BITS;
> +	*size_words = header & MAX_FPROBE_DATA_SIZE_WORD;
> +	return header & FPROBE_HEADER_FLAG;
>  }
>  
> -#endif
> -
>  /*
>   * fprobe shadow stack management:
>   * Since fprobe shares a single fgraph_ops, it needs to share the stack entry
>   * among the probes on the same function exit. Note that a new probe can be
> - * registered before a target function is returning, we can not use the hash
> - * table to find the corresponding probes. Thus the probe address is stored on
> + * registered before a target function is returning, we can not use the IP hash
> + * table to find the corresponding probes. Thus the probe ID is stored on
>   * the shadow stack with its entry data size.
>   *
>   */
> @@ -651,8 +628,8 @@ static int fprobe_fgraph_entry(struct ftrace_graph_ent *trace, struct fgraph_ops
>  	}
>  
>  	/* Terminate the list, fgraph_reserve_data() does not clear it. */
> -	if (used && used < reserved_words)
> -		fgraph_data[used] = 0;
> +	if (used && used + FPROBE_HEADER_SIZE_IN_LONG <= reserved_words)
> +		*(u64 *)&fgraph_data[used] = 0;
>  
>  	/* If any exit_handler is set, data must be used. */
>  	return used != 0;
> @@ -668,6 +645,7 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
>  	struct fprobe *fp;
>  	int size, curr;
>  	int size_words;
> +	u64 id;
>  
>  	if (!rcu_is_watching())
>  		return;
> @@ -681,12 +659,12 @@ static void fprobe_return(struct ftrace_graph_ret *trace,
>  	guard(rcu_sched_notrace)();
>  
>  	curr = 0;
> -	while (size_words > curr) {
> -		read_fprobe_header(&fgraph_data[curr], &fp, &size);
> -		if (!fp)
> +	while (curr + FPROBE_HEADER_SIZE_IN_LONG <= size_words) {
> +		if (!read_fprobe_header(&fgraph_data[curr], &id, &size))
>  			break;
>  		curr += FPROBE_HEADER_SIZE_IN_LONG;
> -		if (fprobe_registered(fp) && !fprobe_disabled(fp)) {
> +		fp = find_fprobe(id);
> +		if (fp && !fprobe_disabled(fp)) {
>  			if (WARN_ON_ONCE(curr + size > size_words))
>  				break;
>  			fp->exit_handler(fp, trace->func, ret_ip, fregs,
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
