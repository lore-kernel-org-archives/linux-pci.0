Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277009;
	b=Ar5ScV6awHIXhQ09A1DagWlx2gSQrHEKkGp5wegk+sgpa4sszj7AKww1TlnweOErCsx9
	 6iWty7vl3FjJCrdboMeElU8LwQpEgDgqpFcWlEgcONJ7ugh5PU2K7QvGCez83p/TvklR+
	 oC8SJxJhzBV/I/T+snoL5Eew8E+Ke/mf2jtK5HByHPTQfee/3aTIm/hkYs7HmuvthNMyO
	 e8ruqhe6mJSLLUw6JhhaazR3x9VTasA5msC0/ZB6pNs6c0zHo8nxFb+BJ+9KOJ8Z9vd2J
	 JhFKAgV7aFP0DYy5uZMJvsZnfiFWIK4Mp8n1Cp72/JJWcIRRft5FB3FGm8Gy3yS0rKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KnZG6RCl8DrP4+DZsRGXP+YCl5S9sxIUgofUV4Dw+Mw=;
	b=hvdNOlPG+TviQdWxfWeUHqgTSHRCkpY8OlsF5HKAA0cTq23N5i/leypUUcUdOML3xpDN
	 OcBWVoafDh/BJpmVGJIdjk47XTE3HLF933U+Q2/TF15ybmi5kxBhwgt69LcPU0LAqmwOc
	 GC43BEjPrvPyFGU+f2uZUfBQ+FUCYC/1aQL8PzvOufDefPdUKAg2ef0q2jUOykNBsnuEm
	 t1Cb4pOTyg5lyKZz+0H/CmyZrevfdephz8ZYae1W9DXfSXUfE/j57RBWTJIX47rb6tuWV
	 qETt3gmnFVmyzHt+NAUrLFh9U5GetRhDWWQ+NPCWGtOxb8/M6VpdHMYf66Ef009cXqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kEqddTjX;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDA6606A31D;
	Mon, 14 Dec 2026 19:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kEqddTjX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797277008; x=1828813008;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KnZG6RCl8DrP4+DZsRGXP+YCl5S9sxIUgofUV4Dw+Mw=;
  b=kEqddTjXbxBrjjxF89vDoH+buOtERzHpRF6VoQuHH7hlzoow7c8xBSmr
   2B58C+tx6YC/ym9rsFHEWstzSQ1PWjKnDmFDO9l7hgGjW2bToPb0aJhc6
   Q90FYkjRpfOCniSnWvWQf9b6dVaKY8GPlL8C15xV61rmafKPxCaeUbPbh
   QsH7XNlYjpk5rQCm46WtTteMprI5AVfIN5MNTXJsJUI/1BTLENNo1f4eg
   QTZMriPPTvIPlfzTcYJdbAOFdeTxw/RWDatuJ1nkc+WpTWhZdgXFiTzBC
   B0qCuqj550RJkURmYN+nWU95ml7xCFWqTXMY/kRRZjXg+PfCgUnhgF3dx
   w==;
X-CSE-ConnectionGUID: t5iLd2OXT3yc53BhuT8UvQ==
X-CSE-MsgGUID: myABVkadSfCmXlkvb462Sg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6219018"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6219018"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:36:48 -0800
X-CSE-ConnectionGUID: 13gWZEXSS++38JG35VkzQw==
X-CSE-MsgGUID: nT4vmIyCSZ+NJsqEJsZ3BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16524376"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:36:40 -0800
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
Subject: [PATCH v3 15/16] PCI: Keep the range of fixed resources when releasing them
Date: Mon, 14 Dec 2026 21:32:58 +0200
Message-ID: <20261214193310.1954-16-ilpo.jarvinen@linux.intel.com>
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

pci_resource_post_release() resets the start of a released resource to 0
and marks it IORESOURCE_UNSET. For an IORESOURCE_PCI_FIXED resource,
this discards the fixed range, whereas the rest of the resource fitting
and assignment code never changes the range of a fixed resource.

None of the callers of pci_release_resource() releases a fixed resource
in practice, but for consistency, return early from
pci_resource_post_release() for fixed resources to keep their range and
flags. The resource is already detached from the resource tree, so
pdev_assign_fixed_resources() can claim it again.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-res.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 17b0ecf44826..effddf7ca252 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -492,6 +492,10 @@ static void pci_resource_post_release(struct pci_dev *dev, int resno)
 
 	pci_info(dev, "%s %pR: released\n", res_name, res);
 
+	/* Keep the range so that the fixed resource can be claimed again */
+	if (res->flags & IORESOURCE_PCI_FIXED)
+		return;
+
 	res->end = resource_size(res) - 1;
 	res->start = 0;
 	res->flags |= IORESOURCE_UNSET;
-- 
2.47.3

