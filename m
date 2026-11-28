Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946943;
	b=t3kMdcF25nMsdvl/xOhHRDtF+CztuWvq6WJ/Yhc8weiZFwuION4l9duMQgUZPxH5/lcd
	 k8bJC0Q4DpbbNuzXoS/fmJ1sVK3AoRULkMbZbz1VanU8csV/NBBnqBLbWlTaAqCV012ca
	 0OidR7dwi9dZ7Am1Gy9jAcl9p9oWAWypJAlxGA34FE9RciQqlvTY/f+Ctzh5ocSWLl5/C
	 UmCjxTAj7ew1Dpse+2d6dRNwFD4iLwCF7onLT7RnY7DWPdf3Ik2+i0Dra6L7uHwo1znfW
	 wXp0q1lMwhgrXHklrYtwqT6N6505AMJZQ7S6SHeDdt6ecrwHrHvGKKB57yzK6C9aD5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ssWZxlpz3LTtuGTr+2j0nxgjMGewB8jMScB2bRcXgZY=;
	b=nAFOGQzTTEJtpF2FWJt3uXMHez3tUZBH1gxFSmJlZVTjCWzIqlpxc5drK3M2Sa+LtIde
	 HsSLd9M4IBF3y/zosj24KQsWhlVeaf3D53BgRu1NQwsIy/Bt0+f4u4qeHkdc408eXX34h
	 VejD/JluX/9wqO4rTcFyTOf0SvWxg2r4jsbCNfFcRkQ7zTpEffhlf4hArQ9oFlLU8jnmM
	 G6Cf2X7sGnj8yFshFDKlxPJn8HBABoGE5+u9NzE/7XVpfSVCMaC1hjTFQZUtuG9FzeG4W
	 2rAjDEnNPo7lIaoaJGuisFnB4uokKmih/9m1rXP8efSdw4FcsORYORleteOCPPD5BrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3yXIGPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B636606A323;
	Sun, 29 Nov 2026 10:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3yXIGPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9881F00899;
	Sun, 29 Nov 2026 10:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946943;
	bh=ssWZxlpz3LTtuGTr+2j0nxgjMGewB8jMScB2bRcXgZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y3yXIGPyonDIdUECLwVDgLSMWVUiOMZvKD3paa5htH+RO1wtnSXskAKdyAces3wF1
	 zYdFjwelbyLUMpMeLnLOlK/SqWqZpnv7HfU2Fysg9TY7rP9tthORk7LjKJ1q5gdtmX
	 cuGxPgRmGDW1jasZpI4aPyfRZYrmSZ+e/hHcMg0fdXEzwh6Q1EF4PotBBjABaH7q0v
	 51aZ++kwlKlY+NaN53+s/bvHzOPgsijRLpAIxUD+YH9iU5xNQLU51+we3NpEscdGck
	 2vm65LD+VTKUn7iv3wnoBHVE7W86v6t+jRkOk82dr/yIImz89Ys+QOg3RPhv6xe7n4
	 UCJ9ui4hznA7A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: snambakam@microsoft.com, Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Andrew Morton <akpm@linux-foundation.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v2 1/5] bootconfig: Add multi-config ID helpers and xbc_init_configs() support
Date: Sat, 28 Nov 2026 01:16:21 +0000
Message-ID: <20261128011620.54399-2-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261128011620.54399-1-mhiramat@kernel.org>
References: <20261128011620.54399-1-mhiramat@kernel.org>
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

To allow bundling multiple bootconfig files in a single initrd (such as
in a Unified Kernel Image) and selecting a subset at boot, each attached
config needs an identifier and the parser must be able to merge multiple
selected configs into the XBC tree.

Store each named block's identifier as an in-band first-line comment
("#BOOTCONFIG-ID: <id>\n") rather than changing the 20-byte trailer
footer, keeping checksum and size framing unchanged. Restrict IDs to
1..31 bytes matching [A-Za-z_][A-Za-z0-9_.-]* so leading digits remain
unambiguously reserved for 0-based index selection and "," / "+" remain
available for command-line list syntax. Track the ID length in
struct xbc_config so xbc_parse_id_header() never needs to mutate initrd
or rodata memory in place.

Because struct xbc_node stores a 15-bit offset into a single xbc_data
buffer, xbc_init_configs() pre-calculates the combined size of all
enabled configs (up to XBC_DATA_MAX) and allocates xbc_data once without
realloc. Each config slice is separated by a NUL byte and parsed with a
fresh last_parent and brace_index so comments, quotes, and unclosed
braces cannot bleed across files, while any parse error offset is mapped
back to the offending config index and file-local byte offset.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Track each open brace's source position in open_brace_pos[] so an
   unclosed brace on a reopened key reports the offending config index
   and offset instead of blaming the earlier config that first defined
   the key.

 include/linux/bootconfig.h                  |  29 ++
 lib/bootconfig.c                            | 362 ++++++++++++++++++--
 tools/bootconfig/include/linux/bootconfig.h |   4 +
 tools/bootconfig/main.c                     |   2 -
 4 files changed, 360 insertions(+), 37 deletions(-)

diff --git a/include/linux/bootconfig.h b/include/linux/bootconfig.h
index f745068c07cd..899cb7ac6b64 100644
--- a/include/linux/bootconfig.h
+++ b/include/linux/bootconfig.h
@@ -31,6 +31,21 @@ bool __init cmdline_has_extra_options(void);
 #define BOOTCONFIG_FOOTER_SIZE	\
 	(sizeof(uint32_t) * 2 + BOOTCONFIG_MAGIC_LEN)
 
+#define BOOTCONFIG_ID_PREFIX		"#BOOTCONFIG-ID: "
+#define BOOTCONFIG_ID_PREFIX_LEN	16
+/* Maximum length of bootconfig ID including NUL */
+#define BOOTCONFIG_ID_MAX		32
+/* Maximum number of stacked bootconfig files in initrd */
+#define XBC_CONFIG_MAX			32
+
+struct xbc_config {
+	const char *name;
+	size_t name_len;
+	const char *data;
+	size_t size;
+	bool enabled;
+};
+
 /**
  * xbc_calc_checksum() - Calculate checksum of bootconfig
  * @data: Bootconfig data.
@@ -322,6 +337,20 @@ static inline int __init xbc_node_compose_key(struct xbc_node *node,
 
 /* XBC node initializer */
 int __init xbc_init(const char *buf, size_t size, const char **emsg, int *epos);
+int __init xbc_init_configs(const struct xbc_config *cfgs, int count,
+			    const char **emsg, int *epos, int *err_idx);
+
+/* Multi-config ID and selection helpers */
+bool __init xbc_valid_id(const char *id, size_t len);
+int __init xbc_parse_id_header(const char *data, size_t size,
+			       struct xbc_config *cfg);
+int __init __xbc_enable_configs(struct xbc_config *cfgs, int count,
+				const char *spec, bool *seeded, bool warn);
+static inline int __init xbc_enable_configs(struct xbc_config *cfgs, int count,
+					    const char *spec, bool *seeded)
+{
+	return __xbc_enable_configs(cfgs, count, spec, seeded, true);
+}
 
 /* XBC node and size information */
 int __init xbc_get_info(int *node_size, size_t *data_size);
diff --git a/lib/bootconfig.c b/lib/bootconfig.c
index 9ae9a215b1da..cd5180a49117 100644
--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -179,6 +179,7 @@ static struct xbc_node *last_parent __initdata;
 static const char *xbc_err_msg __initdata;
 static int xbc_err_pos __initdata;
 static int open_brace[XBC_DEPTH_MAX] __initdata;
+static char *open_brace_pos[XBC_DEPTH_MAX] __initdata;
 static int brace_index __initdata;
 
 #ifdef __KERNEL__
@@ -740,12 +741,14 @@ static char *skip_spaces_until_newline(char *p)
 	return p;
 }
 
-static int __init __xbc_open_brace(char *p)
+static int __init __xbc_open_brace(char *key_pos, char *p)
 {
 	/* Push the last key as open brace */
 	if (brace_index >= XBC_DEPTH_MAX)
 		return xbc_parse_error("Exceed max depth of braces", p);
-	open_brace[brace_index++] = xbc_node_index(last_parent);
+	open_brace[brace_index] = xbc_node_index(last_parent);
+	open_brace_pos[brace_index] = key_pos;
+	brace_index++;
 
 	return 0;
 }
@@ -985,6 +988,7 @@ static int __init xbc_parse_key(char **k, char *n)
 
 static int __init xbc_open_brace(char **k, char *n)
 {
+	char *pos = skip_spaces(*k);
 	int ret;
 
 	ret = __xbc_parse_keys(*k);
@@ -992,7 +996,7 @@ static int __init xbc_open_brace(char **k, char *n)
 		return ret;
 	*k = n;
 
-	return __xbc_open_brace(n - 1);
+	return __xbc_open_brace(pos, n - 1);
 }
 
 static int __init xbc_close_brace(char **k, char *n)
@@ -1034,13 +1038,6 @@ static int __init xbc_verify_tree(void)
 	size_t len, wlen;
 	struct xbc_node *n, *m;
 
-	/* Brace closing */
-	if (brace_index) {
-		n = &xbc_nodes[open_brace[brace_index - 1]];
-		return xbc_parse_error("Brace is not closed",
-					xbc_node_get_data(n));
-	}
-
 	/* Empty tree */
 	if (xbc_node_num == 0) {
 		xbc_parse_error("Empty config", xbc_data);
@@ -1085,13 +1082,14 @@ static int __init xbc_verify_tree(void)
 }
 
 /* Need to setup xbc_data and xbc_nodes before call this. */
-static int __init xbc_parse_tree(void)
+static int __init xbc_parse_tree(char *data, size_t size)
 {
 	char *p, *q;
 	int ret = 0, c;
 
 	last_parent = NULL;
-	p = xbc_data;
+	brace_index = 0;
+	p = data;
 	do {
 		q = strpbrk(p, "{}=+;:\n#");
 		if (!q) {
@@ -1134,12 +1132,217 @@ static int __init xbc_parse_tree(void)
 	} while (!ret);
 
 	if (!ret) {
-		while (p < xbc_data + xbc_data_size - 1 && *p == '\0')
+		while (p < data + size && *p == '\0')
 			p++;
-		if (p < xbc_data + xbc_data_size - 1)
+		if (p < data + size)
 			ret = xbc_parse_error("Unexpected data after null character", p);
 	}
 
+	if (!ret && brace_index)
+		ret = xbc_parse_error("Brace is not closed",
+				      open_brace_pos[brace_index - 1]);
+
+	return ret;
+}
+
+/**
+ * xbc_valid_id() - Validate a bootconfig identifier string
+ * @id: Identifier string (not required to be NUL-terminated)
+ * @len: Length of @id in bytes
+ *
+ * A valid bootconfig ID has length 1..BOOTCONFIG_ID_MAX - 1, starts with an
+ * ASCII letter or underscore (digits are reserved for index numbers), and
+ * contains only ASCII letters, digits, '_', '-', or '.'.
+ *
+ * Return: true if @id is valid, false otherwise.
+ */
+bool __init xbc_valid_id(const char *id, size_t len)
+{
+	size_t i;
+
+	if (!id || len == 0 || len >= BOOTCONFIG_ID_MAX)
+		return false;
+
+	if (!(('a' <= id[0] && id[0] <= 'z') ||
+	      ('A' <= id[0] && id[0] <= 'Z') ||
+	      id[0] == '_'))
+		return false;
+
+	for (i = 1; i < len; i++) {
+		char c = id[i];
+
+		if (!(('a' <= c && c <= 'z') ||
+		      ('A' <= c && c <= 'Z') ||
+		      ('0' <= c && c <= '9') ||
+		      c == '_' || c == '-' || c == '.'))
+			return false;
+	}
+
+	return true;
+}
+
+/**
+ * xbc_parse_id_header() - Parse optional #BOOTCONFIG-ID header from a block
+ * @data: Bootconfig block buffer (may have trailing NUL padding)
+ * @size: Size of @data in bytes
+ * @cfg: Output descriptor to populate
+ *
+ * Strip trailing NUL padding from @data and check if line 1 starts with
+ * "#BOOTCONFIG-ID: <id>\n". If present, validate <id> and point @cfg->name
+ * at <id> with @cfg->name_len set, and @cfg->data past the newline.
+ * Otherwise set @cfg->name to "" (@cfg->name_len = 0) and @cfg->data to @data.
+ *
+ * Return: 0 on success, or -EINVAL if a malformed ID header is present.
+ */
+int __init xbc_parse_id_header(const char *data, size_t size,
+			       struct xbc_config *cfg)
+{
+	const char *id, *nl;
+
+	while (size > 0 && data[size - 1] == '\0')
+		size--;
+
+	cfg->enabled = false;
+	if (size >= BOOTCONFIG_ID_PREFIX_LEN &&
+	    !memcmp(data, BOOTCONFIG_ID_PREFIX, BOOTCONFIG_ID_PREFIX_LEN)) {
+		id = data + BOOTCONFIG_ID_PREFIX_LEN;
+		nl = memchr(id, '\n', size - BOOTCONFIG_ID_PREFIX_LEN);
+		if (!nl || !xbc_valid_id(id, nl - id))
+			return -EINVAL;
+		cfg->name = id;
+		cfg->name_len = nl - id;
+		cfg->data = nl + 1;
+		cfg->size = size - (size_t)(cfg->data - data);
+	} else {
+		cfg->name = "";
+		cfg->name_len = 0;
+		cfg->data = data;
+		cfg->size = size;
+	}
+
+	return 0;
+}
+
+static int __init xbc_parse_index(const char *p, size_t len)
+{
+	unsigned int idx = 0;
+	size_t i;
+
+	for (i = 0; i < len; i++) {
+		if (p[i] < '0' || p[i] > '9')
+			return -EINVAL;
+		idx = idx * 10 + (p[i] - '0');
+		if (idx >= XBC_CONFIG_MAX)
+			return -ERANGE;
+	}
+
+	return (int)idx;
+}
+
+/**
+ * __xbc_enable_configs() - Update enabled flags on bootconfig entries from spec
+ * @cfgs: Array of bootconfig descriptors
+ * @count: Number of entries in @cfgs
+ * @spec: Selection spec (NULL for default, "" to clear, "[+]<id_or_idx>,...")
+ * @seeded: Tracks whether a prior selection has already been applied
+ * @warn: If true, log pr_err() when a requested ID or index is not found
+ *
+ * Update @cfgs[i].enabled according to @spec:
+ * - NULL: clears all entries and enables @cfgs[0] (default).
+ * - "": clears all entries.
+ * - "+...": keeps existing enabled flags (seeding @cfgs[0] if !*@seeded),
+ *   then enables listed IDs/indices.
+ * - "<id_or_idx>,...": clears all entries, then enables listed IDs/indices.
+ *
+ * An empty comma-separated token selects @cfgs[0]. Numeric tokens select by
+ * 0-based index; identifier tokens match @cfgs[i].name.
+ *
+ * Return: 0 if all requested entries matched, or -ENOENT if any was missing.
+ */
+int __init __xbc_enable_configs(struct xbc_config *cfgs, int count,
+				const char *spec, bool *seeded, bool warn)
+{
+	const char *p, *comma;
+	int i, idx, ret = 0;
+	size_t len;
+
+	if (!spec) {
+		for (i = 0; i < count; i++)
+			cfgs[i].enabled = false;
+		if (count > 0)
+			cfgs[0].enabled = true;
+		if (seeded)
+			*seeded = true;
+		return 0;
+	}
+
+	if (*spec == '\0') {
+		for (i = 0; i < count; i++)
+			cfgs[i].enabled = false;
+		if (seeded)
+			*seeded = true;
+		return 0;
+	}
+
+	if (*spec == '+') {
+		spec++;
+		if ((!seeded || !*seeded) && count > 0)
+			cfgs[0].enabled = true;
+		if (seeded)
+			*seeded = true;
+		if (*spec == '\0')
+			return 0;
+	} else {
+		for (i = 0; i < count; i++)
+			cfgs[i].enabled = false;
+		if (seeded)
+			*seeded = true;
+	}
+
+	p = spec;
+	while (1) {
+		comma = strchr(p, ',');
+		len = comma ? (size_t)(comma - p) : strlen(p);
+		if (len == 0) {
+			if (count > 0) {
+				cfgs[0].enabled = true;
+			} else {
+				if (warn)
+					pr_err("bootconfig: default config not found\n");
+				ret = -ENOENT;
+			}
+		} else if (p[0] >= '0' && p[0] <= '9') {
+			idx = xbc_parse_index(p, len);
+			if (idx >= 0 && idx < count) {
+				cfgs[idx].enabled = true;
+			} else {
+				if (warn)
+					pr_err("bootconfig: '%.*s' not found\n",
+					       (int)len, p);
+				ret = -ENOENT;
+			}
+		} else {
+			bool matched = false;
+
+			for (i = 0; i < count; i++) {
+				if (cfgs[i].name_len == len &&
+				    !memcmp(cfgs[i].name, p, len)) {
+					cfgs[i].enabled = true;
+					matched = true;
+				}
+			}
+			if (!matched) {
+				if (warn)
+					pr_err("bootconfig: '%.*s' not found\n",
+					       (int)len, p);
+				ret = -ENOENT;
+			}
+		}
+		if (!comma)
+			break;
+		p = comma + 1;
+	}
+
 	return ret;
 }
 
@@ -1161,49 +1364,84 @@ void __init xbc_exit(void)
 	brace_index = 0;
 }
 
+static size_t __init xbc_config_slice_size(const struct xbc_config *cfg)
+{
+	if (!cfg->enabled || !cfg->data || cfg->size == 0)
+		return 0;
+
+	return cfg->size + (cfg->data[cfg->size - 1] != '\0' ? 1 : 0);
+}
+
 /**
- * xbc_init() - Parse given XBC file and build XBC internal tree
- * @data: The boot config text original data
- * @size: The size of @data
+ * xbc_init_configs() - Parse enabled XBC configs and build XBC internal tree
+ * @cfgs: Array of bootconfig descriptors
+ * @count: Number of entries in @cfgs
  * @emsg: A pointer of const char * to store the error message
- * @epos: A pointer of int to store the error position
+ * @epos: A pointer of int to store the error position (local to failing config)
+ * @err_idx: If non-NULL, set to index in @cfgs of the failing config on error
  *
- * This parses the boot config text in @data. @size must be smaller
- * than XBC_DATA_MAX.
- * Return the number of stored nodes (>0) if succeeded, or -errno
- * if there is any error.
- * In error cases, @emsg will be updated with an error message and
- * @epos will be updated with the error position which is the byte offset
- * of @buf. If the error is not a parser error, @epos will be -1.
+ * Concatenate all enabled entries in @cfgs into a single buffer of at most
+ * XBC_DATA_MAX bytes and parse each slice into the XBC tree.
+ * Return the number of stored nodes (>0) if succeeded, or -errno on error.
  */
-int __init xbc_init(const char *data, size_t size, const char **emsg, int *epos)
+int __init xbc_init_configs(const struct xbc_config *cfgs, int count,
+			    const char **emsg, int *epos, int *err_idx)
 {
-	int ret;
+	size_t total_size = 0, slice_size;
+	int i, ret = 0;
+	char *dst;
 
 	if (epos)
 		*epos = -1;
+	if (err_idx)
+		*err_idx = -1;
 
 	if (xbc_data) {
 		if (emsg)
 			*emsg = "Bootconfig is already initialized";
 		return -EBUSY;
 	}
-	if (size > XBC_DATA_MAX || size == 0) {
+
+	for (i = 0; i < count; i++) {
+		if (!cfgs[i].enabled || !cfgs[i].data || cfgs[i].size == 0)
+			continue;
+		if (cfgs[i].size > XBC_DATA_MAX) {
+			if (emsg)
+				*emsg = "Config data is too big";
+			return -ERANGE;
+		}
+		slice_size = xbc_config_slice_size(&cfgs[i]);
+		if (slice_size > XBC_DATA_MAX - total_size) {
+			if (emsg)
+				*emsg = "Config data is too big";
+			return -ERANGE;
+		}
+		total_size += slice_size;
+	}
+
+	if (total_size == 0) {
 		if (emsg)
-			*emsg = size ? "Config data is too big" :
-				"Config data is empty";
+			*emsg = "Config data is empty";
 		return -ERANGE;
 	}
 
-	xbc_data = xbc_alloc_mem(size + 1);
+	xbc_data = xbc_alloc_mem(total_size);
 	if (!xbc_data) {
 		if (emsg)
 			*emsg = "Failed to allocate bootconfig data";
 		return -ENOMEM;
 	}
-	memcpy(xbc_data, data, size);
-	xbc_data[size] = '\0';
-	xbc_data_size = size + 1;
+
+	dst = xbc_data;
+	for (i = 0; i < count; i++) {
+		slice_size = xbc_config_slice_size(&cfgs[i]);
+		if (!slice_size)
+			continue;
+		memcpy(dst, cfgs[i].data, cfgs[i].size);
+		dst[slice_size - 1] = '\0';
+		dst += slice_size;
+	}
+	xbc_data_size = total_size;
 
 	xbc_nodes = xbc_alloc_mem(sizeof(struct xbc_node) * XBC_NODE_MAX);
 	if (!xbc_nodes) {
@@ -1213,7 +1451,17 @@ int __init xbc_init(const char *data, size_t size, const char **emsg, int *epos)
 		return -ENOMEM;
 	}
 
-	ret = xbc_parse_tree();
+	dst = xbc_data;
+	for (i = 0; i < count; i++) {
+		slice_size = xbc_config_slice_size(&cfgs[i]);
+		if (!slice_size)
+			continue;
+		ret = xbc_parse_tree(dst, cfgs[i].size);
+		if (ret < 0)
+			break;
+		dst += slice_size;
+	}
+
 	if (!ret)
 		ret = xbc_verify_tree();
 #ifndef __KERNEL__
@@ -1222,6 +1470,23 @@ int __init xbc_init(const char *data, size_t size, const char **emsg, int *epos)
 #endif
 
 	if (ret < 0) {
+		if (xbc_err_pos >= 0) {
+			size_t off = 0;
+
+			for (i = 0; i < count; i++) {
+				slice_size = xbc_config_slice_size(&cfgs[i]);
+				if (!slice_size)
+					continue;
+				if ((size_t)xbc_err_pos >= off &&
+				    (size_t)xbc_err_pos < off + slice_size) {
+					if (err_idx)
+						*err_idx = i;
+					xbc_err_pos -= (int)off;
+					break;
+				}
+				off += slice_size;
+			}
+		}
 		if (epos)
 			*epos = xbc_err_pos;
 		if (emsg)
@@ -1233,3 +1498,30 @@ int __init xbc_init(const char *data, size_t size, const char **emsg, int *epos)
 
 	return ret;
 }
+
+/**
+ * xbc_init() - Parse given XBC file and build XBC internal tree
+ * @data: The boot config text original data
+ * @size: The size of @data
+ * @emsg: A pointer of const char * to store the error message
+ * @epos: A pointer of int to store the error position
+ *
+ * This parses the boot config text in @data. @size must be smaller
+ * than XBC_DATA_MAX.
+ * Return the number of stored nodes (>0) if succeeded, or -errno
+ * if there is any error.
+ * In error cases, @emsg will be updated with an error message and
+ * @epos will be updated with the error position which is the byte offset
+ * of @buf. If the error is not a parser error, @epos will be -1.
+ */
+int __init xbc_init(const char *data, size_t size, const char **emsg, int *epos)
+{
+	struct xbc_config cfg = {
+		.name = "",
+		.data = data,
+		.size = size,
+		.enabled = true,
+	};
+
+	return xbc_init_configs(&cfg, 1, emsg, epos, NULL);
+}
diff --git a/tools/bootconfig/include/linux/bootconfig.h b/tools/bootconfig/include/linux/bootconfig.h
index 6784296a0692..ac26cf8cbf8b 100644
--- a/tools/bootconfig/include/linux/bootconfig.h
+++ b/tools/bootconfig/include/linux/bootconfig.h
@@ -49,6 +49,10 @@ static inline char *strim(char *s)
 #define __init
 #define __initdata
 
+#ifndef pr_err
+#define pr_err(fmt, ...) fprintf(stderr, fmt, ##__VA_ARGS__)
+#endif
+
 #include "../../../../include/linux/bootconfig.h"
 
 #endif
diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index c85e58fcb6b0..6f68e02f6385 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -15,8 +15,6 @@
 
 #include <linux/bootconfig.h>
 
-#define pr_err(fmt, ...) fprintf(stderr, fmt, ##__VA_ARGS__)
-
 static void show_xbc_error(const char *data, const char *msg, int pos)
 {
 	int lin = 1, col, i;
-- 
2.43.0

