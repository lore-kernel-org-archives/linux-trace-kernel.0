Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146013;
	b=s05BFlJMYqbfvpQ85rZg8YCygOlmH6RxDJXkM0gmS0lzIjYH4om3DnEw+qlztwNdcPjZ
	 +MxzXQAVo84bC7oetgb84uoGHd5XEYAa4Wws8ZxFjkujs+4o8pT4BaAWfImBPJHe7bnTK
	 e25We5ax6GemEOEr97gb9ArGeOQJWm4RG+7GbTdJhIjYOw6eWTEgTGsqrMXaAjoWtPxgb
	 KfmufCGZ8SC8qpA7jCx2J+w9iMOWa1GsjVobS6T35bD9o1xOsvMAPTiNCIRLQ5bKSKlMU
	 wDucS0XTxJvDv1f9xgHWIzXzrJJVleUy5WCqIntnQhom+yZ7wgGp9jZJIEjtADLO2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146013;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/CXfX9rzQUZK/pqZ7tuN5xVaZ/gYTWBlrDHuxd9UjCQ=;
	b=GKDkeGgxunoUINzyO1pmeBTUy2G3Oti0jp3FX7pBfsGCb1xUjo4QAe4MqSXIP+yrmeA2
	 F2V9ue2Rxk+vwSKlIJl/8z3OIBOPGhJuvWKNue1Wv30vtFquPWpG24QrjKOIGJDgljC2t
	 lDn17AYmlbhCB5kBJOTcvl/elquhSIHaP4bMTifc4qIwaRpXnbBEGgwbbEiyN7ESfKg4y
	 JaKHBqlG3tekE7hJix2QhSQOEriMyspx2lYvoEXg8oHx0xIRVk5ArSZMNcOvKZ8sVNGtA
	 N65j6wjemBCXkb/ma0eAjYMvhzMZjKyh/64/gKS4/Aml4xAo+at6NB90MQAsXlWfDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9xwCqMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19181606A31A;
	Tue,  1 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9xwCqMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B33D1F00898;
	Tue,  1 Dec 2026 17:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146012;
	bh=/CXfX9rzQUZK/pqZ7tuN5xVaZ/gYTWBlrDHuxd9UjCQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E9xwCqMA3tSbxD/f3y05Ri7IpXYviW1fIU3O3RxngT8Gkr8bB7H3r9N6cstd/lxq4
	 RiQEmrLSTYB8/eVDOBNZ2AfI/IhhJfuw7RoNekkGSsYuxf948xnWgvkfsWct5a9qWy
	 pYAGWJ1eSAx2Gz9uahJ+jBPA/Y476Ysd1q0hgeCoMwxajzEQAqNmK70tASWSuc31fj
	 D7kHB3+/PYVNDvgMUe7+EDIBrGBsZ+cx05/JGUuJn1rxp0LgL7L9GY6UEZLKNmvONB
	 hr18rXk3bYeZHQ9k5Hu8I/EQYHX+pI02Q34YqqATvlU/K2O76xZeJmmdvUvpJYgeNF
	 n3Bdl7xtBLykg==
Message-ID: <0396b8d697479e51688a5bcd3be5edfd88593e4f.camel@kernel.org>
Subject: Re: [RFC PATCH] filelock: trace the conflicting lock when a request
 is refused or deferred
From: Jeff Layton <jlayton@kernel.org>
To: Tianyi Chen <hi@tychen.cc>, Chuck Lever <cel@kernel.org>
Cc: Alexander Aring <alex.aring@gmail.com>, Steven Rostedt
 <rostedt@goodmis.org>,  Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Christian Brauner	
 <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, 	linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 12:26:49 -0500
In-Reply-To: <20261201163611.467129-1-hi@tychen.cc>
References: <20261201163611.467129-1-hi@tychen.cc>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 01:36 +0900, Tianyi Chen wrote:
> A SQLite writer retrying F_SETLK never joins the kernel wait queue.
> When a frozen process held the conflicting lock in my test, the writer
> got EAGAIN but /proc/locks showed no waiter. The new event identified
> the blocker on byte 120. A later F_GETLK can only describe a conflict
> at query time, not the one that caused the refusal.
>=20
> Trace the request and conflicting lock together while fs/locks.c still
> holds the file-lock context lock. This also records blocking requests
> that are deferred and POSIX deadlock refusals; it does not change lock
> or freezer policy. For OFD and flock locks, blocker_pid is the recorded
> PID, not the identity of every task that can release the lock.
>=20
> This patch was developed with coding-assistant help.
>=20
> Signed-off-by: Tianyi Chen <hi@tychen.cc>
> ---
>=20
> Would you prefer to limit this event to non-blocking refusals?
>=20
> Built and tested on mainline 19cc08c1a6a6 in one KVM boot (no dmesg
> warnings): no event on uncontended acquisition and release; the expected
> conflicts appeared for POSIX, OFD and flock refusals, deferred POSIX
> and flock requests, a POSIX deadlock, and the frozen SQLite writer case.
>=20
>  fs/locks.c                      | 16 +++++++---
>  include/trace/events/filelock.h | 55 +++++++++++++++++++++++++++++++++
>  2 files changed, 66 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fce..5c3ab48c3 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1178,10 +1178,12 @@ static int flock_lock_inode(struct inode *inode, =
struct file_lock *request)
>  		if (!flock_locks_conflict(&request->c, &fl->c))
>  			continue;
>  		error =3D -EAGAIN;
> -		if (!(request->c.flc_flags & FL_SLEEP))
> -			goto out;
> -		error =3D FILE_LOCK_DEFERRED;
> -		locks_insert_block(&fl->c, &request->c, flock_locks_conflict);
> +		if (request->c.flc_flags & FL_SLEEP) {
> +			error =3D FILE_LOCK_DEFERRED;
> +			locks_insert_block(&fl->c, &request->c,
> +					   flock_locks_conflict);
> +		}
> +		trace_filelock_conflict(inode, request, fl, error);
>  		goto out;
>  	}
>  	if (request->c.flc_flags & FL_ACCESS)
> @@ -1260,8 +1262,11 @@ static int posix_lock_inode(struct inode *inode, s=
truct file_lock *request,
>  			if (conflock)
>  				locks_copy_conflock(conflock, fl);
>  			error =3D -EAGAIN;
> -			if (!(request->c.flc_flags & FL_SLEEP))
> +			if (!(request->c.flc_flags & FL_SLEEP)) {
> +				trace_filelock_conflict(inode, request, fl,
> +							error);
>  				goto out;
> +			}
>  			/*
>  			 * Deadlock detection and insertion into the blocked
>  			 * locks list must be done while holding the same lock!
> @@ -1279,6 +1284,7 @@ static int posix_lock_inode(struct inode *inode, st=
ruct file_lock *request,
>  						     posix_locks_conflict);
>  			}
>  			spin_unlock(&blocked_lock_lock);
> +			trace_filelock_conflict(inode, request, fl, error);
>  			goto out;
>  		}
>  	}
> diff --git a/include/trace/events/filelock.h b/include/trace/events/filel=
ock.h
> index f11284be0..93a1f064b 100644
> --- a/include/trace/events/filelock.h
> +++ b/include/trace/events/filelock.h
> @@ -120,6 +120,61 @@ DEFINE_EVENT(filelock_lock, flock_lock_inode,
>  		TP_PROTO(struct inode *inode, struct file_lock *fl, int ret),
>  		TP_ARGS(inode, fl, ret));
> =20
> +TRACE_EVENT(filelock_conflict,
> +	TP_PROTO(struct inode *inode, struct file_lock *req,
> +		 struct file_lock *blocker, int ret),
> +
> +	TP_ARGS(inode, req, blocker, ret),
> +
> +	TP_STRUCT__entry(
> +		__field(u64, i_ino)
> +		__field(loff_t, req_start)
> +		__field(loff_t, req_end)
> +		__field(loff_t, blocker_start)
> +		__field(loff_t, blocker_end)
> +		__field(fl_owner_t, req_owner)
> +		__field(fl_owner_t, blocker_owner)
> +		__field(dev_t, s_dev)
> +		__field(pid_t, req_pid)
> +		__field(pid_t, blocker_pid)
> +		__field(unsigned int, req_flags)
> +		__field(unsigned int, blocker_flags)
> +		__field(int, ret)
> +		__field(unsigned char, req_type)
> +		__field(unsigned char, blocker_type)
> +	),
> +
> +	TP_fast_assign(
> +		__entry->s_dev =3D inode->i_sb->s_dev;
> +		__entry->i_ino =3D inode->i_ino;
> +		__entry->req_owner =3D req->c.flc_owner;
> +		__entry->req_pid =3D req->c.flc_pid;
> +		__entry->req_flags =3D req->c.flc_flags;
> +		__entry->req_type =3D req->c.flc_type;
> +		__entry->req_start =3D req->fl_start;
> +		__entry->req_end =3D req->fl_end;
> +		__entry->blocker_owner =3D blocker->c.flc_owner;
> +		__entry->blocker_pid =3D blocker->c.flc_pid;
> +		__entry->blocker_flags =3D blocker->c.flc_flags;
> +		__entry->blocker_type =3D blocker->c.flc_type;
> +		__entry->blocker_start =3D blocker->fl_start;
> +		__entry->blocker_end =3D blocker->fl_end;
> +		__entry->ret =3D ret;
> +	),
> +
> +	TP_printk("dev=3D0x%x:0x%x ino=3D0x%llx req_owner=3D%p req_pid=3D%d req=
_flags=3D%s req_type=3D%s req_start=3D%lld req_end=3D%lld blocker_owner=3D%=
p blocker_pid=3D%d blocker_flags=3D%s blocker_type=3D%s blocker_start=3D%ll=
d blocker_end=3D%lld ret=3D%d",
> +		MAJOR(__entry->s_dev), MINOR(__entry->s_dev), __entry->i_ino,
> +		__entry->req_owner, __entry->req_pid,
> +		show_fl_flags(__entry->req_flags),
> +		show_fl_type(__entry->req_type),
> +		__entry->req_start, __entry->req_end,
> +		__entry->blocker_owner, __entry->blocker_pid,
> +		show_fl_flags(__entry->blocker_flags),
> +		show_fl_type(__entry->blocker_type),
> +		__entry->blocker_start, __entry->blocker_end,
> +		__entry->ret)
> +);
> +
>  #define show_lease_break_flags(val)					\
>  	__print_flags(val, "|",						\
>  		{ LEASE_BREAK_LEASE,		"LEASE" },		\
>=20
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d

Looks reasonable

Reviewed-by: Jeff Layton <jlayton@kernel.org>
