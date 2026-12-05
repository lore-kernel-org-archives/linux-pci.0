Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431226;
	b=NFNQP0YHZ73IS/FC2odPEwjd0ewKXzz/mxNdquJGQAxFeIv9YzmHlgHq28cP5d3DPZqf
	 NrDvwb2bU9Es85HZwlboaEoxZPVAspiQ5RetOllqVcYx3vX+ISv7gl4d+rPyLb4FoXAGJ
	 taQ60lD5xD6v6f769Xuj5Mcl203+RcZOoQsALm/0n1su7/GrZMEmvfi+BT7gaE+IGFG7S
	 6j2tTWcKKUkcumsY5hsO2R102Mgj1GSBJtp2VCy+cCRuugrcwElxgwVYWnnQhCzVNxus+
	 R7pu0tdKxzqOU79S5THR20XOwxL0nLX9ycUoVGRsE0xi84EI7zWxBrcHTyPCwPOWrJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4hvUbZaanJ7UCPGlTsx9sM3DNuUHcqNt2Fdtq2XknuU=;
	b=JxjVXZvFeLnm0rYpM2o6wkc4b0kS9kUDRo0ywV/ZF6gTMlVmxNHSFrJrjyFjCLr5V+iT
	 WNRkguCT2gwvPWB3S+YUCAJWGzCQUn+gXrjjpNNhfnw+vNWB7ceTYJs/LvV2sv+NXHPO4
	 vbZSKWuCUW3IaFF8rWFUQFQJEta67fWM1a8hGnlzvoC9aWtK9txxtxdpRk4dlPTK22nOt
	 PgrC1/bc1D3RBbd22oZFWVUp083l2eGwMVkGtGTJ4I4iuZTG8cEm6BlFyVcmg/ftrTw1w
	 INK4auBO9SkP0yQHkRiWncBsbp18JFnwYHVO4nwqGb6aaQtn8PmYaK7pKeJYPqo0tTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRD5C3O3;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D64606A322;
	Sat,  5 Dec 2026 00:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D64606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRD5C3O3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796431225; x=1827967225;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4hvUbZaanJ7UCPGlTsx9sM3DNuUHcqNt2Fdtq2XknuU=;
  b=fRD5C3O3khT+fwqtPdt8pI7G7IDOT8JrCAenLfHyiKKWizwQ8hE1QoSW
   oS+y+f4b/acVScWuNNT403k3QukChrn1yFnl+G6KFdriBdX7FldrmHNr6
   ML7nlE2EPRyrfy6ownI9RKlmu2/g/Anm7RjJ8n2KHY0Pr9Rfdk/1j8l+5
   b5C8HEt5y3ryOR9uRQdX9V7YpTLOn/Rugt3qcdnsJ42Bhqn1bS0WXdmXk
   I4N/XNQPN0Qtn3kI3umezhhaLLDRaQ8eQPDrgq1ZaZxB8C0qvUUQrkNHh
   pK9K2BQ4vnQ48S0Y+gDO4s2DWOrSUyLlaUxBI6pUEHSKB+qkrXZi5baUO
   A==;
X-CSE-ConnectionGUID: bnObjfVZSGuA9oz5meeALg==
X-CSE-MsgGUID: CXv6PzehS0C7TwFGInFbZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5308172"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5308172"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:40:25 -0800
X-CSE-ConnectionGUID: CafBOGLGQ16GiOb2fTM6Qw==
X-CSE-MsgGUID: EAkvqb7uQAm/oFD/m9rwxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14766016"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:40:17 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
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
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 01/16] PCI: Release all resources before restoring them in BAR resize rollback
Date: Sat,  5 Dec 2026 02:39:36 +0200
Message-ID: <20261205003957.3304-2-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
References: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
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

When BAR resize fails, pci_do_resource_release_and_resize() rolls back
by releasing, restoring and claiming resource one at a time. A resource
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
index ed16ef7c26fa..b69041fbbd39 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -2449,16 +2449,29 @@ int pci_do_resource_release_and_resize(struct pci_dev *pdev, int resno, int size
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

