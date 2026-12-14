Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276849;
	b=PZbPsZHnRaYxtr/ErIzkDf5p87k89kH77acb+4MzrCp1vnvnw9Zcd9gLoS7LLGg0o9Hs
	 GPiwbUfGUHeahYoSN/enropzWmRPtatiWm1h5zdo1VNX2OB+H60/79shHWEnrp0Pvx7Xe
	 x3/oYQXEBYvcAJceLe/fsrG2ohDTw0QvD6RhWG4RZ45KrVxE+KarcXUtBDoMW2J7cDFSf
	 107Hwhm9pXDEuGmvFHIsihC37kahilnBwXjhHT9entsHUvw+NUMZMq8RN/QCvKPs4GU3n
	 HsIxUZvy0ooA49ZZfMJbBqm6P2Z6OiXhlmWtPTjHzViKWidUPuV0AMr9PJ3lTlJwY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=t4WtAUC4VcoMg6qlu2jV/3/Za6moUe4/ypb6vAZcXmU=;
	b=VOEf/66u0k84uIkKYrUgueSwBihpOUw3VAwj+hpjCuux/ebJplSViwBOHCZmSUYLumEE
	 H/D5H6SoJIPIKWp/PushhD/fb1X4iu+UoaamiLeb77yob1jrurXoKwDAbL/zgwJA1iQOR
	 7lPyw1EiqZ/N49BjYkg8UXQg+zqZS+j2JqW3UkJnfrVibbRLDDs8ueg7v3Z+lO2myzoAI
	 VmIavD1Flw5oyp0uOSG1JCQ1xPtDuFo88kMaH8f/QJlkOH9UQ7/FN9JMwHAydInkOFnTJ
	 YmksOJDtFZSqPAfTLq47DXXzldNYVGpGXdwKr29FvDW/qqXHPDnYi0J1SZkRX15CdCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cfs4hwb2;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD1D606A31F;
	Mon, 14 Dec 2026 19:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cfs4hwb2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276850; x=1828812850;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=t4WtAUC4VcoMg6qlu2jV/3/Za6moUe4/ypb6vAZcXmU=;
  b=cfs4hwb2c37XqxCcaHHlg2I/N8tZ6CF9ozIRKkJnRj3CJx4bpqM2vXOm
   Hr1WYnY9DiHZ9FcxxsXjBitcgBa+1u7n+LYnpXacxsAkZXo1nVYJv9FsP
   f5XfZoqDKoeDpchYuMoLOIVgepf8SYGgkpgK2aDZBWDrXw67FKftb3XUa
   LQTCm2sCDFhI79ce0oPpYp4khdKBKyjRul2OUyfqufFQDqxLtHsbnz5fK
   6QJKiot9PpUhEJldim9z3QOM54bttCklTZ8XvTHMsKwi/lrPtPzQC6Rlg
   QQAw5yhvbYq9Z60BcqycK+STRo1DKZKI96LPkPyLE0s3XJHhNz6AWE6+c
   g==;
X-CSE-ConnectionGUID: XmiuTGqoRgOjTDO4LpV4tw==
X-CSE-MsgGUID: JA8WOj8dSzG61WUmsm7WCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6285543"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6285543"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:34:09 -0800
X-CSE-ConnectionGUID: 81P3tfexQbaj9RhMiLBjTw==
X-CSE-MsgGUID: 0yKqtD+UTrmMn6+zdME87w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16945197"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:34:00 -0800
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
Subject: [PATCH v3 03/16] PCI: Set new BAR Size only after releasing the BARs for BAR resize
Date: Mon, 14 Dec 2026 21:32:46 +0200
Message-ID: <20261214193310.1954-4-ilpo.jarvinen@linux.intel.com>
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

pci_do_resource_release_and_resize() sets the new BAR Size before it
saves and releases the BARs that share the bridge window with the BAR
being resized. The BAR Size decides which bits of the Base Address
Register are read-only, so the address in the resized BAR may lose its
low bits right away.

Saving the BARs needs memory allocations, which can fail. If that
happens before the resized BAR has been saved, the BAR resize rollback
restores the old BAR Size but cannot restore the address of the resized
BAR, which leaves the BAR and its resource out of sync.

Nothing requires setting the new BAR Size that early. Set it only after
all the BARs have been saved and released, right before the resource is
resized.

Fixes: 337b1b566db0 ("PCI: Fix restoring BARs on BAR resize rollback path")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed307b7a2021..70c7e59c55a0 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2443,10 +2443,6 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	if (old < 0)
 		return old;
 
-	ret = pci_rebar_set_size(pdev, resno, size);
-	if (ret)
-		return ret;
-
 	pci_dev_for_each_resource(pdev, r, i) {
 		if (i >= PCI_BRIDGE_RESOURCES)
 			break;
@@ -2463,12 +2459,16 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 		pci_release_resource(pdev, i);
 	}
 
+	ret = pci_rebar_set_size(pdev, resno, size);
+	if (ret)
+		goto restore;
+
 	pci_resize_resource_set_size(pdev, resno, size);
 
 	if (bridge) {
 		ret = pbus_reassign_bridge_resources(bus, res, &saved);
 		if (ret)
-			goto restore;
+			goto restore_size;
 	} else {
 		/* No bridge window to adjust; let the core reassign the bus. */
 		__pci_bus_assign_resources(bus, NULL, NULL);
@@ -2476,7 +2476,7 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 		list_for_each_entry(dev_res, &saved, list) {
 			if (!resource_assigned(dev_res->res)) {
 				ret = -ENOSPC;
-				goto restore;
+				goto restore_size;
 			}
 		}
 	}
@@ -2485,7 +2485,7 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	pci_dev_res_free_list(&saved);
 	return ret;
 
-restore:
+restore_size:
 	/*
 	 * Revert to the old configuration.
 	 *
@@ -2495,6 +2495,7 @@ static int __pci_do_resource_release_and_resize(struct pci_dev *pdev,
 	 */
 	pci_rebar_set_size(pdev, resno, old);
 
+restore:
 	/*
 	 * Release all resources first, otherwise a resource not yet released
 	 * could block restoring another resource into its original place.
-- 
2.47.3

