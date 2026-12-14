Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276981;
	b=sbB0DcXRhCh4GuoV75p5TIUh0MVTxrsil4TC+rDa1AGhCc2qR8Zw2WF9ErXQTuQAfWn3
	 DnodV3OmPyjLQZVLx9qkbUnBH6YaejRv4TN8opsXPTWbfsa4eUJBog+1A0gxxumg2cgKO
	 jQeVhADhcgozxWBhtXXGNuujN8tV9p3pAP3PddR3oIgZ1Ic2DyzYvcmUYsMqeyElUW2At
	 4IgPV5Q484g8yfxWTZBBXi/9RlOQO3jIzOor7PSVbXGChPxm/HcirqDhOJfdiyxFNZiL+
	 wUnoiUAJci7TPixQq0Live931Qsn3Is0Uls2XdYnnA2O5JMoHLaq5zCq4vHzYlH/DVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276981;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KK4JBVykmqh8iRJ3ShizmkB5ySHmqCzFA26z8YHf+FY=;
	b=jyD2dHwqpnVJPtkq+vRZNWxrDr92VWX0u//eoYRNW8vrIowruLWftZqIfNWf05XTYKm1
	 3JKfqElAW5aPw8bztnunVGgV4rNbncncRS5MB/nkVxLKlxu90cQCg/c/So7QixvXEuAc2
	 1r3xZOpnEQH6zVq5alENaR0bYAo7rRUaCuHZ6+1KhM5tyXINhxG0I4vLx36J37bM9PrtG
	 Fz3DLBVayVnqQSliaEd5NAdE1CXLJ+/xApoTgbkPvf+e59wzLrdSoNgtES86KvLpOx1iq
	 O5gRAJ++diVu3m0QRTZFCkLFYFlx5rtENwDL134nNjyaMG2bVMrbhdEvN+G3N3Y5QIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AjdSrDw/";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0AB606A31D;
	Mon, 14 Dec 2026 19:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjdSrDw/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276981; x=1828812981;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KK4JBVykmqh8iRJ3ShizmkB5ySHmqCzFA26z8YHf+FY=;
  b=AjdSrDw/7jdLdFIwkjncoUm0ykMSf7p9tErgQzXvwZlJdfbSBYbgOpqw
   diJa++PUTlQbAL+ZoXYwh/SAGTR83Y/MZ8CPHxLH/TJC1iRnuYTLAKu9E
   qqQe2xySQBJWC7SVbY4NoxRN0VVO3ezFUpd+QoaPWQoIt1c+ZjrPjQUaK
   469cXi3JWlFIFnE2wr1fNzKS63svsMJiOfY1+XgA32I0GHJC2DaBXgPw0
   +MwT4LzLQMbWiCcrA8YdoBzdphGTJesEdpDv9dp3cq8tUCkUmVzVWn6vn
   3UXMYi9MztqOdkyThMtjxNw7iWxGbtEqO5V7oudIAS2eDz6vcGtyYbLdm
   g==;
X-CSE-ConnectionGUID: a6QeEPPzRhm2NKjVqH7SAg==
X-CSE-MsgGUID: ZKliV4wQSQ22WldG6zrnoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6218984"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6218984"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:36:20 -0800
X-CSE-ConnectionGUID: dQVYTj0vSUiVxe6alEECWg==
X-CSE-MsgGUID: 4UEv0SgiR6WcDw3R61Wf0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16524329"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:36:13 -0800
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
Subject: [PATCH v3 13/16] PCI: Split pci_resource_post_release() out of pci_release_resource()
Date: Mon, 14 Dec 2026 21:32:56 +0200
Message-ID: <20261214193310.1954-14-ilpo.jarvinen@linux.intel.com>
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

pci_release_resource() updates the resource after removing it from the
resource tree. Releasing PCI resources in other ways needs the same
update.

Split the update into pci_resource_post_release().

No functional changes.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-res.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 79ae69e29d33..17b0ecf44826 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -484,6 +484,19 @@ int pci_reassign_resource(struct pci_dev *dev, int resno,
 	return 0;
 }
 
+/* Update @resno of @dev after it has been removed from the resource tree */
+static void pci_resource_post_release(struct pci_dev *dev, int resno)
+{
+	struct resource *res = pci_resource_n(dev, resno);
+	const char *res_name = pci_resource_name(dev, resno);
+
+	pci_info(dev, "%s %pR: released\n", res_name, res);
+
+	res->end = resource_size(res) - 1;
+	res->start = 0;
+	res->flags |= IORESOURCE_UNSET;
+}
+
 int pci_release_resource(struct pci_dev *dev, int resno)
 {
 	struct resource *res = pci_resource_n(dev, resno);
@@ -500,11 +513,7 @@ int pci_release_resource(struct pci_dev *dev, int resno)
 		return ret;
 	}
 
-	pci_info(dev, "%s %pR: released\n", res_name, res);
-
-	res->end = resource_size(res) - 1;
-	res->start = 0;
-	res->flags |= IORESOURCE_UNSET;
+	pci_resource_post_release(dev, resno);
 
 	return 0;
 }
-- 
2.47.3

