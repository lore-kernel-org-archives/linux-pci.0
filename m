Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140910;
	b=FE7BUTCua8vW+URebWp4HWTH35vhTN4fFQtEJEQjaQnk+8ujVvyag2u7Q4Pr4kyG9LOw
	 AW9wHwazvBEx+/2p70BOn62xdThHqhWcE5yQ38HPVDKFsGI/2h6hIu2WDC8oNjMrp6Yrq
	 TwMguC0HdSvlSU3B5yOUqvU7i5aUHqnZXfDA8SUucL0X3MT4WQpHQD1Ix9JfSzVArokEN
	 ZT36MJw8EXfkHvDftGXOWl6H1V02FPsoEWPZ2f2H7Ce0gED+6AMk/mukzVuT/QsURfErN
	 FvSSD1DLemNShtRG2GQK/mxH4hFAReFxBVOWv1DXERdEUBkD9zYrzmhy3VAkyIzyVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140910;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kqFg/bi1R8ldO4Uvw8V7sJH3ZYtqX3CN/pJMQVwEaHo=;
	b=oWjCou40RJpg4Md8UMiw9U1dwQ/Wdl6WpXifNlbXWKSwtvvH1IfaM16Ln25Uup+cmjT9
	 p1X4Aih7oX0QASAg5k95mT2PP71Qikf03A5dQHr/fupI2nxrxqIwtafJ/aWXXeK8BaeNO
	 jEBD66E3kgg6Yz4G9fG0bYW7T12GQ9fvVJ5BZ8WWQZvPJweUzlMpFlLWD9E+Y7lliDhRj
	 xzxYv1fVzth2L39BTNpKisx3ywfJewz4y89ZXhXnGRBti9cfGtIFIPFF/zBgCz3Z0nO1M
	 fSIG/IWb/IwBn80av5dpOtbwHFvqbCqGfZ5HuxjAGqSgc0ZfexzQ8bNVU2Y9ftTl5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zo05uuBj;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A18606A31A;
	Tue,  1 Dec 2026 16:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zo05uuBj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796140911; x=1827676911;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kqFg/bi1R8ldO4Uvw8V7sJH3ZYtqX3CN/pJMQVwEaHo=;
  b=Zo05uuBjv6RL2pWUjfKVJKGebJq8bFeJzdkcyULUyNi8tuvcBKWPDrE0
   OCQWeDm0OPrOzKT9BYt97L/8UWRgyqhZVlvFAvfhmhKmuxkM9II/a/WIL
   5J2TQQzsQ6l8EQ9gV8lEZNrPBIqSjC3pe6aul2CCngq8nMWmrWGSC0T4I
   0FTFM1c1Ncy93/rDPT5GjoY/CDDxTatUuL5sc2P1KaagX4he7A9MM8Usz
   rejkiB1CJueDh2/kse5okmhN1XuhNTu1ZXdkSJiSRypsHdsVcdH1CHR1W
   eSliOt6Lvqmnnlj7ndp+xBzc0AGq47J0RanhACXi+hizdLld9KAzcwxNn
   g==;
X-CSE-ConnectionGUID: Ma6qS7G0Svigt8GGsJiANg==
X-CSE-MsgGUID: 6ZCWnNXxQXWWVw7e2nrohg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4936316"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4936316"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:01:50 -0800
X-CSE-ConnectionGUID: gNByehUUTam53HwiHwmaTw==
X-CSE-MsgGUID: g+czVQtzSlWd0ids1DwPUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13601040"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:01:42 -0800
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
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 13/15] PCI: Split pci_resource_post_release() out of pci_release_resource()
Date: Tue,  1 Dec 2026 17:58:37 +0200
Message-ID: <20261201155844.2278-14-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
References: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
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
index 1317d645a178..a56e0cc3db58 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -463,6 +463,19 @@ int pci_reassign_resource(struct pci_dev *dev, int resno,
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
@@ -479,11 +492,7 @@ int pci_release_resource(struct pci_dev *dev, int resno)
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

