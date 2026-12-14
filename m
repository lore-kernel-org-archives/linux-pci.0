Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276945;
	b=Nh8o1uMFtihBnT45tMLl0Rvcn1btAtnU1ZvgyTV2bqI61C70AMqqVmcBUEYRQmjt+VDc
	 R4dCOoEPCWB4zR3L0zCH3UuBOG/YSz1LYcDjmals3dsc3m9iUK2PYOc3mMVJVLMxZcuAC
	 KFpUm6jC2y3UJcU//qWZ16nXFsdv8Y1q2GiuVck8ETFzt6qGHK0v0lIljn0exYVuzeJj+
	 bVB62RTF9ckwRwF3OTtTDhmBYAsdEyIjNAPvjlC9jZ+fBHkinIGi/jMcH7MWTbC5z7Go9
	 uJz0mLLIHrf8pUyEmdOTecHe2hpdBM3poq0C0xRbNXbrLDnaNXz7MqULOQ22agI8ISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276945;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sJK7vMXP7B5+DlZ77NhPsNmSySK2O+8TZQoBUlqBWSY=;
	b=PWeHarmAUYa1kdDO6REuDAdFk/NhRqt59FUe3HeqKnHD3xwJTPxnzygmdIeguq9QcAxE
	 a2k9WkF5iftxc4lt4r3E9B9F6H0ZeTLTNqvbp6FA9sb90lgMPbTmLRY+wToxyxExeKzjm
	 LqSeArg36WqsSm2hWXcUPDpy0UrerEBropNVuA8moMvjV+d5NmZQ/zPRyo62/uWhfayCC
	 jIFt0KcClB2IyF7KVP69t0OlzM+tiRwuTQi8rE0Kjq9Cd9IOS6ocpG9WpSpCMHz8F+iH4
	 y8uKtqyleBOhwrbobPJ9rEhTEMoRe5i5a36k9yOMAvzcGzC8PvHWGP7resy9nxc1XLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxM8MNNk;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6DC606A31D;
	Mon, 14 Dec 2026 19:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A6DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxM8MNNk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276945; x=1828812945;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sJK7vMXP7B5+DlZ77NhPsNmSySK2O+8TZQoBUlqBWSY=;
  b=QxM8MNNkbfd5lEK47MQ3rg0/jkGC3wmIdfmMxPUKy0mycfDhx6p9/z41
   TOC7EKZ9b3tU4gGM7DAGV5RIqHZFSoxT0WNgyRfHSYqi1kxLAlaC85k1c
   BjZy/mUPZ10fF12JQig7LRkqLNW/pEZh8ZshpOYPUAR1ZErWf5kp+CBiL
   u7U86C4BkQH2MxQFLkklRRWvQKkxdaQ4zwMbmgdopqdlIpppJFbd4CaIO
   3dF5n8gBp3guNuL3VEnSif2eLlmFNgm2Wv7PUr2KmNdaLrnweLV34bKZy
   g5VIDkxZHsnOAfSv4rx1lnC4UO5IW5aNrA9qRp5j0bkvZ0pRrFwpqqRdK
   A==;
X-CSE-ConnectionGUID: R2AR8sneTnKrtUa+S5H03Q==
X-CSE-MsgGUID: 5HYPOE/2SJqcVHY+sSIdew==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6334336"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6334336"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:35:44 -0800
X-CSE-ConnectionGUID: GZ9Ot6oyQxCTUiTfhJtyPA==
X-CSE-MsgGUID: FZlO/pEeRv2GhXuU/OKWtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16663193"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:35:37 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	Anthony Pighin <anthony.pighin@nokia.com>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v3 10/16] resource: Rename next_resource() and for_each_resource()
Date: Mon, 14 Dec 2026 21:32:53 +0200
Message-ID: <20261214193310.1954-11-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The names of next_resource() and for_each_resource() do not tell that
they traverse the resource tree. for_each_resource() is also already
used by drbd for its own resources, which prevents making the macro
available outside of resource.c under that name.

Rename next_resource() to resource_tree_next() and for_each_resource()
to resource_tree_for_each().

No functional changes.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/kernel/resource.c b/kernel/resource.c
index ddd89a9f5850..52a6bb1a6e73 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -66,8 +66,8 @@ static DEFINE_RWLOCK(resource_lock);
  * traversal.  If @p is a descendant of @subtree_root, only traverse
  * the subtree under @subtree_root.
  */
-static struct resource *next_resource(struct resource *p, bool skip_children,
-				      struct resource *subtree_root)
+static struct resource *resource_tree_next(struct resource *p, bool skip_children,
+					   struct resource *subtree_root)
 {
 	if (!skip_children && p->child)
 		return p->child;
@@ -86,9 +86,9 @@ static struct resource *next_resource(struct resource *p, bool skip_children,
  * NOTE: '__p' is introduced to avoid shadowing '_p' outside of loop.
  * And it is referenced to avoid unused variable warning.
  */
-#define for_each_resource(_root, _p, _skip_children) \
+#define resource_tree_for_each(_root, _p, _skip_children)			\
 	for (typeof(_root) __root = (_root), __p = _p = __root->child;	\
-	     __p && _p; _p = next_resource(_p, _skip_children, __root))
+	     __p && _p; _p = resource_tree_next(_p, _skip_children, __root))
 
 #ifdef CONFIG_PROC_FS
 
@@ -102,7 +102,7 @@ static void *r_start(struct seq_file *m, loff_t *pos)
 	loff_t l = *pos;
 
 	read_lock(&resource_lock);
-	for_each_resource(root, p, false) {
+	resource_tree_for_each(root, p, false) {
 		if (l-- == 0)
 			break;
 	}
@@ -116,7 +116,7 @@ static void *r_next(struct seq_file *m, void *v, loff_t *pos)
 
 	(*pos)++;
 
-	return (void *)next_resource(p, false, NULL);
+	return (void *)resource_tree_next(p, false, NULL);
 }
 
 static void r_stop(struct seq_file *m, void *v)
@@ -388,7 +388,7 @@ static int find_next_res(struct resource *parent, resource_size_t start,
 
 	read_lock(&resource_lock);
 
-	for_each_resource(parent, p, skip_children) {
+	resource_tree_for_each(parent, p, skip_children) {
 		/* If we passed the resource we are looking for, stop */
 		if (p->start > end) {
 			p = NULL;
@@ -654,7 +654,7 @@ static int __region_intersects(struct resource *parent, resource_size_t start,
 		 * |-- "System RAM" --||-- "CXL Window 0a" --|
 		 */
 		covered = false;
-		for_each_resource(p, dp, false) {
+		resource_tree_for_each(p, dp, false) {
 			if (!resource_overlaps(dp, &res))
 				continue;
 			if (is_type_match(dp, flags, desc)) {
@@ -1870,7 +1870,7 @@ int iomem_map_sanity_check(resource_size_t addr, unsigned long size)
 	int err = 0;
 
 	read_lock(&resource_lock);
-	for_each_resource(&iomem_resource, p, false) {
+	resource_tree_for_each(&iomem_resource, p, false) {
 		/*
 		 * We can probably skip the resources without
 		 * IORESOURCE_IO attribute?
@@ -1919,7 +1919,7 @@ bool resource_is_exclusive(struct resource *root, u64 addr, resource_size_t size
 	struct resource *p;
 
 	read_lock(&resource_lock);
-	for_each_resource(root, p, skip_children) {
+	resource_tree_for_each(root, p, skip_children) {
 		if (p->start >= addr + size)
 			break;
 		if (p->end < addr) {
-- 
2.47.3

