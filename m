Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431382;
	b=wW7U0inK5PF4Sy0XtbsbrRjF6wZQzqi4VFRWk/ACueFQRnd/AALGDIdpwV6xORLH9clK
	 I7pD7euyoqy7XzevHURPW6kC9qsX4Y9jD9VA7qaUrVpvP5P6gcmdBxjJ0I3D8j25uY3wi
	 qOVQ1PXQvIQb9mACpuPGZRObtGGgnHboC7+E2X3T9UmGJAzytzKEsqtZoNQGA5ahaqI13
	 UuhzV2mkgwbWDU7NPRiphn4ECqlmVAQFpY8ypXEdTqfas901OLvNvAp7k8scfFRCKXGjR
	 472q7UK59ARt+MIbpdzRpGshcztGqafJsaiqlQsTOtowVDvWniaawlru7QQN6N0DG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431382;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kqFg/bi1R8ldO4Uvw8V7sJH3ZYtqX3CN/pJMQVwEaHo=;
	b=xRU2FiCjPf4us0EQIULji/RsEoGA6bO6iImp0dNJj2L8Z6Cqn2fmKSrOZ14uMO0NHviX
	 izUQks79cgSrCRP5VGWnZ5Zr5YXpUFl7fO3bc+yoyzeUPxA/bP+s4f9o8vDsSUjz1GBFx
	 lJGzpA5G1kAXvQsoXEk6ORh5vWBcUuQF2ly+vdxgIi4CkEHNo8q6lMKYJFR/ryAuQ81mE
	 LZp679y5gWFj575ls19fl1keWtC9OxacazhX8Q0rLa4IvOseYZp/oEXTfyGhJnfFh/Ddm
	 5N2GCwUULsSLEv9flCNObpu3CG3z/+pwgxWNHF1DR4R6CcXhWNbcJeAzG8WT0LzEy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="b77oaKn/";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD835606A332;
	Sat,  5 Dec 2026 00:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD835606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b77oaKn/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796431382; x=1827967382;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kqFg/bi1R8ldO4Uvw8V7sJH3ZYtqX3CN/pJMQVwEaHo=;
  b=b77oaKn/fyB5H/VbNO9oX6flex3hB/CocTvbkv8ZIrVQhDdgXsc38mJZ
   sbl4R7brXKZ0LJ27EhTpv+L3Wr6yBiBLFX7ahOuym9vVwNlAjieyUeR2J
   pYzvbrJUCE9PICvpeMrvnsLdjf/a2Qgny5tLaLWElFRMLmhlTpRtmyI7C
   QJlCUCzZMq8KacPuAUxXvYaNbjl/0MT/OD9JwQOMpBEoYDDyqGmk4Luox
   PsM7/7l16/uIHDMcUiA1xEpcqLPK61PbgmlAlHwBvF/7P3aaK+NvX7h6n
   PhM1HmDlwkn9nPzcAqZ3rTRZWNZoPiP8RFREZ345eehRpHhFzWeniFPrN
   A==;
X-CSE-ConnectionGUID: iaK0AIcqR5239hi1/6a+bw==
X-CSE-MsgGUID: nN0AGvh2QceV2t+0gB9yTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5432773"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5432773"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:43:01 -0800
X-CSE-ConnectionGUID: r9mTkfdIRgWO+yr0wYPojw==
X-CSE-MsgGUID: hBm80VV1Q3mC42jq7WmbSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="16181065"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:42:53 -0800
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
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v2 13/16] PCI: Split pci_resource_post_release() out of pci_release_resource()
Date: Sat,  5 Dec 2026 02:39:48 +0200
Message-ID: <20261205003957.3304-14-ilpo.jarvinen@linux.intel.com>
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

