Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266740;
	b=pMCVdSDV0tnp0nb9w3DsD0JVP0/tS6JCqX+DDav0pUMeETP9TWjoyd7nWeYMJztj/eUZ
	 uJHliAyVEo6Ab3Z8oxOQrG4veO4OYIWCbr13z63Zw3H/PRVBTBlkvvmOVBshWjr9vVuc+
	 NMcFVbfyzYpJuWzmVjd37H2akg+sbYX/fHfzR2NhtctLIpmE4XS5pBPncKdcotvV/tREj
	 N2r4sa418L4jL6FzfSvJAGjt9VAnjJ7eWHGBMsXS46FxlsfmiYjLxP8AvSTQSEnzHk8AO
	 6yxoBU0jYJEfhRiHVE2DYEXBUdBEaGREksJLwvB1gZwhoRTKl7CiAwHdbRu/MZceo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wHRW1ybNw3c2uwbdutTTo6Ek4U9J7z2N7QaAozOS174=;
	b=xvqvFoq8HVrpujONJmvxr3q2U0OxvteTbvXiDaciP7CZ+LbLYX1hHCbXQyaT0tzjsruU
	 naYJA3AuyaK/jT95AVnjJmGIoa/9PK7Quqld5iNMgPPJj6DOPXXcOdmPp1u5wGGlhoUW6
	 pgeaqd0WwQkjqzrZ90qB4qg3lmPNaD/nHHWzAkHeRsuwuBSMapM0AL40jvcnUkeEseV2B
	 oNtUkyBhZh8xqEKchRrHqqO/r0PSjpLiw6Ri/rpDjlWkBReYkadNXvZYY1t8eZhw1SV22
	 TpsR8l8RRUuwiIjM6AgFmPhXy3+GcyF0I5N7XSZEshaJcT4jG06J1dK2lfzAJIiB9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3pzIntz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A407606A33A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3pzIntz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5211F01564;
	Mon, 14 Dec 2026 16:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266740;
	bh=wHRW1ybNw3c2uwbdutTTo6Ek4U9J7z2N7QaAozOS174=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F3pzIntzK9MBEexMkPYPRS8GgFaIMdyVLxKvS9jAta226Hq8xE7qfDhpznbNnaxKY
	 hsG6ngIxRpmw2w15VO9XunGJZRPx59g4TpODDJrUQ9hJLvOM1uw5m3UNTphRGRjp6w
	 JAWyd+nDPPsqFC8ghM01kL6aGW9ymGLa3sj/v991OjUmCpu2pBzJjBJ9325pzjFqj+
	 CWHpAidZ7ZbIc5VBl9Uh5RFGSyzLuWUvFHToNpF0GCNEHhYyQaejpizvvlIEahEdxv
	 LOEz/7A/GaCwfWeURuaa/sHhA3gnXV/vSi2bp66f1xcUDg0/31S36Ta2csQhhvqSCu
	 lkvxEYzB0MgJg==
Message-ID: <sashiko-outbox-269041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/15] rv: Add generic uprobe infrastructure for RV
 monitors
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <ff5aa29c566cd726c6db44de4b2004434bb4d47b.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <ff5aa29c566cd726c6db44de4b2004434bb4d47b.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:45:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rv: rv_uprobe API lacks locking, context, and reuse-before-sync
  docs
--

commit d43345eabacd8b48ffd45cdbfa00a2351acb12f8
Author: Wen Yang <wen.yang@linux.dev>

rv: Add generic uprobe infrastructure for RV monitors

This commit adds a small wrapper around uprobes for RV monitors, embedding
struct uprobe_consumer in struct rv_uprobe with helpers to register, query,
and unregister probes.

> diff --git a/include/rv/rv_uprobe.h b/include/rv/rv_uprobe.h
> new file mode 100644
> index 0000000000000..1bd45cb1406a7
> --- /dev/null
> +++ b/include/rv/rv_uprobe.h
> @@ -0,0 +1,31 @@

[ ... ]

> +/*
> + * The caller owns the probed struct path for the full uprobe lifetime.
> + * Free the containing struct and release the path only after
> + * rv_uprobe_unregister_nosync() + rv_uprobe_unregister_sync().
> + */
> +struct rv_uprobe {
> +	struct uprobe_consumer	uc;
> +	struct uprobe		*uprobe;
> +};
> +
> +bool rv_uprobe_is_registered(const struct rv_uprobe *p);
> +int rv_uprobe_register(const struct path *path, loff_t offset,
> +		       struct rv_uprobe *p);
> +void rv_uprobe_unregister_nosync(struct rv_uprobe *p);
> +void rv_uprobe_unregister_sync(void);

[Severity: Low]
Should this header also document the locking, calling context, and reuse
constraints for struct rv_uprobe and its helpers?

struct rv_uprobe has no internal lock, and its helpers perform plain access=
es
to p->uprobe, so callers must serialize operations on a given instance
externally.

Calling rv_uprobe_is_registered() from a uprobe handler is also unsafe:
uprobe_register() activates breakpoints before p->uprobe is assigned, and
rv_uprobe_unregister_nosync() clears p->uprobe before handlers drain, so a
handler can race with those updates and observe false while executing.

rv_uprobe_register(), rv_uprobe_unregister_nosync(), and
rv_uprobe_unregister_sync() can all sleep and require sleepable process
context.

Reusing or re-registering a struct rv_uprobe must also wait for
rv_uprobe_unregister_sync(), not just freeing it.  Unregistering removes
p->uc.cons_node with list_del_rcu() and clears p->uprobe immediately, so
re-registering before sync can corrupt RCU Tasks Trace list traversal.

Separately, rv_uprobe_register() assigns uprobe_register()'s return value
directly to p->uprobe before checking IS_ERR(); using a local variable first
avoids transiently storing an ERR_PTR in p->uprobe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D10
