Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267198;
	b=dLKLyyZf2GatYpGB8Odf74A101IM7OABUqc6ImnsXOn8R5ATgFa+8Tch35GHDlgmqA0w
	 q0sJsjARykMjt5S654FuXH2Dl1H7Z6PWGXxU1zO9lT4cCFNEOlh9++b68O9zuuWWgNFcZ
	 P6vbCmMj4NgK0WnQ3EHHJHr+igtMYAMnz3GP64aqBk+FQOkwRJgmLLgwGfTnim0zlZUj4
	 7Gvyx18v4L+l338GVxmxHI+TApcRH1Xgwb1VIqBXu24ktBIdNO2bw5JIv8sJ/oMLqNaWj
	 JEzgzXIIMhSR0uf4j0ZdGiXv36XI5JXLBqG4DLZkw+iATXjDZOZcc+W5lq3vbBjAKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4faezcjp9Xj552tW8PLzNVwj6qK8gzPL4eJo6wWPchU=;
	b=hg7R2JpYs4X8kAQsG0JPecOsd97SxgDzBzxz+cjqVDOMg4+G6aDJ6V3vE6mBwzFo7Qxl
	 7Go92oALhI4XhCLbFsLjU8IjCkaCMDSFdZrL7AjLr5lR1nqIQf/g9Aq9vEceD2jO6w4tT
	 Y9FJnjdGsIFwQ2TJyu+Ijz7f1Y+ucTbk7cLNJY88VVppUXSSUtdH97ZS12V1kDrl6GQKG
	 pwByaopU8Lr9va3wAb9C71GPhO7m57rUhIm1OIECdpySOQh5eQv/juGLxoXIPazBW9H0c
	 P8ebnDS2V1P80pwMMLHzO8cW1RH4hNISViEY7Ul+q9ikB4ZiR2Mnn+WP4+Gsvb0YAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4z2YVhS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF51606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4z2YVhS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664451F01564;
	Mon, 14 Dec 2026 16:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267198;
	bh=4faezcjp9Xj552tW8PLzNVwj6qK8gzPL4eJo6wWPchU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4z2YVhSv2B/PEjL9rHtCVYf2IhV9j5QJ/TXjm5Th+KoX9MWblfq7IWNeP3h/qvPw
	 SXNvAvkiQgcl7eUrws790G5TvJ7x2ggZrfsz0eb9EWvrg3VgAJsZITLtSu3a//RtcB
	 fHzA318/MCNAUSbnzq3lOLcetsfUDimE+XP6W0rQUi1tjW6go8yeYgdzOs98hPIXCY
	 3VtXbHBUHh0RmJCCaz8Dg466n9IGdZVek1XcK5RtpjIC38NcoNBQw2fN2ea39WK4ls
	 h+E2wjHeFykdJQanLYLeFcEBZEL0V9G8e1o1+K5NF4AkKU5CK3QbK2VFDbbXegXgb3
	 pW1QlyoUUkzYA==
Message-ID: <sashiko-outbox-269062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/15] rv: Add KUnit tests for the tlob monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <29fa93f1daa4d3771fd378f9abc6344259af5fba.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <29fa93f1daa4d3771fd378f9abc6344259af5fba.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:53:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rv: uninitialized pointer dereference on parse failure in
  rv_test_tlob()
- [Low] rv: commit message claims two remove-line forms while tlob only
  supports one
--

commit ed476605d413e36a7d29dc247a8527c067497d27
Author: Wen Yang <wen.yang@linux.dev>

rv: Add KUnit tests for the tlob monitor

This commit adds KUnit tests for the tlob monitor's uprobe-line and
remove-line parsers in rv_monitors_test.c.

> Add a test case to the shared rv_monitors_test.c suite for the
> uprobe-line parser: valid lines, malformed paths and offsets including
> negative values, out-of-range thresholds, and both forms of the remove
> line.

[Severity: Low]
Is "both forms of the remove line" accurate?  tlob_parse_remove_line()
only accepts the single "-:NAME" form, and tlob_remove_valid[] only tests
two examples of that syntax.

> diff --git a/kernel/trace/rv/monitors/tlob/tlob_kunit.c b/kernel/trace/rv=
/monitors/tlob/tlob_kunit.c
> new file mode 100644
> index 0000000000000..06b212d1103b1
> --- /dev/null
> +++ b/kernel/trace/rv/monitors/tlob/tlob_kunit.c
> @@ -0,0 +1,151 @@

[ ... ]

> +static void rv_test_tlob(struct kunit *test)
> +{
> +	u64 thr;
> +	char *name, *path;
> +	loff_t start, stop;
> +	char buf[128];
> +	int i, ret;
> +
> +	/* NAME and PATH come back NUL-terminated inside buf. */
> +	strscpy(buf, "p:region /usr/bin/myapp:0x100 0x200 threshold=3D5000",
> +		sizeof(buf));
> +	ret =3D rv_tlob_kunit_ops.parse_uprobe_line(buf, &name, &path,
> +						  &start, &stop, &thr);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +	KUNIT_EXPECT_STREQ(test, name, "region");
> +	KUNIT_EXPECT_STREQ(test, path, "/usr/bin/myapp");
> +
> +	strscpy(buf, "-:region", sizeof(buf));
> +	ret =3D rv_tlob_kunit_ops.parse_remove_line(buf, &name);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +	KUNIT_EXPECT_STREQ(test, name, "region");

[Severity: Low]
Can this dereference uninitialized name and path pointers if
parse_uprobe_line() fails?

tlob_parse_uprobe_line() and tlob_parse_remove_line() only write *name_out
and *path_out on success, and KUNIT_EXPECT_EQ() continues on failure.  If
the first call fails, KUNIT_EXPECT_STREQ() dereferences uninitialized stack
pointers and can oops instead of reporting a clean KUnit failure.

If parse_remove_line() fails after the first call succeeds, name still
points to buf + 2, which strscpy() just overwrote with "-:region", so
KUNIT_EXPECT_STREQ() silently passes.  Using KUNIT_ASSERT_EQ() or guarding
the checks with if (!ret), as the loops below do, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D13
