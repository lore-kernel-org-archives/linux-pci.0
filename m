Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854230;
	b=SfxbypPCamZdavxC0Cx20u8A7AW5JHwmV0YfZT9Ieea6CsX+eXZSAa3zY3vWXHUUYwiD
	 qv58uYsYYa8BCyTM39QzMGSIq5hUScJWBYmjCt0oA7OZhGHYRmuZrvdXNo5zdtyQpWXDn
	 f3ZeJ9IMgDbNZGQh0e2iTFXuT3eEclySh5lBPiJe+68KtY3IKYONvv4d3JHo5KMqSXMu2
	 2L/VQCPX2JDqf3KQ16Qpl4FJ/RX28kjpRTDoD0qjBZy1GihYALOHcfY101p5HT9Tewxjy
	 VNTFDdBo/8b3jSCT8OOEfM0FLkTdV8/ur0TNbBrw3PheDzgG7QGmHOyFlhm4H/FKi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=i+4m2crTeTbv7ZsvAYI2a9O0I5gphuCSFHoSQF6iJsg=;
	b=rx2xcmqN4LimbPiudetfOgJ6cPH20coQYk5fhXnFHZ36N7a1KC+t+ErnYTGCMIeN15vI
	 C88x9Y4QbbCwpqDGmJhbootkcCgJwXgsMhRj8bcYTJt7NOc3CGcpUQEYoE8Ol7XOJPi19
	 uzBylLy7UBlpxkZ5Ldo5NMUts0ElnoWFo58XS00R6jXHADR759Bxlbj7kTSB7cNynIGDg
	 RakjmhuM7Gt5YUPeLRRxLR5vRve4multqzltQO3nXX3ZvDocULbiemTqinVOIfO/Q5A1p
	 TSsQ7EStiCWec9IvidX6VW7xMr4JJ/I3QPgDBwSCpMOVQpzDmgVjtfTIa0E4JchRtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OldFqffj;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13530606A31A;
	Wed,  9 Dec 2026 22:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OldFqffj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854230; x=1828390230;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=i+4m2crTeTbv7ZsvAYI2a9O0I5gphuCSFHoSQF6iJsg=;
  b=OldFqffjsQK7Cx8kr0aT0J6U1VJYnb5pT4SQn7auaOVUx+gXEU0nGp7I
   KtdEHm6OmZYDVfdYZVgitmpupzaCLqLf650OkGdBRbfm1EbJYv7+k8Wa1
   z4i+SxWCagTa3R/Rv2+P7XW1Un4q+af2m8R0u+ZDjiJkknCgI1F+Cavhj
   pfUZzY2js6LVyfDQf0A8AscrJiJrN1Mc3Zoe72ERbE0QYPsTHhmQUWIrM
   gavae8PfhxPottSqgriaQZ1jW5NyOi0Q+0O1Tr1asAq2OJBSmeHlADchs
   r12Ma6i/8unszgyx7f7vIOy+yZCeTKY/3GTJjLU9roIHcyiCIBcRTZluW
   Q==;
X-CSE-ConnectionGUID: KI/YBcagTaiFPdBBXatJQg==
X-CSE-MsgGUID: oSZ7W7+vRACQLb8ia6/8Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5691376"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5691376"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:30 -0800
X-CSE-ConnectionGUID: SMi5ErWiSUm870a9pRUVQw==
X-CSE-MsgGUID: 4LOq2b0IRNiBfc78AyT/TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15584243"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:27 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] PCI: Rename pci_dev_resource min_align to add_align
Date: Thu, 10 Dec 2026 00:10:04 +0200
Message-ID: <20261209221011.2413-2-ilpo.jarvinen@linux.intel.com>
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

The min_align member of struct pci_dev_resource is only used by the
optional resource lists to track the alignment of the resource with
the optional additional size. The name does not convey that and leaves
room for confusion when the base alignment needs to be tracked too.

Rename min_align to add_align.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/pci.h       |  2 +-
 drivers/pci/setup-bus.c | 18 +++++++++---------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..8b0640540376 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -536,7 +536,7 @@ void pci_configure_ari(struct pci_dev *dev);
 
 int pci_dev_res_add_to_list(struct list_head *head, struct pci_dev *dev,
 			    struct resource *res, resource_size_t add_size,
-			    resource_size_t min_align);
+			    resource_size_t add_align);
 void __pci_bus_size_bridges(struct pci_bus *bus,
 			struct list_head *realloc_head);
 void __pci_bus_assign_resources(const struct pci_bus *bus,
diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed16ef7c26fa..3f1b9fa8c0a3 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -45,7 +45,7 @@ struct pci_dev_resource {
 	resource_size_t start;
 	resource_size_t end;
 	resource_size_t add_size;
-	resource_size_t min_align;
+	resource_size_t add_align;
 	unsigned long flags;
 };
 
@@ -65,11 +65,11 @@ static void pci_dev_res_free_list(struct list_head *head)
  * @dev:	Device to which the resource belongs
  * @res:	Resource to be tracked
  * @add_size:	Additional size to be optionally added to the resource
- * @min_align:	Minimum memory window alignment
+ * @add_align:	Alignment of the resource with the additional size
  */
 int pci_dev_res_add_to_list(struct list_head *head, struct pci_dev *dev,
 			    struct resource *res, resource_size_t add_size,
-			    resource_size_t min_align)
+			    resource_size_t add_align)
 {
 	struct pci_dev_resource *tmp;
 
@@ -83,7 +83,7 @@ int pci_dev_res_add_to_list(struct list_head *head, struct pci_dev *dev,
 	tmp->end = res->end;
 	tmp->flags = res->flags;
 	tmp->add_size = add_size;
-	tmp->min_align = min_align;
+	tmp->add_align = add_align;
 
 	list_add(&tmp->list, head);
 
@@ -448,7 +448,7 @@ static void reassign_resources_sorted(struct list_head *realloc_head,
 
 		res_name = pci_resource_name(dev, idx);
 		add_size = add_res->add_size;
-		align = add_res->min_align;
+		align = add_res->add_align;
 		if (!resource_assigned(res)) {
 			resource_set_range(res, align,
 					   resource_size(res) + add_size);
@@ -645,7 +645,7 @@ static void __assign_resources_sorted(struct list_head *head,
 		if (!(res->flags & IORESOURCE_STARTALIGN))
 			continue;
 
-		if (addsize_res->min_align <= res->start)
+		if (addsize_res->add_align <= res->start)
 			continue;
 		/*
 		 * The "head" list is sorted by alignment so resources with
@@ -654,13 +654,13 @@ static void __assign_resources_sorted(struct list_head *head,
 		 * need to reorder the list by alignment to make it
 		 * consistent.
 		 */
-		resource_set_range(res, addsize_res->min_align,
+		resource_set_range(res, addsize_res->add_align,
 				   resource_size(res));
 
 		list_for_each_entry(dev_res2, head, list) {
 			align = pci_resource_alignment(dev_res2->dev,
 						       dev_res2->res);
-			if (addsize_res->min_align > align) {
+			if (addsize_res->add_align > align) {
 				list_move_tail(&dev_res->list, &dev_res2->list);
 				break;
 			}
@@ -1238,7 +1238,7 @@ static bool pbus_size_mem_optional(struct pci_dev *dev, int resno,
 		dev_res = res_to_dev_res(realloc_head, res);
 		if (dev_res) {
 			*children_add_size += dev_res->add_size;
-			*add_align = max(*add_align, dev_res->min_align);
+			*add_align = max(*add_align, dev_res->add_align);
 		}
 	}
 
-- 
2.47.3

