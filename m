Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679515;
	b=D+sARfIgJ9qHr/UD+Z4soWq/lnxltt9U/AS+7mzg4gbwKI98wcsZz5t13uPPS9N0AnEO
	 uY7WX/HX0ONubAoLDcqbhYVxTe8o/eao52gZRTfwc+ZrAeFjJN/qKMBUpGLIXCiRIOByE
	 27Ue7CRrEURDcQ5xLBQENKb5I1tKlNwxo/HtWD/pD1ZdfFP7KW0IRREEvjHUXX02tNDWt
	 Debr57+IY2OJQ2jVXav/8JqMaRjU/VwLKDeRcTHsPqruTZtPtlnslr6JL96cCDttq7Dhv
	 I0ffTYwDmjJCag4bSdTWwEFTrChg3NA6Cw7kjcDM0o7ZNk2MSeymo2ujZuUoxc2SR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679515;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mux3mYAFq9Eee+U3wU1Ai57eVXVOAKApiPgkF97dDjw=;
	b=0F5KH/WG5eM0KUjuLdjiCZ5HldTIXeOj6aeP3DMOmybNVZLOsbJ1p9MswIdVOSv+3qcX
	 HKvzXClNyqJAaRWwwQA9yYFXymCVQ0FNokYv3rGshONL/bxJg/ESJxPgy12GkhJaU3hUj
	 82FfLycaafJGrqFXwoYZupLF7azHxPcgIZYdhpJFMTp9KvXA5pBtlIzmoeaRiXlCazyoS
	 T+N+SlZagy3V7aKdCBIzwcJ1d6Uh2oOqYcjHnnhoRccwrsEigz1OF82XG6pWbD2krGZOh
	 gl/ACow1E/pu9b3u0gl1eCHAxs/vbFrMArRCi1BuV89I1dAQj234q+ti04teDJFVHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gc+nUBD1;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B41606A31C;
	Mon,  7 Dec 2026 21:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B41606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gc+nUBD1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679516; x=1828215516;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mux3mYAFq9Eee+U3wU1Ai57eVXVOAKApiPgkF97dDjw=;
  b=gc+nUBD1ee9eYsELF2o8+DYzMYbur1YDJ/yQw7S8FZoBEtK8oMjOtv9T
   VWEsZaJpmIUTWeVLOoC/6SCaIf2a+klroF0uYYd4zwA6XMMgPHJgyEJJQ
   12jUw2UPMVeGWOyBsZPAdiw4JIWvcrI9kjzxA27Fhvhf0J6iEl3mqeyM+
   1nPOZdJYH0dgCdalma1H8EGSAcQrCmC+3IoMHWjjlVkwHU+4eWHgPibOT
   Jeui3uMKQQNdrl0jJp5lWnv7vBi93LXzfMzx2fY4oaxKmVkMi0qQhmLRR
   XDB7pGwJ/6YvTSUcyYMHyCRMpwmDJqRVkxiGA/qAkFNhNPLzfl01yo5Mj
   Q==;
X-CSE-ConnectionGUID: w/63IR1RS0SvyJhclwyrsw==
X-CSE-MsgGUID: 2fnUejo0S0a7jethcnE+Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5547257"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5547257"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:35 -0800
X-CSE-ConnectionGUID: AbdHXW70Rmu3dRrDX9xGJA==
X-CSE-MsgGUID: iRmptY0rQBiaYPzbXCjFDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15057637"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:33 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 5/7] PCI: Share the end of bridge window sizing between I/O and memory
Date: Mon,  7 Dec 2026 23:37:44 +0200
Message-ID: <20261207213748.2954-6-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
References: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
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

pbus_size_io() and pbus_size_mem() end the same way once the sizes are
calculated: they disable an unused window, set the required size, and
add the optional size to realloc_head. Only the I/O window has no
separate alignment for the optional size.

pbus_size_io() and pbus_size_mem() update the window resource flags and
address early, before the optional size is calculated. Nothing has
looked at the window in between since commit 3958bf16e2fe ("PCI: Stop
over-estimating bridge window size"), so the early updates are no
longer needed.

Move the shared ending into pbus_size_finish(), which clears
IORESOURCE_DISABLED and sets the window address in one place.

pbus_size_io() passes min_align as the alignment with the optional size,
which does not change anything except that the realloc_head print now
shows add_align for the I/O window too.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 82 ++++++++++++++++++++---------------------
 1 file changed, 40 insertions(+), 42 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 4a352b058d34..c4bd84694f00 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1067,6 +1067,42 @@ static void pbus_disable_unused_window(struct pci_bus *bus,
 	b_res->flags |= IORESOURCE_DISABLED;
 }
 
+/*
+ * Finish sizing @b_res with the required size @size0, the size with the
+ * optional resources @size1, and their alignments @min_align and
+ * @add_align.
+ */
+static void pbus_size_finish(struct pci_bus *bus, struct resource *b_res,
+			     resource_size_t size0, resource_size_t size1,
+			     resource_size_t min_align,
+			     resource_size_t add_align,
+			     struct list_head *realloc_head)
+{
+	resource_size_t add_size;
+
+	if (!size0 && !size1) {
+		pbus_disable_unused_window(bus, b_res);
+		return;
+	}
+
+	resource_set_range(b_res, min_align, size0);
+	b_res->flags |= IORESOURCE_STARTALIGN;
+	if (size0)
+		b_res->flags &= ~IORESOURCE_DISABLED;
+
+	add_size = size1 > size0 ? size1 - size0 : 0;
+	if (!bus->self || !realloc_head ||
+	    (!add_size && add_align <= min_align))
+		return;
+
+	b_res->flags &= ~IORESOURCE_DISABLED;
+	pci_dev_res_add_to_list(realloc_head, bus->self, b_res, add_size,
+				add_align);
+	pci_info(bus->self, "bridge window %pR to %pR add_size %llx add_align %llx\n",
+		 b_res, &bus->busn_res, (unsigned long long)add_size,
+		 (unsigned long long)add_align);
+}
+
 /**
  * pbus_size_io() - Size the I/O window of a given bus
  *
@@ -1127,31 +1163,14 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 	size0 = calculate_iosize(size, realloc_head ? 0 : add_size, size1, 0, 0,
 			resource_size(b_res), min_align);
 
-	if (size0)
-		b_res->flags &= ~IORESOURCE_DISABLED;
-
 	if (realloc_head && (add_size > 0 || children_add_size > 0)) {
 		size1 = calculate_iosize(size, 0, size1, add_size,
 					 children_add_size, resource_size(b_res),
 					 min_align);
 	}
 
-	if (!size0 && !size1) {
-		pbus_disable_unused_window(bus, b_res);
-		return;
-	}
-
-	resource_set_range(b_res, min_align, size0);
-	b_res->flags |= IORESOURCE_STARTALIGN;
-
-	add_size = size1 > size0 ? size1 - size0 : 0;
-	if (bus->self && realloc_head && add_size) {
-		b_res->flags &= ~IORESOURCE_DISABLED;
-		pci_dev_res_add_to_list(realloc_head, bus->self, b_res,
-					add_size, min_align);
-		pci_info(bus->self, "bridge window %pR to %pR add_size %llx\n",
-			 b_res, &bus->busn_res, (unsigned long long) add_size);
-	}
+	pbus_size_finish(bus, b_res, size0, size1, min_align, min_align,
+			 realloc_head);
 }
 
 static inline resource_size_t calculate_mem_align(resource_size_t *aligns,
@@ -1360,35 +1379,14 @@ static void pbus_size_mem(struct pci_bus *bus, struct resource *b_res,
 	size0 = calculate_memsize(size, realloc_head ? 0 : add_size,
 				  0, win_align);
 
-	if (size0) {
-		resource_set_range(b_res, min_align, size0);
-		b_res->flags &= ~IORESOURCE_DISABLED;
-	}
-
 	if (realloc_head && (add_size > 0 || children_add_size > 0)) {
 		add_align = max(min_align, add_align);
 		size1 = calculate_memsize(size, add_size, children_add_size,
 					  win_align);
 	}
 
-	if (!size0 && !size1) {
-		pbus_disable_unused_window(bus, b_res);
-		return;
-	}
-
-	resource_set_range(b_res, min_align, size0);
-	b_res->flags |= IORESOURCE_STARTALIGN;
-
-	add_size = size1 > size0 ? size1 - size0 : 0;
-	if (bus->self && realloc_head && (add_size || add_align > min_align)) {
-		b_res->flags &= ~IORESOURCE_DISABLED;
-		pci_dev_res_add_to_list(realloc_head, bus->self, b_res,
-					add_size, add_align);
-		pci_info(bus->self, "bridge window %pR to %pR add_size %llx add_align %llx\n",
-			   b_res, &bus->busn_res,
-			   (unsigned long long) add_size,
-			   (unsigned long long) add_align);
-	}
+	pbus_size_finish(bus, b_res, size0, size1, min_align, add_align,
+			 realloc_head);
 }
 
 void __pci_bus_size_bridges(struct pci_bus *bus, struct list_head *realloc_head)
-- 
2.47.3

