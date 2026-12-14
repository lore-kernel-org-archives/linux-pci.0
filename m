Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276904;
	b=bLeb1r4AsPA01uDbdcooFLylEgER1gJC5bbuIEno8nmE6UxXI9LTnVJuzpSgOSLHjlhW
	 +hERIcaGU1z8H1VVGIa6VVEU97PER2dWTBkUs+B0uOzF8r109NdNBjyUbND5KHvbPpGw2
	 oKy+l1IQp10kQfgTYb4UR9zi48cbVq0/PeYVAHf/DS9j1Ip+h0MrASiV9wyalsG8cmmwY
	 YLfRqqY4Se+/RQ1GVyztCtN1fjkO808abaH+6ap2So4BnKQ8LUziKXSfZJRfHlX67jV3j
	 r3pg+zpLnxtuGkNjWEp+n7pBhpRIaYNeza9ZxqFvHlYefrs6Q0RnsA7LwIasqco4Duw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276904;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+YzvV1OTz4KlW9rjPFjFQXLTwyVdxpsnhgEcHEs16CE=;
	b=G6jghbHQv2MdHn8gb08dFURb8bfOYseyg9Oc1FbghAyPXfEeDcuPT8LslEnXrqVDiLYw
	 hlbNICOAavwVOqoPgQON9KxxKCP5K+FE6lr3q8Z+HWsWE3vHfCDR7k6r1vpEYQ9leyfQe
	 5khVU6FKxPbiiFhDsTQ3fAv9jzCbl9xE3DnQcdg8BVVA/niak0ln0QBzcciHsyfuWY2Cm
	 mJ7WtYpJ5Ol3W52fK2TU2vafL4l3nW5T0Qq7nuHx828/P1nRxq5H5j2IgYRQIehEm739c
	 OdgTWzLgnzd9eKFajTT23JyJPpesVurQ9E1IGkGCXI5hQvya8PmkZDBKw/PVVzaNtNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f59engmw;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393BE606A31D;
	Mon, 14 Dec 2026 19:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f59engmw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276904; x=1828812904;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+YzvV1OTz4KlW9rjPFjFQXLTwyVdxpsnhgEcHEs16CE=;
  b=f59engmwy7lmUHNxJlh9ng1jPyyibHsjc4Dmnit8f+5Ibvi3f1mRF8NT
   lrc/mbZlTG4gU0nT1Ao87WqMrb76eqNIhDDi4jhfWNYzF+FOZZRmQD3P+
   CrqsDhYc29yShDgMsY1+5nIWcNFh4wckmjZNsCDKR/0G4Fdjyc9QJW1YX
   +sn2o45PG/Y2K/DrWtLjbA/gBzyremhhWxNYIYccjDbJUsqGsLLCk14yx
   07dpQs7FhWJTm7xmrCTs7YDBmo6W/+XmU9mEjbI7WA1e/+CgfWsSC4pdJ
   1inD/dIrd2nuuiLbWHGlQpZkiD9lc178epGit9Ls4pl33U5T5ZUdrkK2b
   Q==;
X-CSE-ConnectionGUID: inCWhZYRT8GBLNlDuDW+XQ==
X-CSE-MsgGUID: qUWcHSlyQh+nk12T14c1og==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6264515"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6264515"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:35:04 -0800
X-CSE-ConnectionGUID: Z1z1B7oSReS5GOoeN8GThQ==
X-CSE-MsgGUID: d8eFjBaJRr+gxXS0LhFieQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16656105"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:34:56 -0800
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
Subject: [PATCH v3 07/16] resource: Add release_leaf_resource()
Date: Mon, 14 Dec 2026 21:32:50 +0200
Message-ID: <20261214193310.1954-8-ilpo.jarvinen@linux.intel.com>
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

release_resource() releases a resource together with its descendants.
The descendants remain attached to the released resource and keep their
addresses, so when the resource is placed elsewhere afterwards, the
descendants may end up outside of their parent.

Add release_leaf_resource() that does not release a resource that has
children. Check for the children under resource_lock so that no child
can be added in between.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 include/linux/ioport.h |  1 +
 kernel/resource.c      | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/include/linux/ioport.h b/include/linux/ioport.h
index f7930b3dfd0a..f38800fb957d 100644
--- a/include/linux/ioport.h
+++ b/include/linux/ioport.h
@@ -244,6 +244,7 @@ extern struct resource soft_reserve_resource;
 extern struct resource *request_resource_conflict(struct resource *root, struct resource *new);
 extern int request_resource(struct resource *root, struct resource *new);
 extern int release_resource(struct resource *new);
+int release_leaf_resource(struct resource *old);
 void release_child_resources(struct resource *new);
 extern void reserve_region_with_split(struct resource *root,
 			     resource_size_t start, resource_size_t end,
diff --git a/kernel/resource.c b/kernel/resource.c
index d0cd5b3d99a2..e6e79a7bc676 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -326,6 +326,26 @@ int release_resource(struct resource *old)
 
 EXPORT_SYMBOL(release_resource);
 
+/**
+ * release_leaf_resource - release a resource that has no children
+ * @old: resource pointer
+ *
+ * Unlike release_resource(), do not release @old if it has children as
+ * they would remain attached to @old with their addresses.
+ *
+ * Return: 0 on success, -EBUSY if @old has children, or -EINVAL if @old is
+ * not in a resource tree.
+ */
+int release_leaf_resource(struct resource *old)
+{
+	guard(write_lock)(&resource_lock);
+
+	if (old->child)
+		return -EBUSY;
+
+	return __release_resource(old, false);
+}
+
 static bool is_type_match(struct resource *p, unsigned long flags, unsigned long desc)
 {
 	return (p->flags & flags) == flags && (desc == IORES_DESC_NONE || desc == p->desc);
-- 
2.47.3

