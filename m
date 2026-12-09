Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854260;
	b=JcdpyUPVZIQjWqTehLfh7bflj3EK+B8SUX4BC79X8bBqmTZabHMtywJwyBnnlsXXo3qH
	 ptr4mJfwxxuR+jfBqZsFsBo+8oJ9ZZEFq2A41dSplGnQOVChuJ0+cAYP7TL0x2tgKBjMj
	 qgV0lHJQAk/iY3HGb/V17QiSZDOlm3O2dyw62Ioi4v4TP20xXSwk+vRil4GVfrQIJgQqO
	 2kpf1s4MioJ4FIstfYBJiE3Gw4e/DqT3AhlFedBj3gilFqThmCLD8gBxc2wGu4tO+Dcvm
	 922ddGz5pno+Q/4Pc6pBUUAX/cGt8FPK/MjN7OPjuu/KwhUShnWKCet971jpqViykew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854260;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4SXRbNHPHTQq6VbwwkjbjreIFIj5cs7d/Dcab7k5PIc=;
	b=5kFHVw7kpscCUbSBwLjRpJ6MAOAufF0l2jr9NBglwQcDNg7htlUtpIjulXrrSOGjCnTa
	 jcOe/jFvPyerKE3dvSCLRB6J8M66lgLhoM7/xximXdJuc8JX2YLP5fyjSTedmGbUoWqCy
	 y8qZvCRFb4jjXSBHcFV5qxBtAJUSb1BQMECV8g409p6hbSGOnadQV5yXwa6kDZ9dYWf3g
	 +6J46Zhm694JNL5IxllDdFmt0qDQAQQtwNVf52uV/o+U1l/7Vq37drH7LUuI9QUtUuiW+
	 ZL+9kbmr3E//eRI2m32QYMcf6WdeXSm+Qmh2p3eeZcboTvbfzxZvbWX0jwQFHzbeYJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QYwC/C5f";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483F7606A31A;
	Wed,  9 Dec 2026 22:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYwC/C5f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854260; x=1828390260;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GyrlZTYhje9VWfdBGlka2hjg3Ya1oGbRgKQRpHGjBXU=;
  b=QYwC/C5fiiJzVKb7l95BqqI1Wc2SneWbb/J9JrqxIRIlopgw5Qt4epax
   Snu9cHVhJhW4pMdgCHpRpSy2umNp08BirrvaJ6RQ6AN6nev/jY/fEEiW3
   QXyMr0sZa49ZBU7EjSW4zsD8RFM7QG4tU/DuBPtnoXk9DYT+DCemmeG3L
   b6khgDlHdZO4V1rVQwhRcD05xqS1l0vChFu2SVEfCygGh6GVAUCf83iPI
   ZdyuRIvR/P07FhJjwOLY78XfXeJcVtDD9nJQy6U5nJKI/tib6XBfo1Xbe
   JbXWWiYeUYlj0MwYg+2BOv9rmFAew77xozQ/AOKtTdUaVwzHNvjEdu2jz
   w==;
X-CSE-ConnectionGUID: jU+yr6TkSSehqWPTxA0jog==
X-CSE-MsgGUID: GfoFWDiGS6Ck/0y/91q4MQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="598772"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="598772"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:11:00 -0800
X-CSE-ConnectionGUID: /meLACbrR0mx2MLC9EfFaQ==
X-CSE-MsgGUID: BVKMDbhdS2O380va4WOUFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17360366"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:57 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Wei Yang <weiyang@linux.vnet.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/6] PCI: Re-sort resources by required alignment before fallback assignment
Date: Thu, 10 Dec 2026 00:10:08 +0200
Message-ID: <20261209221011.2413-6-ilpo.jarvinen@linux.intel.com>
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

__assign_resources_sorted() moves resources within the head list when
their optional size needs a larger alignment, so that the resources are
assigned in decreasing order of their alignments with the optional
sizes. If the assignment with the optional sizes fails, the resources
are assigned again without the optional sizes but the head list still
remains in the order of the alignments that included the optional sizes.

Record the alignment without the optional sizes (base_align) when
building the head list, and re-sort the head list by it before assigning
the resources again.

Fixes: d74b9027a4da ("PCI: Consider additional PF's IOV BAR alignment in sizing and assigning")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---

 drivers/pci/setup-bus.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 903625fe6dd9..9ec2f257fcb5 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -26,6 +26,7 @@
 #include <linux/ioport.h>
 #include <linux/cache.h>
 #include <linux/limits.h>
+#include <linux/list_sort.h>
 #include <linux/sizes.h>
 #include <linux/slab.h>
 #include <linux/acpi.h>
@@ -45,6 +46,7 @@ struct pci_dev_resource {
 	resource_size_t start;
 	resource_size_t end;
 	resource_size_t add_size;
+	resource_size_t base_align;
 	resource_size_t add_align;
 	resource_size_t sort_align;
 	unsigned long flags;
@@ -327,6 +329,18 @@ static bool pdev_resource_should_fit(struct pci_dev *dev, struct resource *res)
 	return pdev_resource_assignable(dev, res);
 }
 
+/* list_sort() comparison for decreasing alignment order */
+static int pci_dev_res_cmp_align(void *priv, const struct list_head *a,
+				 const struct list_head *b)
+{
+	const struct pci_dev_resource *dev_res_a, *dev_res_b;
+
+	dev_res_a = list_entry(a, struct pci_dev_resource, list);
+	dev_res_b = list_entry(b, struct pci_dev_resource, list);
+
+	return dev_res_a->sort_align < dev_res_b->sort_align;
+}
+
 /* Sort resources by alignment */
 static void pdev_sort_resources(struct pci_dev *dev, struct list_head *head)
 {
@@ -360,6 +374,7 @@ static void pdev_sort_resources(struct pci_dev *dev, struct list_head *head)
 		tmp->start = r->start;
 		tmp->end = r->end;
 		tmp->flags = r->flags;
+		tmp->base_align = r_align;
 		tmp->sort_align = r_align;
 
 		/* Fallback is smallest one or list is empty */
@@ -748,6 +763,11 @@ static void __assign_resources_sorted(struct list_head *head,
 		pci_dev_res_restore(save_res);
 	pci_dev_res_free_list(&save_head);
 
+	/* Restore the alignment without the optional sizes for re-sorting */
+	list_for_each_entry(dev_res, head, list)
+		dev_res->sort_align = dev_res->base_align;
+	list_sort(NULL, head, pci_dev_res_cmp_align);
+
 	/* Satisfy the must-have resource requests */
 	assign_requested_resources_sorted(head, NULL, NULL, false);
 
-- 
2.47.3

