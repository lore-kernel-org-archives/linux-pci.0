Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854244;
	b=tooEsivx6v7i0ENHIasVTGKCEAAsUSBax2jUNV5cWy3to6xblffx2Z/yaAGiZXqVOWA5
	 bRC4RPuY0OpKczSlUHpL96OP9+STyV83SAate29kbBXAwPXzUL1v4VpFXO0cKMTv6car4
	 K5U06rngV/MNuvi1xRP8XZC3kL/mAuicw7rN+fXfOQ8KcoxyrZO1qKT8bhjCj8muVxNKq
	 1cXLaIeWQ0n+OE+1iDNztqQlmkvZS40carC8iFXrv+UL7B1l49c7Iob3PkRBVVEKi6A6H
	 7OX3Dc18YjHmrzEtLv0cfpvAsmTmvKqO6V77vwbQJsEKF/I9JgUl+F7VCsWrUziL2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854244;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iaMh6hyDbqjHBzs4WPUmt36++NYAcavNa95Nt6TvgQQ=;
	b=5Bq16MlY/bpVOhaMQDri3xZY1LaXR8+wlstwxeLbiYz1cUbEPKk1f4V1YiNLIkkg8q7A
	 GR/3ph2IF4b9V7JpHPXO0N7G+4EWXqHVOxDi7k23VBY1XLy0fUEib9wgMbYvH6jz90CGf
	 uLorCMEQcNHguIsNaTjw6U3sbnLjvjgUAdAiP8ceP5NuoBt0aV9WVYFqMkcHmRQDjZEhS
	 ijt9+VAKD7OnYXlyGOYUTqvYe76GIKJri21QEBzLCH2F0HLTYFj6gyCRuhF+pvQndgu18
	 OA/jGfy5AVDduez469NB0LfgPQRvh6ZEZLEQL/MG7vcl4y3kxdaUJtAwmtKnNDN8yuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="d7efk/Sv";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEDC606A329;
	Wed,  9 Dec 2026 22:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEDC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d7efk/Sv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854245; x=1828390245;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=iaMh6hyDbqjHBzs4WPUmt36++NYAcavNa95Nt6TvgQQ=;
  b=d7efk/SvfJ0muB0MCPq5n2323BBAosHgy7lySnc/hLQ8fF4tEMb2Raf8
   Ph0NvR8lXA9d6vOl447eaCDqZwEvSaCjRA5j7uZ9rY7RLtnjjlwXjrZ8G
   ju35UWijNSpk24vu2O+pqmDPASOwwVSjRoAS+/cg8fV4LSrSF6iyUoPq7
   xq9j4Be/oMga96KzejnPLQuqMwvNMcZB2eysRo+9QEDMYTIm91xU88f9h
   4QfmEt3HyYpD4ygce6aLVHML0RnGv9vycWK1d3lHGxBiQdGVD8Ilwtp7Y
   fS5UGprD5mF/fGSovNiqyJSl6ZpylsxRu0WYb0fM2qgdPUb3GXBxJcrNq
   Q==;
X-CSE-ConnectionGUID: FflYdWAaT6C6lALbapcx/Q==
X-CSE-MsgGUID: mQ4eUkg1Sf6UKW9nwhfqUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5847124"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5847124"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:44 -0800
X-CSE-ConnectionGUID: E2roLZYtSKm9kcBVkWITEQ==
X-CSE-MsgGUID: lcy+yLKuSEKxWhnjT6gHeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15279006"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:41 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/6] PCI: Add a helper for selecting between assign/reassign
Date: Thu, 10 Dec 2026 00:10:06 +0200
Message-ID: <20261209221011.2413-4-ilpo.jarvinen@linux.intel.com>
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

Move the selection between assigning and reassigning the resource from
reassign_resources_sorted() into its own function so that the code can
be reused.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 54 ++++++++++++++++++++++++++---------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 3048c8a186bc..c39f5f030104 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -408,6 +408,33 @@ static void reset_resource(struct pci_dev *dev, struct resource *res)
 	res->flags = 0;
 }
 
+static int pci_assign_reassign_one(struct pci_dev *dev, struct resource *res,
+				   struct pci_dev_resource *add_res)
+{
+	int idx = pci_resource_num(dev, res);
+	resource_size_t add_size = add_res->add_size;
+	resource_size_t align = add_res->add_align;
+	int ret;
+
+	if (!resource_assigned(res)) {
+		resource_set_range(res, align, resource_size(res) + add_size);
+		return pci_assign_resource(dev, idx);
+	}
+
+	if (!add_size && IS_ALIGNED(res->start, align))
+		return 0;
+
+	ret = pci_reassign_resource(dev, idx, add_size, align);
+	if (ret) {
+		const char *res_name = pci_resource_name(dev, idx);
+
+		pci_info(dev, "%s %pR: failed to add optional %llx\n",
+			 res_name, res, (unsigned long long)add_size);
+	}
+
+	return ret;
+}
+
 /**
  * reassign_resources_sorted() - Satisfy any additional resource requests
  *
@@ -425,9 +452,8 @@ static void reassign_resources_sorted(struct list_head *realloc_head,
 	struct pci_dev_resource *add_res, *tmp;
 	struct pci_dev *dev;
 	struct resource *res;
-	const char *res_name;
-	resource_size_t add_size, align;
-	int idx;
+	bool reassign;
+	int idx, ret;
 
 	list_for_each_entry_safe(add_res, tmp, realloc_head, list) {
 		res = add_res->res;
@@ -446,22 +472,12 @@ static void reassign_resources_sorted(struct list_head *realloc_head,
 		    !pci_resource_is_optional(dev, idx))
 			goto out;
 
-		res_name = pci_resource_name(dev, idx);
-		add_size = add_res->add_size;
-		align = add_res->add_align;
-		if (!resource_assigned(res)) {
-			resource_set_range(res, align,
-					   resource_size(res) + add_size);
-			if (pci_assign_resource(dev, idx)) {
-				pci_dbg(dev,
-					"%s %pR: ignoring failure in optional allocation\n",
-					res_name, res);
-			}
-		} else if (add_size > 0 || !IS_ALIGNED(res->start, align)) {
-			if (pci_reassign_resource(dev, idx, add_size, align))
-				pci_info(dev, "%s %pR: failed to add optional %llx\n",
-					 res_name, res,
-					 (unsigned long long) add_size);
+		reassign = resource_assigned(res);
+		ret = pci_assign_reassign_one(dev, res, add_res);
+		if (ret && !reassign) {
+			pci_dbg(dev,
+				"%s %pR: ignoring failure in optional allocation\n",
+				pci_resource_name(dev, idx), res);
 		}
 out:
 		list_del(&add_res->list);
-- 
2.47.3

