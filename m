Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431407;
	b=10aamb24rbvmDZTC7JZFuD+YbxaI34KFl5U/bk8B2ddgQkdinA6is4jTTf8G9zR3TVjF
	 XxZtoZtbs3TUdjkteLtenedIbb/GBH6l5hwun/abH/9jE8q83WmL58OavlGkCZzxnoiZK
	 vvbc/Ft9qJZbqKf3oiu7EEwN+Yfy07++XqRNgQoX3GQlOSqgXPgOANZYRbeutqWiGaUGL
	 5isKqYcGwEMRN0wGNZLBE1gxNOVxQkPzUmvf8BRMrIsn25i3KLHbwc1voJkl5uEpiTTbK
	 1dnNWaq8j+BhwJ9L44WcPsOrExVZ1HUYrERmOhQg8athaSQgHBBEncZMFbpUtc+7MYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7X08e8rxLweKGkJUnyax3XnHhNSB/7+MKfx4dVZVasQ=;
	b=lQhkzQDACPRgvKfLjNP2b0ljgSYOoX3dWoAN09ajC2Ry2rKRP+jGLVVSrzvwV2iVKYeK
	 BHdT0fqmHVAik6OlzkrdwJKPsrtAGlQoEGSUVYRirHlwmyB+/8O9rntd1p9KI5y67sOCi
	 IOV7HdJ2lDRmjJqO6KjRCaGUGUEpsViUoCFUlHcHATVBUb3FnNkIxZ8KNtFgA/3RmYQmD
	 IImk60UWcaVHfn4gY5fjpv7EMg86zEe3ozcoCgz71ZV/+mQkF+/8AKSaCYMl8qAoG2Hhx
	 F3vVSQhZ2TvspulTu/0nMLnotH3khX57Kd99n1prfWo6qskefPBz3R+BSuRoBnvSzqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sn3jziUd;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439D1606A322;
	Sat,  5 Dec 2026 00:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sn3jziUd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796431408; x=1827967408;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7X08e8rxLweKGkJUnyax3XnHhNSB/7+MKfx4dVZVasQ=;
  b=Sn3jziUdabv0oI3/5fTQOJXWHIjawqPdK6JvlI1gAwRpyobJliYHU9bR
   MbB2PACahSqmQvqXZ9nHWSzSwfge3J2tN35I3CFrmcKvG55b1uU20fapH
   X2hdGh35wqXvbKg9vuGJd8Yy39tRhHVFpZFnFwq/anVLTH7h2L6j2Xb2s
   BRQCAxrzNHU2or2A9RXWD0Kv8Kx12gvKeJ/sJPGMOdaIEXY+0T+G9F3kL
   Naj4k6rNRb6C5mWyIzb4z1DCfezd7bfskQo+6hK6e9WmXrQJDyejbR/my
   Iy3qMJiMKRTwxdC9X6XSD5XE33Seo7z5kEpV7IqT8yM++UWD6/RLU+vG7
   A==;
X-CSE-ConnectionGUID: tAyaerjTSR+3Cava1tH1Bw==
X-CSE-MsgGUID: sgq+vKPVRCOgRtIJyAcb3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5429785"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5429785"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:43:27 -0800
X-CSE-ConnectionGUID: AeX0MefqRwCdtOkSN9phzg==
X-CSE-MsgGUID: h7amp8DrSIKytkhJ3TAv+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14102059"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:43:20 -0800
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
Subject: [PATCH v2 15/16] PCI: Keep the range of fixed resources when releasing them
Date: Sat,  5 Dec 2026 02:39:50 +0200
Message-ID: <20261205003957.3304-16-ilpo.jarvinen@linux.intel.com>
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
index a56e0cc3db58..82efd4a76c15 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -471,6 +471,10 @@ static void pci_resource_post_release(struct pci_dev *dev, int resno)
 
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

