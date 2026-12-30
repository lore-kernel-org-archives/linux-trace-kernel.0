Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674702;
	b=G+81j7F74M5l4RfBzyNv/46ra14/Ph2bnjictPPFIWEq4JnS+khqXOmm+NRmhUsBsIIx
	 XFiZvMA8564LubvkuTazPe+8j73u/wGmtmGCLqc2whC9+RybJ6OAWQ3DjSl3Njw6L16p2
	 B7jDuHSCCse1OThh5XcbZzc1uOIXgwtYXDOMBDmH39tald43ZKjQ2LRF357ALNmg0tJTQ
	 LSnBM2ntLtV0E5vRFpHQTuxLU2L4yJHoWWxbSCKegO3laGghV+/xWee0FJfHfa2gYdOTw
	 iFxACJI5NVHaiOWXIag/kswzfgXjyAnaPPys7TXcbxlXs7CcGbfPf9UKTLM8vTND7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/B21cNMtZsseIlorXAkIo98zrBXSYgfj1uqMie1oLLA=;
	b=1NzGYmoOwQr5KBMItzzCtm4uM+DFWn7r/3BP5wqjjwz6xk0X71/d4lEJFEoXeWwGRHA3
	 nHMuJlf8tvJUdPulWyMOxCsjd4mm/pMBdxpA8tORcqPkzUHH7i3KMl2Ed09OSlpe9LLoW
	 SZUtSWPXXO2h75qnLLSPJjveeqKUXnRz8DBSmU7RRQ7rf2Y6DGOceX/g+nzt+f8GXJOCi
	 MwmulWU0wSVYmGnULtPBWI1PaURyl6LN9Tto+mhMZCgBlE06PyEQq9ayF2w615jhk1U0h
	 QgZ3ijqzytBt2rsa+X6F8/5HG75iSQWrjeH5EWQGCODFJWBmS3cIKqARK5I+M6K+D1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBpXQ8i8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B3E606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBpXQ8i8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281D91F000DA;
	Wed, 30 Dec 2026 23:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798674702;
	bh=/B21cNMtZsseIlorXAkIo98zrBXSYgfj1uqMie1oLLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LBpXQ8i8oRY0e1oOuJjzJ17YYvM2an6gpyMHXvOu+JImFY61ZDTmRO8Fb8BaWGqaa
	 oFw6Sn5T8E6KFdW/ok6I55FPP0F7B59M5a/ze/q2knO5Aq7x2+HvjqelCETnWmWhZj
	 YGJwKttqpRIoUXB7HQ9OUXQTbEpAeW8B6Uyew85Hv3E1HXKyxAkewGVAc+oRnmHhzH
	 A+x6rnoh3SlHs4aBdYYy7Z5H8fdGcpVBIENfPJjKEtimR4NY+T9QQgUt8vga4P6gN3
	 MLXYCXeLsQumnr5WjsDRMFy3M901mtsoHgEe7Q3bAvNBT01vD7bPuyCdIF4VB6LDLl
	 IYl28OV3jtYog==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>, linux-trace-kernel@vger.kernel.org, "Paul E . McKenney" <paulmck@kernel.org>, "Steven Rostedt" <steven@rostedt.org>
Subject: Re: [PATCH] ftrace: Free ftrace_func_map via RCU in ftrace_func_mapper_remove_ip()
Date: Thu, 31 Dec 2026 08:51:39 +0900
Message-ID: <undine-1798674699629116337-68f541fc2879e98c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-293285@kernel.org>
References: <20261230200424.36481-1-mhun512@gmail.com> <sashiko-outbox-293285@kernel.org>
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

On Wed, 30 Dec 2026 20:17:56 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ftrace: kfree_rcu() misses !rcu_is_watching() probe readers
> --
> 
> commit 05bb2d0744c3dba6c5ee8e04ede03fa10037e999
> Author: Myeonghun Pak <mhun512@gmail.com>
> 
> ftrace: Free ftrace_func_map via RCU in ftrace_func_mapper_remove_ip()
> 
> This commit adds an rcu_head field to struct ftrace_func_map and replaces
> kfree(entry) with kfree_rcu(map, rcu) in ftrace_func_mapper_remove_ip().
> 
> > diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> > index 5b161959e7019..5cb2d66dce926 100644
> > --- a/kernel/trace/ftrace.c
> > +++ b/kernel/trace/ftrace.c
> 
> [ ... ]
> 
> > @@ -5429,7 +5430,7 @@ void *ftrace_func_mapper_remove_ip(struct ftrace_func_mapper *mapper,
> >  	data = map->data;
> >  
> >  	remove_hash_entry(&mapper->hash, entry);
> > -	kfree(entry);
> > +	kfree_rcu(map, rcu);
> >  
> >  	return data;
> >  }
> 
> [Severity: Medium]
> Can kfree_rcu() free map while a probe callback is still reading it on a
> CPU where RCU is not watching?
> 
> register_ftrace_function_probe() initializes probe->ops without
> FTRACE_OPS_FL_RCU, and function_trace_probe_call() only disables
> preemption without checking rcu_is_watching().
> 
> Because FTRACE_OPS_FL_RCU is unset, ftrace can invoke the probe during an
> RCU extended quiescent state (such as idle transitions or before
> user_exit()), where normal RCU ignores the CPU and
> preempt_disable_notrace() does not delay kfree_rcu():
> 
> CPU0                              CPU1 (RCU not watching)
> unregister_ftrace_function_probe_func()
>                                   function_trace_probe_call(ip2)
>                                     preempt_disable_notrace()
>                                     ftrace_lookup_ip(ip2)
>                                       // on ip1's entry
>   ftrace_func_mapper_remove_ip(ip1)
>     remove_hash_entry()
>     kfree_rcu(map, rcu)
>   <normal RCU grace period passes>
>   kfree(map)
>                                       entry->ip  <-- use-after-free
> 
> That leaves the same slab use-after-free in __ftrace_lookup_ip() on
> entry->ip or entry->hlist.next.  Setting FTRACE_OPS_FL_RCU on
> probe->ops.flags would make normal RCU sound here; otherwise this needs
> synchronize_rcu_tasks_rude() as in ftrace_shutdown().

Good catch... Hmm, we should use synchronize_rcu_tasks_rude() in 
unregister_ftrace_function_probe_func(). But this also requires 2-stages
freeing entries. 

```
probe_ops->free() 
 -> ftrace_func_mapper_remove_ip()
   -> just unlink (move entries to another deferring queue)

synchronize_rcu() [1]
synchronize_rcu_tasks_rude()

free entries in the deferring queue. [2]
```

[1] Since synchronize_rcu_tasks_rude() does nothing depending on kconfig,
we need to call synchronize_rcu() too. Or we need a helper function to
switch synchronize_rcu() and synchronize_rcu_tasks_rude() by the same
Kconfigs.

```
void synchronize_rcu_tasks_rude(void)
{
    if (!IS_ENABLED(CONFIG_ARCH_WANTS_NO_INSTR) || IS_ENABLED(CONFIG_FORCE_TASKS_RUDE_RCU))
        synchronize_rcu_tasks_generic(&rcu_tasks_rude);
}
```

[2] to avoid long waiting time in the main thread, we can introduce our own
rcu waiting worker instead of kfree_rcu(). Something like this:

```
struct ftrace_func_map {
	struct ftrace_func_entry	entry;	/* Must be first! */
	void				*data;
	struct llist_node		llist;
};

static LLIST_HEAD(ftrace_func_map_free_list);

static void ftrace_func_map_free_workfn(struct work_struct *work)
{
	struct llist_node *head, *pos, *next;

	head = llist_del_all(&ftrace_func_map_free_list);
	if (!head)
		return;

	ftrace_sync_preempt_rcu();

	llist_for_each_safe(pos, next, head) {
		struct ftrace_func_map *map =
			llist_entry(pos, struct ftrace_func_map, llist);
		kfree(map);
	}
}
static DECLARE_WORK(ftrace_func_map_free_work, ftrace_func_map_free_workfn);
```

This approach allows the issue to be resolved locally, resulting in a
highly independent patch.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
