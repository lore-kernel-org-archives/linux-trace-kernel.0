Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217341;
	b=j9PHRIHG79ETzrYCsxw5KsvMZiy/T7hM1NqOwXP7b9i3KMET8RBbuhi5eIOlVXxi0VW5
	 V0x7kLvuLDWwVBQaqh8NZgycBbtptU2wrc5HUoJ/WsjF/LJheM3dE+xXjg4xkfAZ+6+uI
	 1E9OpnEsccitFn7a9UABAx8GI+iKFScLZ+LPLpyr8DgzmkW0sOj4jhArbEsoGfgKNia3Y
	 juMFlEcCr7DZZHIiFAFZLaz8yHwCvlaaYx4Kn86NWkC1IIhbZvnYz0ZccuARF+YmbUc4C
	 euKYXCAsum1Kb7sV9K6NqAGE1KTAy2ckgsNOu6kVobVi7ZZh0AlbyMV6DaduJ1yyIlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UCnOtbUQNBnbTYHlt/9Vo/HTWHc1nYFi0Zkwy2+Yg4I=;
	b=x0Xw824FGn5DZr1+qGWqpioMffGznuDIfGOcSKt43Q2iXXPwJkO935TQGZIpR5TdiR08
	 wMRDb8A59RsekoIPsEjeV99DPf6dbPxCCFfwwn/B9T5Aao4UJ3J3xADYwbdVwZZ7S4Rhh
	 p6Dn79TTDrTJgJ3c0fL9i5AFiZodmQERen4ZzCR3H/QmHX4b4eOWm75+2BwT5N0QZnxs8
	 gqo4yaNAJDu4AaPM2Sne3lL5islBpU82H7BGX6Yx4Ok+yQt++8myZ0ZMXY0paxME6uLcQ
	 MSXdyKluvez0iwyonvmI4CCXRZwLRB9dqt7yxicN1eLsKWHB7rlbxzFyLY2Z8TPS+Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1nDVQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F4C606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1nDVQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B271F00936;
	Mon, 14 Dec 2026 03:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217341;
	bh=UCnOtbUQNBnbTYHlt/9Vo/HTWHc1nYFi0Zkwy2+Yg4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WF1nDVQTrKTCC60CM2hCfYkCXo0DqlQSGEfE+yhOwbyDlrSmB8bPU/FBPj4Cj85T4
	 3BapxEliz5hSrkeELfAHxWZTDMOOKCLu8ZJ+er95mPMV1fug1432dXSDXEqD4CD85z
	 5tuAwfunqhGpUOwVuzKevX+7jR2WrHewWDmAKemYv8C9Gy//Qzz0pTpe+NLzMOzgUC
	 Z0//kwvdnOBdumpjpN8h7ofN0OnFS3ZIkFpjZZAGz13dZLHsfiBGQepq3isjqT1QnB
	 5bMLG4KEBeVFKrv5Xwh8YwPfug1fzC01v5LhcGCKdd4MNWUgIGd7TLXjtKISKMC74o
	 xhRCe/agutIjw==
Message-ID: <sashiko-outbox-267720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] rv: Show the mixed enable state of containers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Li" <liwei1412@hotmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB700992057F5C198A2C2DCD4CB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 03:02:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rv: stale parent container state on re-enable error in
  rv_update_single()
- [Medium] rv: monitor_enable_read_data() holds rv_interface_lock across
  copy_to_user()
--

commit b8ba53beed9ecfe5797b9e389beb444def942316
Author: Wei Li <liwei391@huawei.com>

rv: Show the mixed enable state of containers

This commit turns struct rv_monitor::enabled into a tri-state enum so
container monitors can report a mixed state ('X') when only some of their
nested monitors are enabled.

> diff --git a/kernel/trace/rv/rv.c b/kernel/trace/rv/rv.c
> index 569cf3077ab99..0c396677dd737 100644
> --- a/kernel/trace/rv/rv.c
> +++ b/kernel/trace/rv/rv.c
> @@ -236,12 +236,16 @@ bool rv_is_container_monitor(struct rv_monitor *mon)
>  static ssize_t monitor_enable_read_data(struct file *filp, char __user *=
user_buf, size_t count,
>  					loff_t *ppos)
>  {
> +	const char set_to_char[3] =3D {[RV_MON_DISABLED] =3D '0', [RV_MON_ENABL=
ED] =3D '1',
> +		[RV_MON_MIXED] =3D 'X'};
>  	struct rv_monitor *mon =3D filp->private_data;
> -	const char *buff;
> +	char buff[2];
> =20
> -	buff =3D mon->enabled ? "1\n" : "0\n";
> +	guard(mutex)(&rv_interface_lock);
> +	buff[0] =3D set_to_char[mon->enabled];
> +	buff[1] =3D '\n';
> =20
> -	return simple_read_from_buffer(user_buf, count, ppos, buff, strlen(buff=
)+1);
> +	return simple_read_from_buffer(user_buf, count, ppos, buff, sizeof(buff=
));
>  }

[Severity: Medium]
Should rv_interface_lock be dropped before calling simple_read_from_buffer(=
)?

With function-scoped guard(), rv_interface_lock stays held across
copy_to_user() even though buff is stack-local.  A reader with a faulting
buffer (for example via userfaultfd or FUSE) can stall rv_interface_lock
indefinitely, blocking all other RV control operations in D-state.

Wrapping only the read of mon->enabled in scoped_guard(mutex,
&rv_interface_lock) avoids holding the global mutex across copy_to_user().

[ ... ]

> @@ -298,7 +335,7 @@ static int rv_update_single(struct rv_monitor *mon, r=
vmon_update_fn_t update, vo
>  	enabled =3D __rv_disable_monitor(mon, true);
>  	update(mon, data);
>  	if (enabled)
> -		retval =3D rv_enable_single(mon);
> +		retval =3D __rv_enable_monitor(mon);
> =20
>  	return retval;
>  }

[Severity: Medium]
Can this leave mon->parent->enabled stale if __rv_enable_monitor() fails?

Updating a nested monitor's reactor (monitor_swap_reactors() ->
rv_update_monitor() -> rv_update_single()) disables mon without updating its
parent.  If __rv_enable_monitor() then fails (e.g., -ENOMEM in
enable_nomiss()), mon stays disabled and mon->parent->enabled is stale.

The parent container then remains stuck at RV_MON_ENABLED (reporting 1
instead of X and staying in enabled_monitors) or RV_MON_MIXED even when no
children are enabled, which also makes rv_set_testing() fail with -EBUSY.

Refreshing mon->parent->enabled on the error path (or computing container
state from its children on demand) avoids the stale state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CY8PR19MB70093467AB=
AEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com?part=3D3
