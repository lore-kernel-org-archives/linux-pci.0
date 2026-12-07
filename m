Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679509;
	b=tZJNgpYaVkVFoDkulBcKhKkeWi+HYXsYZRxdbFTZtwSjAQbn7ORFbKb9Q61rDE3Y0+z6
	 wlRKODlHW2sE8FjOcwi3LIX2m+3ceSYFGHwaA3hv1QLftVsLlAPZa/h6WcnmH5KozTfwj
	 lwgHlEajqAL+iNJRvu10nzyyYXbmXqCTkEK2hPgTGVRVzsGH0u/SG03fLqYhkfhZAfAFv
	 fOs0KJI+Vq9m+rrRN8aHske/4Z+Csg2eSqvrRh+5fW0Wg6IKw4Sv8hJx72shmszYyqcfZ
	 9IXzgfoPYrKb2Hq9bD0C+ilktr3EcBedqyW8ARNnOuXjINBSwnmaQzvw+5om+Fvqb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679509;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=sUp3rYAjH2adRIuu8/oGacs4pNl88mv+ZZA6TlBd+xM=;
	b=I+ebc+cPCssD1VFKSYGJdiQNnbXT3pDex5W/WJ8PEV3GAd2qHLB6YKIM/b4n5c7p+ddm
	 eIL9Y8dlOzNNf7Xhdb7tTR9coUPLHAavpQtTLjgAho3PDDU2MNOrhThCglieZibStnT++
	 RW9iMI+XOpQAjovbefOP9dBKQz0NE2ICHEKZ1lhJDv+R5r876Nbp4RUfdZdkOESAyTXyo
	 ZjdPvP/J9TQ32guJez0QoTaYHGe/k+2WDHhoCypce2Pr/R+rDWrqG2X9krGb9As4Sjzts
	 hzjPzhqfupmbR8NWDfoPBuvp+xPsKHAam1tBecPdt2qgG8XIbbfJ+GVI0+UPwAbappQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ag3JGJUS;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C50606A31C;
	Mon,  7 Dec 2026 21:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C50606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ag3JGJUS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679509; x=1828215509;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=sUp3rYAjH2adRIuu8/oGacs4pNl88mv+ZZA6TlBd+xM=;
  b=ag3JGJUSB0JYUkGNqPVuzJNETjxMcuVixwTR5UyZIOXiKjRRqQ03nASr
   3IrwvZfOvqscnmzM41oKCM0mZhgRG1DRn3ENjsctertDcKjDqpE7Lt2Qd
   P1/2RgwrOuHzZ/Q5SdUt2tmCuiWw8NnldrJacEDh/YZdEoENzv7cFndD6
   gjuJAucmuntAfFJU5UHlMmU6/sKJTAuxzYGnXJncin5nT4IrNpjy8YObZ
   Vl6lczvqKhYn9hAkMDKcmFc0hFDX5ojtt2XHPBjP7cS7WDWvA9JX1BgHW
   H0r4TTk1BYbenavwl7nHBEQsLkOOyDH/D+sGWi0k/rFLE4QdBPktjUFiB
   w==;
X-CSE-ConnectionGUID: k/farWKrRuKSfNP/OzZ4bg==
X-CSE-MsgGUID: h6y4zggWS1SMHqI2jcuAJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5547243"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5547243"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:28 -0800
X-CSE-ConnectionGUID: cFqp3VB3TnOhIeTu7QY3rw==
X-CSE-MsgGUID: NLf229/LSYKRy+ynDGzxww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15057601"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:26 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 4/7] PCI: Calculate optional size beforehand
Date: Mon,  7 Dec 2026 23:37:43 +0200
Message-ID: <20261207213748.2954-5-ilpo.jarvinen@linux.intel.com>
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

pbus_size_io() and pbus_size_mem() calculate the optional size of the
bridge window only for the realloc_head entry and compare size1 against
size0 to decide whether an entry is needed.

Calculate the optional size into add_size before the decision and use
it for both. pbus_size_io() reuses its add_size parameter for it, as
pbus_size_mem() already does. No functional changes intended.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 65fd7def4beb..4a352b058d34 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1143,13 +1143,14 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 
 	resource_set_range(b_res, min_align, size0);
 	b_res->flags |= IORESOURCE_STARTALIGN;
-	if (bus->self && size1 > size0 && realloc_head) {
+
+	add_size = size1 > size0 ? size1 - size0 : 0;
+	if (bus->self && realloc_head && add_size) {
 		b_res->flags &= ~IORESOURCE_DISABLED;
 		pci_dev_res_add_to_list(realloc_head, bus->self, b_res,
-					size1 - size0, min_align);
+					add_size, min_align);
 		pci_info(bus->self, "bridge window %pR to %pR add_size %llx\n",
-			 b_res, &bus->busn_res,
-			 (unsigned long long) size1 - size0);
+			 b_res, &bus->busn_res, (unsigned long long) add_size);
 	}
 }
 
@@ -1377,9 +1378,10 @@ static void pbus_size_mem(struct pci_bus *bus, struct resource *b_res,
 
 	resource_set_range(b_res, min_align, size0);
 	b_res->flags |= IORESOURCE_STARTALIGN;
-	if (bus->self && realloc_head && (size1 > size0 || add_align > min_align)) {
+
+	add_size = size1 > size0 ? size1 - size0 : 0;
+	if (bus->self && realloc_head && (add_size || add_align > min_align)) {
 		b_res->flags &= ~IORESOURCE_DISABLED;
-		add_size = size1 > size0 ? size1 - size0 : 0;
 		pci_dev_res_add_to_list(realloc_head, bus->self, b_res,
 					add_size, add_align);
 		pci_info(bus->self, "bridge window %pR to %pR add_size %llx add_align %llx\n",
-- 
2.47.3

