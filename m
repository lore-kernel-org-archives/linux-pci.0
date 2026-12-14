Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276933;
	b=tLwu1zV/qj9FFYIOsUAficJ0knZWfiQbdmfSWyaHaD6+8INNgq/c7iy86iph2D6W59RL
	 HEyt/CBmE5Qf8jWQm4fqMsQJnwpkUZJWG/nYzNYUCzPZ3Q6/DcV18PUr1cjCdk3d2vYwR
	 dn7Fpm7sWOHBk89SgiOpdz6sMVB8l5OBBfG61J/sgLqTuKHcKjBUIg4z6lqbTP/oJLITC
	 LmtZ41AV5hIR0wunvKGD06NFHlkNzwUILe5kFBNC6eihgUeLd14+p1iz9Q/WLCBXnB8i4
	 7kbJxRBXSsRDRdFzFwWj4UkCnvsjINNRQ+vI+Q10/5WuV75yTbifsu4hncuUCM2hmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276933;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=choN6TNDg0XMKP8L6LM1HW6dNNlSx7LIQ6PmExHV3ak=;
	b=vV/56ZGrMkFzC/AVQ7+BVPDFPEzSXbfbffMYooFYHPME3m5mRgG8/YngXGQYhoiy5Tt/
	 GyvfZ75T8iFX6fenls8H7cHZoNpcobqCiqYzuw4GilwMooz5N9QNCbvf81EVNCwCNRbnl
	 /zKoBcpUfOaGQt0aWg/5aNxv8j2Uxy0SR8fJhn1HBtgg7lBdkkJbMV85fbPkX2AnNdG7m
	 DymOpvmwA21/4iK1EyxGt0k2k2Ws9i73rsteRxOaEtRbBAWpRVYOP8S+qZ2VJ7q7Y+oTP
	 F8+eEh7myDVD3sKs4cF9feBE7osYQJnIPn5VjJiM8J6yGJHXsF3rsAbNGjj2Dts9N4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TSciwyyT;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864B6606A31D;
	Mon, 14 Dec 2026 19:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TSciwyyT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276933; x=1828812933;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=choN6TNDg0XMKP8L6LM1HW6dNNlSx7LIQ6PmExHV3ak=;
  b=TSciwyyT5hNYgLMAQZRECD8PNESA2BFvJz1/UIgy/RmQFrdDBKQFnn15
   BRen/WStHGW0lTafYV2nQzE9LdsTHZUBFllqMvES7lL65V1Ka6vV1rOKq
   +pGqYw+L6k+kPvF+Pfy74DI+VgDSvYvqUjBmVzxF2qLEwtWUjA68nlafL
   aryBa6lc3zTcjqGP444BwSQNuShaSAKu9VLhLTKeCO7tlpJ+WkyszmCGB
   iG4Hahw+uUHdbTn+7SkS9MiRDB8k7YPsJzzwSbQnXzI+DBN5DGOffOZm+
   MwpyWzg0zvdTZ7E3W6kn1S4Nblc5zg8QrITq1nvu+TxDSloR7F6tUieSs
   A==;
X-CSE-ConnectionGUID: iSJtiQ/tRiK2ELJRX2R6uA==
X-CSE-MsgGUID: 8xHAHaC7ScyUwIOaAoE9FA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6169967"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6169967"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:35:32 -0800
X-CSE-ConnectionGUID: xIUQMy0NRUa26MRLxkFzMQ==
X-CSE-MsgGUID: TJGiUFY+Q02aguqPiInYcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16777333"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:35:24 -0800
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
Subject: [PATCH v3 09/16] PCI: Do not release resources with children in pci_release_resource()
Date: Mon, 14 Dec 2026 21:32:52 +0200
Message-ID: <20261214193310.1954-10-ilpo.jarvinen@linux.intel.com>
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

pci_release_resource() releases the resource using release_resource()
which detaches the resource from the resource tree together with its
descendants. The descendants remain attached to the released resource
and keep their addresses. Once the resource is assigned elsewhere, the
descendants may end up outside of their parent, corrupting the resource
tree.

None of the callers wants that. pbus_reassign_bridge_resources() only
releases bridge windows that have no children. The BAR resize rollback
releases the children before releasing the resource itself. The BARs
released before BAR resize, however, are released even if they contain
regions requested by a driver, and the resize may then move such a BAR
from underneath those regions.

Use release_leaf_resource() in pci_release_resource() to return -EBUSY
if the resource has children. Remove a BAR that cannot be released from
the saved resources so that the BAR resize rollback leaves it alone, and
fail BAR resize if it is the resized BAR.

pbus_reassign_bridge_resources() checks for children without holding
resource_lock, so a child may still appear before the release. Remove
such a bridge window from the saved resources too so that the rollback
does not release the resources underneath it.

__assign_resources_sorted() releases the resources it assigned when
rolling back an assignment. Nothing can be assigned underneath them yet,
so the release is not expected to fail. Should it fail anyway, keep the
resource assigned like the resources that do not need to be released.

As the release can now fail, log both outcomes.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 21 +++++++++++++++++----
 drivers/pci/setup-res.c | 12 ++++++++----
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ec9a764e3948..c8f5c06d38b2 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -722,11 +722,18 @@ static void __assign_resources_sorted(struct list_head *head,
 
 	pci_dev_res_free_list(&local_fail_head);
 	/* Release assigned resource */
-	list_for_each_entry(dev_res, head, list) {
+	list_for_each_entry_safe(dev_res, tmp_res, head, list) {
 		res = dev_res->res;
 		dev = dev_res->dev;
 
-		pci_release_resource(dev, pci_resource_num(dev, res));
+		/* Shouldn't fail, nothing is assigned underneath yet */
+		if (pci_release_resource(dev, pci_resource_num(dev, res))) {
+			pci_dev_res_remove_from_list(realloc_head, res);
+			pci_dev_res_remove_from_list(&save_head, res);
+			list_del(&dev_res->list);
+			kfree(dev_res);
+			continue;
+		}
 		pci_dev_res_restore(dev_res);
 	}
 	/* Restore start/end/flags from saved list */
@@ -2375,7 +2382,8 @@ static int pbus_reassign_bridge_resources(struct pci_bus *bus, struct resource *
 			if (ret)
 				return ret;
 
-			pci_release_resource(bridge, i);
+			if (pci_release_resource(bridge, i))
+				pci_dev_res_remove_from_list(saved, res);
 		} else {
 			const char *res_name = pci_resource_name(bridge, i);
 
@@ -2456,7 +2464,12 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 		ret = pci_dev_res_add_to_list(&saved, pdev, r, 0, 0);
 		if (ret)
 			goto restore;
-		pci_release_resource(pdev, i);
+		ret = pci_release_resource(pdev, i);
+		if (ret) {
+			pci_dev_res_remove_from_list(&saved, r);
+			if (i == resno)
+				goto restore;
+		}
 	}
 
 	ret = pci_rebar_set_size(pdev, resno, size);
diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 9c55b9f9462c..79ae69e29d33 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -493,11 +493,15 @@ int pci_release_resource(struct pci_dev *dev, int resno)
 	if (!res->parent)
 		return 0;
 
-	pci_info(dev, "%s %pR: releasing\n", res_name, res);
-
-	ret = release_resource(res);
-	if (ret)
+	ret = release_leaf_resource(res);
+	if (ret) {
+		pci_info(dev, "%s %pR: can't release; contains resources in use\n",
+			 res_name, res);
 		return ret;
+	}
+
+	pci_info(dev, "%s %pR: released\n", res_name, res);
+
 	res->end = resource_size(res) - 1;
 	res->start = 0;
 	res->flags |= IORESOURCE_UNSET;
-- 
2.47.3

