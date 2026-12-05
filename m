Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431267;
	b=5g8mEx92bfY9SQzn3AO0taI1nNVPx0o2BwQyHAeKyI0MI5duJCUDc7XJDouKjgRr6EjI
	 On7MThTTjYBQKkEFM1RmGykUleizBW0VSbuXGVPxjy8OOHqEyfjwKQp5xbfi0j4516VPf
	 Mki6EabcdDvzadgvfSWUlycams9Q0qH3HMPWUqpIxpONFRetSZsbt2LMd8LexgzRNAQpz
	 Tf0v1zhkVoFrYvxdvHJU4T1eEJ+rob83TZNdn+NevF63HBtUmp4bw6b5ihU9uvRJ/1lSc
	 b2IX+UYxcDzDmCh11J/t/eH1CVRBsI3fEDc3vy/gS+Kwp9gBC+valQG4Z5zPm7AY/uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431267;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8TiMZ4IbdwBt6SR4K8Ez3ugxQLoO9hAWpVinaRTW2SE=;
	b=GoR+NAe194eYlL6spIMO5nQbjEX4HiWIWxWifar6W8nyCzl+SdrbXFCYo1oaUpGeTuai
	 1tp2zgOvb+3Yc6EvToTVyOgnWyHfoa3+NJq4Zq5jJ85un8YH3k0VN3rzmRnhvACIolFiF
	 z7F9z8JAU8CaDyTfLse+TgLnpIaWbTQgtPzEFzcm6phB6OakDYma+mLRl+VpXMdvTNbjx
	 c7UdOC43biifjwF8KN+8C/TaFFJ5VkoGIIXEo+SqWZZQ4WIPqAHj1DsAmjg4ZUgostNP7
	 XjRHIpMwAvgL0SAtx7BCz23+J7l4Hl06RpZ+lo1Ij6woASdiSYHmAR+HkWzvIURffrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ri0LEeeU;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A512E606A322;
	Sat,  5 Dec 2026 00:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A512E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ri0LEeeU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796431267; x=1827967267;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8TiMZ4IbdwBt6SR4K8Ez3ugxQLoO9hAWpVinaRTW2SE=;
  b=Ri0LEeeUxw0egWrhb2Fjzos0uUYomlpphsLGCS3ZUnuOaeXL5UTg+SGh
   o4/QPDW2CYTq70NuwoX/d3lAx7+iqYevpI3Cm4gtcw0BRZs+ETLh5f7k4
   MN4IZubjNQ7rofQw0TaCIW6FjCH0KCNC2UNIGxwq06AerMa7T+xC2P3kU
   Sh8svvuJvjuoFBZvKFNMrhfIsgWqgyqM/+bPq809Afl7UQRTGwIAkgVd2
   Lxr9BLAGxYZhy+gWKoj64B3xomzsXdH3R+bBXVdNxyNDt+KiZ9BN+nnjV
   tGT3cA+i3nDmYSBZAcKJz39/y6omnYm2XlThCiJMD+DMPCcsoKnaCjGj5
   g==;
X-CSE-ConnectionGUID: Axaq8BsoQiyujGuEt4xI0A==
X-CSE-MsgGUID: 9KQkv3z2QvmjAi7AW+dUxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5325047"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5325047"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:41:06 -0800
X-CSE-ConnectionGUID: HbwK+a1XRsSnDdaJKQEvCA==
X-CSE-MsgGUID: 2NdubjprQLCoEC2Ng2SXMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13991981"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:40:57 -0800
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
	Honghui Zhang <honghui.zhang@mediatek.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 04/16] PCI: Consistently use Header Type to detect bridge headers
Date: Sat,  5 Dec 2026 02:39:39 +0200
Message-ID: <20261205003957.3304-5-ilpo.jarvinen@linux.intel.com>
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

The Header Type decides the layout of the config space. A Type 0 header
is used by endpoints and a Type 1 header by bridges, which have the
bridge window registers. Earlier, Type 2 was also used for CardBus
bridges. The Class Code only describes the function of the device.

Commit b2fb5cc57469 ("PCI: Rely on config space header type, not class
code") converted bridge window sizing and assignment to use the Header
Type, but __pci_bridge_assign_resources(), pci_claim_bridge_resource()
and pci_bus_release_bridge_resources() still use the Class Code to
detect bridges. Using an inconsistent classifier creates corner cases
in programming, claiming, and releasing the bridge windows of Type 1
bridges whose Class Code is not PCI_CLASS_BRIDGE_PCI.

Consistently use the Header Type to detect bridges also in those
functions. If filtering out Type 1 devices with an unexpected Class Code
is desirable, it should be done in pci_setup_device() which already
does similar filtering for the other Header Types.

Fixes: b2fb5cc57469 ("PCI: Rely on config space header type, not class code")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---

This patch supercedes the change in the cardbus series:

  https://lore.kernel.org/linux-pci/20261109210714.3862-3-ilpo.jarvinen@linux.intel.com/

 drivers/pci/setup-bus.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index c18664b5e5a2..cf062a9ac9a9 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -948,7 +948,7 @@ int pci_claim_bridge_resource(struct pci_dev *bridge, int i)
 	if (pci_claim_resource(bridge, i) == 0)
 		return 0;	/* Claimed the window */
 
-	if ((bridge->class >> 8) != PCI_CLASS_BRIDGE_PCI)
+	if (bridge->hdr_type != PCI_HEADER_TYPE_BRIDGE)
 		return 0;
 
 	if (i > PCI_BRIDGE_PREF_MEM_WINDOW)
@@ -1636,12 +1636,12 @@ static void __pci_bridge_assign_resources(struct pci_dev *bridge,
 
 	__pci_bus_assign_resources(b, add_list, fail_head);
 
-	switch (bridge->class >> 8) {
-	case PCI_CLASS_BRIDGE_PCI:
+	switch (bridge->hdr_type) {
+	case PCI_HEADER_TYPE_BRIDGE:
 		pci_setup_bridge(b);
 		break;
 
-	case PCI_CLASS_BRIDGE_CARDBUS:
+	case PCI_HEADER_TYPE_CARDBUS:
 		pci_setup_cardbus_bridge(b);
 		break;
 
@@ -1701,7 +1701,7 @@ static void pci_bus_release_bridge_resources(struct pci_bus *bus,
 
 		is_leaf_bridge = false;
 
-		if ((dev->class >> 8) != PCI_CLASS_BRIDGE_PCI)
+		if (dev->hdr_type != PCI_HEADER_TYPE_BRIDGE)
 			continue;
 
 		if (rel_type != whole_subtree)
@@ -1718,7 +1718,7 @@ static void pci_bus_release_bridge_resources(struct pci_bus *bus,
 	if (pci_is_root_bus(bus))
 		return;
 
-	if ((bus->self->class >> 8) != PCI_CLASS_BRIDGE_PCI)
+	if (bus->self->hdr_type != PCI_HEADER_TYPE_BRIDGE)
 		return;
 
 	if ((rel_type == whole_subtree) || is_leaf_bridge)
-- 
2.47.3

