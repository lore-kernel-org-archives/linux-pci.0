Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854252;
	b=R/D/gmes9kKwwk+7dsQGEsydvM+bf6+8u8V/msE4g52qVV8poqPfKtb9k10lN98oucKy
	 gPzfvIk5XZUtDnX47dctxbaHeS2sTJxZQN65Lw19+i1FsJLZR/Xsshq1BAyZi8jORVRVE
	 isFmwwy9IyRKcK0WHl67Xhz4d1y+xk4Qg/Dtl7kCvixGq1XQPWAhiYrMZlwUwEkxWYtgG
	 fyUXUjO2XUqfBRBcgTrnBfLfZqXE0J10bTy1lblReD+3/vcIXK7VT8/11M5vygab56V32
	 JTTpqY8GxgGrZhWY8IsVymB1zWLm7kIMRzxtJvDlUYOQLl+bpy9Q9nChBj+VFQ6vbpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854252;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=copRXu3aE24x2LPW7cDZz1ULDdUzM9Orzpa70ELIYyE=;
	b=royrUs/ALYhPkY4VoV+pfgNGiqZvW7lMTbP6DcwffR3s/Ylraroo7dkfnLM4VDADsoJh
	 R6/UtJXuCk61hdNxO1d35pBBZZbJcwNVWpxGpcBtR55kBvvQfLe3p+XBL8vq+5K/bMYWf
	 O21zKX8YGYz4VMOKGXjXdtVl0zRwqqwfeIoqLkiQG4Pl+CEJ1O5kDwVEPIG+HvpxUEBl9
	 AGPEgl84/GLNpT6Jc7Oe99xt2PW8pziWsev2WGIUoh/ZM9OdWaibim5RVaelNa2kJ919R
	 a9ERWt9IlVSd3VSQAco86qCSuva4Y71RBVhtpnu00b8CsuUC+MljhwJijpgsvf/KamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="INFK10w/";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658D5606A31A;
	Wed,  9 Dec 2026 22:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=INFK10w/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854252; x=1828390252;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4O3l8JrifT+uqLncOTFiNc0HPi3TPZIW57ePrKrUIwQ=;
  b=INFK10w/W64o5DlHM7WQCe86VTc0GcPYnmP/0gaYwiFTI8Jjc+4tQ4HZ
   O+JKJTNrBxhuyxF7Zrhdorr/7z/ZcAFCc6J4+LYRIO88hpbLjQ90GUJM8
   gVbTc6MNjxGIeZxDObh6wjwQTfMH9B0dpZbFf6t5YhByaqY+5LlghEbO7
   nnqWaQd8Nd4mL6UYlbs0b7GBYKTQl4ujQi1rhHW2BC0VZr+1dD3ljnPXZ
   7LDqW/FtfsOLmXqEvB3k3EbJ5cbp8YaIv+dNUuew8OtIhpVdRGR7ctZXD
   Zy96KeWRYx1uj8Pv3IXaL5a406HVW3LfW+snReRC9NBaFZlgqdUeliD2H
   w==;
X-CSE-ConnectionGUID: q6z/dzQ7R6CgyhBltgMTOQ==
X-CSE-MsgGUID: /sl1PflASzOYMF3Me4zJWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="598753"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="598753"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:52 -0800
X-CSE-ConnectionGUID: CpMuiVGeTOacmSO/9lsD4Q==
X-CSE-MsgGUID: lSt7TcEqSe2o/Sc29fIX8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17360353"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:49 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Cc: Anthony Pighin <anthony.pighin@nokia.com>,
	"Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/6] PCI: Apply optional sizes only while assigning a resource
Date: Thu, 10 Dec 2026 00:10:07 +0200
Message-ID: <20261209221011.2413-5-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
References: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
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

__assign_resources_sorted() applies the optional sizes by enlarging the
resources themselves before it tries to assign them. When the
assignment fails, the resources keep the enlarged size until they are
restored after the failures have already been evaluated, and
reassign_resources_sorted() never restores the size of an unassigned
resource it enlarged. A bridge window with only an optional size, such
as the reserve of an empty hotplug bridge, then has a non-zero size and
its failure is treated as a failure to assign a required resource.

Changing the resource directly would also break an upcoming change
which reprocesses all resources, including those already assigned, to
properly size bridge windows with pci=realloc. Changing an already
assigned resource should only occur through the proper resource API.
Direct changes to any assigned resource can corrupt the resource tree.

Apply the optional size only when assigning the resource and restore
the required size right after the assignment fails. Add a field to
pci_dev_resource that tracks the current alignment, including the
optional size, because it is necessary for sorting the resource list.

Unlike before, the assignment phase with optional sizes can now assign a
resource with its optional size even when building save_head fails. The
resources are then not in the optimal order, so the greedy assignment
may not fill the space in the best possible way. The fallback mode still
gives the required resources priority when needed.

Fixes: 6a5e64c75e82 ("PCI: Add pbus_mem_size_optional() to handle optional sizes")
Link: https://lore.kernel.org/linux-pci/20260727193714.598562-1-anthony.pighin@nokia.com/
Reported-by: Anthony Pighin <anthony.pighin@nokia.com>
Reported-by: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 77 ++++++++++++++++++++++-------------------
 1 file changed, 42 insertions(+), 35 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index c39f5f030104..903625fe6dd9 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -46,6 +46,7 @@ struct pci_dev_resource {
 	resource_size_t end;
 	resource_size_t add_size;
 	resource_size_t add_align;
+	resource_size_t sort_align;
 	unsigned long flags;
 };
 
@@ -84,6 +85,7 @@ int pci_dev_res_add_to_list(struct list_head *head, struct pci_dev *dev,
 	tmp->flags = res->flags;
 	tmp->add_size = add_size;
 	tmp->add_align = add_align;
+	tmp->sort_align = add_align;
 
 	list_add(&tmp->list, head);
 
@@ -358,16 +360,12 @@ static void pdev_sort_resources(struct pci_dev *dev, struct list_head *head)
 		tmp->start = r->start;
 		tmp->end = r->end;
 		tmp->flags = r->flags;
+		tmp->sort_align = r_align;
 
 		/* Fallback is smallest one or list is empty */
 		n = head;
 		list_for_each_entry(dev_res, head, list) {
-			resource_size_t align;
-
-			align = pci_resource_alignment(dev_res->dev,
-							 dev_res->res);
-
-			if (r_align > align) {
+			if (tmp->sort_align > dev_res->sort_align) {
 				n = &dev_res->list;
 				break;
 			}
@@ -412,15 +410,35 @@ static int pci_assign_reassign_one(struct pci_dev *dev, struct resource *res,
 				   struct pci_dev_resource *add_res)
 {
 	int idx = pci_resource_num(dev, res);
-	resource_size_t add_size = add_res->add_size;
-	resource_size_t align = add_res->add_align;
+	resource_size_t add_size, align;
 	int ret;
 
-	if (!resource_assigned(res)) {
-		resource_set_range(res, align, resource_size(res) + add_size);
+	if (!add_res) {
+		if (resource_assigned(res) || !resource_size(res))
+			return 0;
+
 		return pci_assign_resource(dev, idx);
 	}
 
+	add_size = add_res->add_size;
+	align = add_res->add_align;
+
+	if (!resource_assigned(res)) {
+		resource_size_t start = res->start;
+		resource_size_t size = resource_size(res);
+
+		if (size + add_size == 0)
+			return 0;
+
+		resource_set_range(res, align, size + add_size);
+		ret = pci_assign_resource(dev, idx);
+		/* Keep only the required size when the optional size fails */
+		if (ret)
+			resource_set_range(res, start, size);
+
+		return ret;
+	}
+
 	if (!add_size && IS_ALIGNED(res->start, align))
 		return 0;
 
@@ -489,6 +507,7 @@ static void reassign_resources_sorted(struct list_head *realloc_head,
  * assign_requested_resources_sorted() - Satisfy resource requests
  *
  * @head:	Head of the list tracking requests for resources
+ * @add_list:	Head of the list tracking optional resources
  * @fail_head:	Head of the list tracking requests that could not be
  *		allocated
  * @optional:	Assign also optional resources
@@ -497,10 +516,11 @@ static void reassign_resources_sorted(struct list_head *realloc_head,
  * could not be satisfied to the failed_list.
  */
 static void assign_requested_resources_sorted(struct list_head *head,
+					      struct list_head *add_list,
 					      struct list_head *fail_head,
 					      bool optional)
 {
-	struct pci_dev_resource *dev_res;
+	struct pci_dev_resource *dev_res, *addsize_res;
 	struct resource *res;
 	struct pci_dev *dev;
 	bool optional_res;
@@ -512,13 +532,12 @@ static void assign_requested_resources_sorted(struct list_head *head,
 		idx = pci_resource_num(dev, res);
 		optional_res = pci_resource_is_optional(dev, idx);
 
-		if (!resource_size(res))
-			continue;
-
 		if (!optional && optional_res)
 			continue;
 
-		if (pci_assign_resource(dev, idx)) {
+		addsize_res = add_list ? res_to_dev_res(add_list, res) : NULL;
+
+		if (pci_assign_reassign_one(dev, res, addsize_res)) {
 			if (fail_head) {
 				pci_dev_res_add_to_list(fail_head, dev, res,
 							0 /* don't care */,
@@ -623,7 +642,6 @@ static void __assign_resources_sorted(struct list_head *head,
 	struct resource *res;
 	struct pci_dev *dev;
 	unsigned long fail_type;
-	resource_size_t align;
 
 	if (!realloc_head)
 		realloc_head = &dummy_head;
@@ -641,7 +659,7 @@ static void __assign_resources_sorted(struct list_head *head,
 		}
 	}
 
-	/* Update res in head list with add_size in realloc_head list */
+	/* Sort the head list by the alignment including the optional sizes */
 	list_for_each_entry_safe(dev_res, tmp_res, head, list) {
 		res = dev_res->res;
 
@@ -649,18 +667,11 @@ static void __assign_resources_sorted(struct list_head *head,
 		if (!addsize_res)
 			continue;
 
-		res->end += addsize_res->add_size;
-		/*
-		 * There are two kinds of additional resources in the list:
-		 * 1. bridge resource  -- IORESOURCE_STARTALIGN
-		 * 2. SR-IOV resource  -- IORESOURCE_SIZEALIGN
-		 * Here just fix the additional alignment for bridge
-		 */
-		if (!(res->flags & IORESOURCE_STARTALIGN))
+		WARN_ON_ONCE(addsize_res->add_align < dev_res->sort_align);
+		if (addsize_res->add_align <= dev_res->sort_align)
 			continue;
 
-		if (addsize_res->add_align <= res->start)
-			continue;
+		dev_res->sort_align = addsize_res->add_align;
 		/*
 		 * The "head" list is sorted by alignment so resources with
 		 * bigger alignment will be assigned first.  After we
@@ -668,13 +679,8 @@ static void __assign_resources_sorted(struct list_head *head,
 		 * need to reorder the list by alignment to make it
 		 * consistent.
 		 */
-		resource_set_range(res, addsize_res->add_align,
-				   resource_size(res));
-
 		list_for_each_entry(dev_res2, head, list) {
-			align = pci_resource_alignment(dev_res2->dev,
-						       dev_res2->res);
-			if (addsize_res->add_align > align) {
+			if (addsize_res->add_align > dev_res2->sort_align) {
 				list_move_tail(&dev_res->list, &dev_res2->list);
 				break;
 			}
@@ -683,7 +689,8 @@ static void __assign_resources_sorted(struct list_head *head,
 	}
 
 assign:
-	assign_requested_resources_sorted(head, &local_fail_head, true);
+	assign_requested_resources_sorted(head, realloc_head,
+					  &local_fail_head, true);
 
 	/* All non-optional resources assigned? */
 	if (list_empty(&local_fail_head)) {
@@ -742,7 +749,7 @@ static void __assign_resources_sorted(struct list_head *head,
 	pci_dev_res_free_list(&save_head);
 
 	/* Satisfy the must-have resource requests */
-	assign_requested_resources_sorted(head, NULL, false);
+	assign_requested_resources_sorted(head, NULL, NULL, false);
 
 	/* Try to satisfy any additional optional resource requests */
 	if (!list_empty(realloc_head))
-- 
2.47.3

