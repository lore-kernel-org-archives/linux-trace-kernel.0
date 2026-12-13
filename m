Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127575;
	b=pUhmC6blKQi/qqTeCPIy5PBFW8PpAyO4MBOCrJFad8Zp4er+RKzQkZOFDfwZHz/p+TRM
	 MJo9fdabrZEhwYWBQsDc7oeOIz7z+bj0OpHEiXgupJsOZKyZAMrWE5fht1gwX4wV1ACQF
	 Lk9vKyWt0RQ7n5fDkyuKKaJORbidrLGByk3K2NkC+EY/4xCneHf6XKzS6ORoF4xIWpEmR
	 B/hkbk3Sq/DcRb9oJ9+lUGvWBDij9PLtTXs3Dye7C8brxpRkGYKEd/QSt571lIXkU5OR9
	 Rc7PK9DlCxItkPP0zyJsKJJXfue9u2FuJyN0RnWHHqove+pCd9zIsnEif+WwOxV1+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W5fFrniPDggMw16zOOU842uO4yC00OeeAClz1gRZK1M=;
	b=H3vkJS48QvrNla6ltNF43FdP5NqKTzZCwNvbd4O0KFFkKxkzs4NEfd2Pi8Q66DOO9AkG
	 JocLg1+UqKmlrV5AptUZc1NafeJvA+/U2Um2fYxg8qdnOOjpWB8/MMGBU6G2uK4fNIxxt
	 LkEno1wHlzeq7jD1+4YuQELxG1W9gPJtVGBBz3YWcfcqzLe2AtDZYIEzryfED5BsDN4Jk
	 D6Ethi4Zs3IO5Q9VMe3BiGJM7fSjD76VYRPU1a/YR/6FbVssT5sKqRwn3KCGuijGQ4Ls/
	 lyJNHw/bV1a8SAy+6X4re4wTnw+HYtabgrlsT6N9BYtHbwP27BFF4KR+TQ7oMPu4iEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n14dMSF8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D32606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n14dMSF8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3441F00936;
	Sun, 13 Dec 2026 02:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797127575;
	bh=W5fFrniPDggMw16zOOU842uO4yC00OeeAClz1gRZK1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n14dMSF8Wb8QpVq3d/c+vahjiFpmM3Q9RlucMV7G/X0jsBmJboMIPGX21IOXISEed
	 /BsIf/zu6TjX6U15QpR2I9+Q+HAvlKDy01oAO4GDhC24oZM/g9M353V1AlZqVnRyDc
	 KBxWMo2fbjhw7TGzMvNHbb88VdV32jbeBQgik8coWqPghTx3UFlAb2o/oK6QnS3xhW
	 OrpmoJuRnHw1bQmO7i+zAsL85aFIqwILrwozr+teVfrBQ6XZdQARxE4cvqRcumHTl+
	 5eBNt6eCl/qXToUXqH+WR777F9nAJOKDUMCeaPxk4AG95Jc7g+zhZ5JQHfLORNX+qE
	 QgrtzlIgOtq/w==
Message-ID: <sashiko-outbox-266201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracefs: Avoid racy redundant owner updates in
 permission checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261213015441.3072547-1-listout@listout.xyz>
References: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
 <20261213015441.3072547-1-listout@listout.xyz>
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
Date: Sun, 13 Dec 2026 02:06:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracefs: incomplete KCSAN fix in set_tracefs_inode_owner()
  and unmarked fields
- [Low] tracefs: READ_ONCE() on kuid_t/kgid_t triggers SMP Alpha sparse
  warnings
--

commit 898284cdeb14d51da9ef732d3e098686f3b12ce5
Author: Brahmajit Das <bdas@suse.de>

tracefs: Avoid racy redundant owner updates in permission checks

This commit skips writing inode->i_uid and inode->i_gid in
set_tracefs_inode_owner() when the owner is unchanged, and wraps the
uid and gid accesses in that function with READ_ONCE() and WRITE_ONCE().

> diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> index 8412a661a147c..19e936108579d 100644
> --- a/fs/tracefs/inode.c
> +++ b/fs/tracefs/inode.c
> @@ -157,8 +157,13 @@ static void set_tracefs_inode_owner(struct inode *in=
ode)
>  	kuid_t uid;
>  	kgid_t gid;
> =20
> -	uid =3D root_inode->i_uid;
> -	gid =3D root_inode->i_gid;
> +	/*
> +	 * This runs from ->permission() and ->getattr() without any lock,
> +	 * so the owner of any of these inodes can be read and updated
> +	 * concurrently by other callers and by the VFS.
> +	 */
> +	uid =3D READ_ONCE(root_inode->i_uid);
> +	gid =3D READ_ONCE(root_inode->i_gid);

[Severity: Low]
Will passing kuid_t and kgid_t structs directly to READ_ONCE() trigger
sparse warnings on CONFIG_SMP Alpha?

On SMP Alpha, __READ_ONCE() casts the loaded value via (typeof(x))__x,
which makes sparse emit cast-to/from-non-scalar warnings on struct types.

Reading the scalar .val member with READ_ONCE() and wrapping it with
KUIDT_INIT() or KGIDT_INIT() (and writing .val with WRITE_ONCE()) avoids
this, as done in ef179363b043 ("kernfs: avoid READ_ONCE() on a kgid_t in
kernfs_new_node()").

> @@ -172,21 +177,24 @@ static void set_tracefs_inode_owner(struct inode *i=
node)
>  		root_inode =3D d_inode(root_inode->i_sb->s_root);
> =20
>  		if (!(rti->flags & TRACEFS_UID_PERM_SET))
> -			uid =3D root_inode->i_uid;
> +			uid =3D READ_ONCE(root_inode->i_uid);
> =20
>  		if (!(rti->flags & TRACEFS_GID_PERM_SET))
> -			gid =3D root_inode->i_gid;
> +			gid =3D READ_ONCE(root_inode->i_gid);
>  	}
> =20
>  	/*
>  	 * If this inode has never been referenced, then update
> -	 * the permissions to the superblock.
> +	 * the permissions to the superblock. Only store when the
> +	 * owner actually changes.
>  	 */
> -	if (!(ti->flags & TRACEFS_UID_PERM_SET))
> -		inode->i_uid =3D uid;
> +	if (!(ti->flags & TRACEFS_UID_PERM_SET) &&
> +	    !uid_eq(READ_ONCE(inode->i_uid), uid))
> +		WRITE_ONCE(inode->i_uid, uid);
> =20
> -	if (!(ti->flags & TRACEFS_GID_PERM_SET))
> -		inode->i_gid =3D gid;
> +	if (!(ti->flags & TRACEFS_GID_PERM_SET) &&
> +	    !gid_eq(READ_ONCE(inode->i_gid), gid))
> +		WRITE_ONCE(inode->i_gid, gid);
>  }

[Severity: Medium]
Does guarding WRITE_ONCE() on a value change eliminate the reported
KCSAN data race?

With default CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY=3Dy, skip_report()
already ignores same-value rewrites.  Once a remount or root chown
changes the owner, set_tracefs_inode_owner() still does a lockless
WRITE_ONCE() while VFS paths perform unmarked plain reads:

CPU0                                CPU1
tracefs_permission()                vfs_unlink()
  set_tracefs_inode_owner()           may_delete_dentry()
    WRITE_ONCE(inode->i_gid, gid)       HAS_UNMAPPED_ID()
                                          i_gid_into_vfsgid()  <-- data race
                                      inode_lock(target)

KCSAN still reports a data race when a marked WRITE_ONCE() changes a
value observed by an unmarked plain read such as i_gid_into_vfsgid().

Companion accesses in this protocol also remain unmarked: rti->flags and
ti->flags are plain reads here racing with plain read-modify-write
updates in tracefs_setattr() and tracefs_apply_options().

Similarly, tracefs_apply_options() writes i_uid and i_gid without
inode_lock or WRITE_ONCE(), and creation paths such as
tracefs_create_file() plain-read the parent's i_uid and i_gid.

Finally, the commit message mentions a chown of an events root, but
eventfs directories use eventfs_dir_inode_operations, which has no
.permission or .getattr callback and never calls
set_tracefs_inode_owner().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213015441.3072=
547-1-listout@listout.xyz?part=3D1
