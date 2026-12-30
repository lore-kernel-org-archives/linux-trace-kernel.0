Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661878;
	b=TY8NqRoBKLrryBKQExJ7oYKEW9QKMd5uqYJp7VePQX3O5McZsvefh7cVIYtDhvuF1C9p
	 WdFeyEMBUXtsgb9VrTpaWgBxaSDToNe7kbykeAS/Zhe5rL479HWo5TbOg6PJE4AvJ0mb1
	 TvZ+7t+qww3E3y0VNT51+zCDbH2Iu+05Z88Mtreu09/pkXVjMrT17uGGyokm4i+DOgghD
	 rMwvvOE0gnRSN/C02q2IV9Bsl5t738ruttbL7onpTyqyEFuo1PBZEJbJe1IFADB/4ZFVQ
	 0Eg+ll66K6TZi27nwELNLiI+Y3pLPITaK5G5kXLHLBXmCGIWDM18HM46grN1eBirxjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rouYA7A5I5HKDeid7D7uZ35q+0f+jIjppywQ0aBvOZE=;
	b=ezCSOY/h/6EVlj+dMCfpIYF3n87W9nZmiji8IR3d0H8ZyP12lbTEUGsTR0CI8J7YNxux
	 tVQ4OP6mPRB+iEquFI/yFE32BtrrxqDvBrVj5Z17HBq/EzDd2tS1AyqLQs83TIO784Vqv
	 vLMgBa5yhI4jCmZDiqbdmaFphiSE0s6XtwhInuOjx46d0RWkWF0mvrWg5rcYjOPThyHHH
	 7/EO0akArPV21LtIwHR1P4h+K7u2lB4jK7mwpmAjhirpNt4vEpkybFV35BNwXO5AUIrce
	 pobo/jQRZazRuZAY3r0Gm/wsZwFt54g4gHa1EGcWLt2yoNcJJ3gHm0dfa2mekDEzVZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqqtIb1g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F2B606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqqtIb1g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C301F000DA;
	Wed, 30 Dec 2026 20:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661878;
	bh=rouYA7A5I5HKDeid7D7uZ35q+0f+jIjppywQ0aBvOZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TqqtIb1gQuXm77z9y6pFZpsMgu/SG38yy/VkhP6Ao7JQf2DASlRIaAhD+bYOabiAO
	 AfXfV7IhYeO3yeyrspmbYv5jhB2Lgag07ggZd0hP6gK7WgfNsIi7wYOkyN/uMGqfRL
	 LHBWkYShE0t8YYdufnxuo8le/b2NqmTDyB//LvZgjCRXEzxmqBvQX/Jp1a1n+ZqYqt
	 lVKVyNtP9mHxzSa5U//G/OVrINh8UE9gGNdBci7mzfj2xcASOQoeanfysw9/SwJJc2
	 BFNZDqQ7j3pB4bJzhld0pr4pq5v7YFM9JCMTcVc99pUpr7ftsWesbuSdSl8hLcTJ+u
	 lBEjoI8aXt4gg==
Message-ID: <sashiko-outbox-293285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ftrace: Free ftrace_func_map via RCU in
 ftrace_func_mapper_remove_ip()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Myeonghun Pak" <mhun512@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261230200424.36481-1-mhun512@gmail.com>
References: <20261230200424.36481-1-mhun512@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:17:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ftrace: kfree_rcu() misses !rcu_is_watching() probe readers
--

commit 05bb2d0744c3dba6c5ee8e04ede03fa10037e999
Author: Myeonghun Pak <mhun512@gmail.com>

ftrace: Free ftrace_func_map via RCU in ftrace_func_mapper_remove_ip()

This commit adds an rcu_head field to struct ftrace_func_map and replaces
kfree(entry) with kfree_rcu(map, rcu) in ftrace_func_mapper_remove_ip().

> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 5b161959e7019..5cb2d66dce926 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c

[ ... ]

> @@ -5429,7 +5430,7 @@ void *ftrace_func_mapper_remove_ip(struct ftrace_fu=
nc_mapper *mapper,
>  	data =3D map->data;
> =20
>  	remove_hash_entry(&mapper->hash, entry);
> -	kfree(entry);
> +	kfree_rcu(map, rcu);
> =20
>  	return data;
>  }

[Severity: Medium]
Can kfree_rcu() free map while a probe callback is still reading it on a
CPU where RCU is not watching?

register_ftrace_function_probe() initializes probe->ops without
FTRACE_OPS_FL_RCU, and function_trace_probe_call() only disables
preemption without checking rcu_is_watching().

Because FTRACE_OPS_FL_RCU is unset, ftrace can invoke the probe during an
RCU extended quiescent state (such as idle transitions or before
user_exit()), where normal RCU ignores the CPU and
preempt_disable_notrace() does not delay kfree_rcu():

CPU0                              CPU1 (RCU not watching)
unregister_ftrace_function_probe_func()
                                  function_trace_probe_call(ip2)
                                    preempt_disable_notrace()
                                    ftrace_lookup_ip(ip2)
                                      // on ip1's entry
  ftrace_func_mapper_remove_ip(ip1)
    remove_hash_entry()
    kfree_rcu(map, rcu)
  <normal RCU grace period passes>
  kfree(map)
                                      entry->ip  <-- use-after-free

That leaves the same slab use-after-free in __ftrace_lookup_ip() on
entry->ip or entry->hlist.next.  Setting FTRACE_OPS_FL_RCU on
probe->ops.flags would make normal RCU sound here; otherwise this needs
synchronize_rcu_tasks_rude() as in ftrace_shutdown().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230200424.3648=
1-1-mhun512@gmail.com?part=3D1
