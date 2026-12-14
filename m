Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276836;
	b=DSHgmwlvVIWCoJ9zAIpQFMMYHnJGec9U0+6iQeeIhQ+XwH4ZOyND9Y6xoJxMGvuGJ9VF
	 5fIYtvMytN+cTXEbarFTRAWjbyPbI6kk28cU2daYCYyvMEOGPG3WiuplzWm6QMM95MOzN
	 Bn3ia52pKgSad6CeANpOBkL/bMw/+SHQhoP6qunCT0yT1Wx6zAyc+lfP6Omfx5glHb/08
	 nMmtI9CIkEbMYKqoteYKqBiIyCWKJZNGGwQJ+wnxdHeQw1+4Ife3xYKg9Aa0EXmDmqxlw
	 gdkovhUs5ikd0ZVZ4SSd9/F3wI9WgdXDKAdJJOEZRuJ7b2NfImxIus85IbGE3RvitCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276836;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ItJBGf+MbrMIyAriaiWMLxJkxj9CpH9Q55qi6fOkyJk=;
	b=FsX7Ij4IeqnpgIEZ4aDYBAJx8OK2h8SJiDxWXGHaZkIFTyZg4z4R9j2LPeFryGajnrzQ
	 fpDUI7g4IIFVUX5pqphO4sezFFyyW28OzfPXZi4Kaywd+3c5sUpydHeO5cSFQ/Yhq3gdA
	 slCHE4b5/b7Vj1O9l8cRay8hGQ+RQ4VRCdUCCFwMCuu7tqfyiOYs2Gyvsu0MQ5V84yOYB
	 v/l+4tNyMxk0Fe+2tjfdv1VdFwy/8S01E2JNGLY2rVDA5iBbmmhHiVNoCHXeYwg3N5Koo
	 biyvjX00c1h7ujYIu+Vr4DaQv7ePYdHkzrasnT748JMQ5e+AXhd0gRHWT3FCWcqgFTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVHdcArk;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17643606A329;
	Mon, 14 Dec 2026 19:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17643606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVHdcArk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276836; x=1828812836;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ItJBGf+MbrMIyAriaiWMLxJkxj9CpH9Q55qi6fOkyJk=;
  b=bVHdcArkZfpkAd2ZbCmKfev0gJsvCj8hQsN9vGLL+S851hRh8dNDDQqY
   nMdDZHBxsVz0x8NuFI7CGX2qZ2LUPXYvX9aSBaoq1qW1Hv3QXXusEOH+L
   xeAaywhmtIqRIBW/JeBnhEXMszSh0P4evQp0xpIMxwc2XRM0kOGg7TLHB
   AwbZAqrumy2b9GUCgIeT22hD7c6zGNJM769+GQ/VAI+5YE3pj0uUtP3sN
   UAVV6OegbW6WMZ+dOC7ADK73rw9vB6I7jp+WvjpGWxBHH01+Vq5Sn1Z5s
   j+3Qo2aCsQJgSN436JOJZ+8VxXR4M0y2gVjqsP3MeKrSlU4nnzFtlIMFP
   A==;
X-CSE-ConnectionGUID: Gp5vpmbfTLa4SkJIA7URcQ==
X-CSE-MsgGUID: gfvs/IfxSAu+fjO+Q9QCog==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6285488"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6285488"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:33:55 -0800
X-CSE-ConnectionGUID: tOeZ57U9Teint0NJ/HQIiw==
X-CSE-MsgGUID: 84LJ5aMoQJyOfKxh4nsx8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16945110"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:33:47 -0800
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
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 02/16] PCI: Release all resources before restoring them in BAR resize rollback
Date: Mon, 14 Dec 2026 21:32:45 +0200
Message-ID: <20261214193310.1954-3-ilpo.jarvinen@linux.intel.com>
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

When BAR resize fails, pci_do_resource_release_and_resize() rolls back by
releasing, restoring and claiming the resources one at a time. A resource
that has not been released yet can block restoring another resource into
its original place, which leaves some resources unassigned.

Release all saved resources first and only then restore and claim them.

Fixes: 337b1b566db0 ("PCI: Fix restoring BARs on BAR resize rollback path")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index b4891deb359b..ed307b7a2021 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2495,16 +2495,29 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	 */
 	pci_rebar_set_size(pdev, resno, old);
 
+	/*
+	 * Release all resources first, otherwise a resource not yet released
+	 * could block restoring another resource into its original place.
+	 */
 	list_for_each_entry(dev_res, &saved, list) {
 		struct resource *res = dev_res->res;
 		struct pci_dev *dev = dev_res->dev;
 
 		i = pci_resource_num(dev, res);
 
-		if (resource_assigned(res)) {
-			release_child_resources(res);
-			pci_release_resource(dev, i);
-		}
+		if (!resource_assigned(res))
+			continue;
+
+		release_child_resources(res);
+		pci_release_resource(dev, i);
+	}
+
+	/* Restore parents before their children */
+	list_for_each_entry(dev_res, &saved, list) {
+		struct resource *res = dev_res->res;
+		struct pci_dev *dev = dev_res->dev;
+
+		i = pci_resource_num(dev, res);
 
 		pci_dev_res_restore(dev_res);
 
-- 
2.47.3

