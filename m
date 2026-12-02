Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214766;
	b=NmCu8CZLnru+kJ+eBNKsySr3TvdC2MLMacJGoAKRgdcYa6jWLOWp8xTRvTH9YTaekVDM
	 5Z1W1KipLUkYL6CLb/GDrCKYhOOAvof/Vl42LfAhcUBicFKKqH2dElP+s3ecpolTH3D8I
	 r1btSIc3PY0x3EXbH1JsPFN3MaW7wuy4u//86NQanYF6pYNkHF/33ZcEZFsDw6ggZOm3r
	 NjaXxt1kmlDPqCtw6aCurGAdpVu7sNeAX59U197NAeh1iIrlh8JpR2/7TmTzVa/ApKWqy
	 EfNcOqsdeFiz1TR+ttBFfSRkOmW7URZqTArBMQgiNoFRZsi6cFtgNkt9TmbbwGqxkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v1rWmUfYpZ9ztT81oGDoFbRl16p9Oj4rFgrxHKNWC4U=;
	b=SJrmkl/rJY3M/WmCRV09TmeStoAKVQru0kVYpkKrPkOX3k9xiZinP+F1w6a+cjYfsGA8
	 fAlldpziZCxsGz8JTrn2mVpQRuo5otoThRI4zZWWeYZtIgKt/MY1NXlR5J23x1hbkOCvT
	 mAPZdayIKfOnRkamG6cGSomEXASchiQdWMcJbvzeXJtuUs4ImI0swo5ggJOfwNqWbAy+T
	 WQOtvh2oFb9q4DK3yUeygW9cIDCUzHk/S6ZFGQXuC5UnVNyJjZfxryv2nXR3XNvEmclEb
	 V+QNqbo0CrYTs+wMjC5/ueQbDNJY1uhBAMXSCzAVE9tq1OVytGR77mCR1EM2QSDkRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLlD7Qmx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2D4606A327;
	Wed,  2 Dec 2026 12:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLlD7Qmx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE851F00893;
	Wed,  2 Dec 2026 12:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214765;
	bh=v1rWmUfYpZ9ztT81oGDoFbRl16p9Oj4rFgrxHKNWC4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DLlD7QmxMKl7LK8VbcT4J/Gb/OW3HZ4ox5pbD74B9czDpivKtO4z9c25mS6oEtT17
	 RGqpJsjNHJmBVYT0BvcrNYPkS4uRoWlMjWY0yojrkVgavYWxdVTap+Cw3FR0IFSRjr
	 xIv9EeWoc341Kuw0gOZ7lUANTppLCZUg5fQqGaHgMs9iVUysulXeLRKrxliCwM7rCr
	 Ua2A7YK6sENl+a/DgVw2ZNI0D/yNkeKqKllwy6CDZ9LTRvtUL13RRyp3RNuQzjK6tv
	 vQ/jJz7/2EAbRQtqizZ30hnnBMJ2MzsszYQnNDEUkm9TElNDs/y0DY/z9MGLWyQNz1
	 r7vVlFylc1wnA==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	x86@kernel.org,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH RFC bpf-next 12/31] bpf: Change get_modules_for_addrs to use struct modules_array
Date: Wed,  2 Dec 2026 13:30:16 +0100
Message-ID: <20261202123035.10335-13-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202123035.10335-1-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Change get_modules_for_addrs to add modules to struct modules_array
object provided by the caller instead of using its own, and return
just zero or error. On error all the modules in the array are released.

It will be used to store modules with inlined instances together
with modules of the functions attached with fprobe in following
change. There's no functional change intended.

Signed-off-by: Jiri Olsa <jolsa@kernel.org>
---
 kernel/trace/bpf_trace.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index a3ac65f2e00c..bd413d45ef2c 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2872,9 +2872,12 @@ static bool has_module(struct modules_array *arr, struct module *mod)
 	return false;
 }
 
-static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u32 addrs_cnt)
+/*
+ * Add modules for @addrs to @arr. On error all the modules in @arr
+ * are released.
+ */
+static int get_modules_for_addrs(struct modules_array *arr, unsigned long *addrs, u32 addrs_cnt)
 {
-	struct modules_array arr = {};
 	u32 i, err = 0;
 
 	for (i = 0; i < addrs_cnt; i++) {
@@ -2884,7 +2887,7 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 		scoped_guard(rcu) {
 			mod = __module_address(addrs[i]);
 			/* Either no module or it's already stored  */
-			if (!mod || has_module(&arr, mod)) {
+			if (!mod || has_module(arr, mod)) {
 				skip_add = true;
 				break; /* scoped_guard */
 			}
@@ -2895,23 +2898,19 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 			continue;
 		if (err)
 			break;
-		err = add_module(&arr, mod);
+		err = add_module(arr, mod);
 		if (err) {
 			module_put(mod);
 			break;
 		}
 	}
 
-	/* We return either err < 0 in case of error, ... */
 	if (err) {
-		kprobe_multi_put_modules(arr.mods, arr.mods_cnt);
-		kfree(arr.mods);
-		return err;
+		kprobe_multi_put_modules(arr->mods, arr->mods_cnt);
+		kfree(arr->mods);
+		memset(arr, 0, sizeof(*arr));
 	}
-
-	/* or number of modules found if everything is ok. */
-	*mods = arr.mods;
-	return arr.mods_cnt;
+	return err;
 }
 
 static int addrs_check_error_injection_list(unsigned long *addrs, u32 cnt)
@@ -3188,6 +3187,7 @@ static int inline_sites_register(struct bpf_kprobe_multi_link *link)
 int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
 {
 	struct inline_sites inlines = {};
+	struct modules_array mods = {};
 	struct bpf_kprobe_multi_link *link = NULL;
 	struct bpf_link_primer link_primer;
 	void __user *ucookies;
@@ -3359,10 +3359,11 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 		       link);
 	}
 
-	err = get_modules_for_addrs(&link->mods, addrs, cnt);
-	if (err < 0)
+	err = get_modules_for_addrs(&mods, addrs, cnt);
+	if (err)
 		goto error_cleanup;
-	link->mods_cnt = err;
+	link->mods = mods.mods;
+	link->mods_cnt = mods.mods_cnt;
 
 	if (inlines.sites_cnt) {
 		err = inline_sites_register(link);
@@ -3388,6 +3389,8 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	return err;
 
 error:
+	kprobe_multi_put_modules(mods.mods, mods.mods_cnt);
+	kfree(mods.mods);
 	kfree(link);
 	kvfree(addrs);
 	kvfree(cookies);
-- 
2.56.1

